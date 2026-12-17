"""Unit tests for the pack. No listening socket and no hey process."""

import io
import json
import tempfile
import unittest
from contextlib import redirect_stdout
from pathlib import Path

from catalog_load import CatalogError, load_catalog
from compare_print import compare_results
from hey_blast import HeyError, hey_argv, run_hey
from phases import _ctx, _run_setup, run_catalog
from stats import nearest_rank, summarize


ROOT = Path(__file__).resolve().parent


def _row(row_id, method, path, auth="none", body_kind="none", body=None, expect=200, setup="", cold=True, serial=True, blast=False):
    return {
        "id": row_id,
        "method": method,
        "path": path,
        "auth": auth,
        "body_kind": body_kind,
        "body": {} if body is None else body,
        "expect_status": expect,
        "setup": setup,
        "cold": cold,
        "serial": serial,
        "blast": blast,
    }


class PackTests(unittest.TestCase):
    def test_catalog_file_closed_and_blast_set(self):
        rows = load_catalog(ROOT / "catalog.json")
        self.assertEqual(len(rows), 21)
        self.assertEqual(
            [row["id"] for row in rows],
            [
                "login_access_token",
                "login_test_token",
                "password_recovery",
                "reset_password",
                "password_recovery_html",
                "items_list",
                "items_create",
                "items_get",
                "items_update",
                "items_delete",
                "users_signup",
                "users_me_get",
                "users_me_patch",
                "users_me_password",
                "users_me_delete",
                "users_list",
                "users_create",
                "users_get",
                "users_patch",
                "users_delete",
                "utils_test_email",
            ],
        )
        blast = {row["id"] for row in rows if row["blast"]}
        self.assertEqual(
            blast,
            {
                "login_access_token",
                "items_list",
                "items_get",
                "users_me_get",
                "users_list",
                "users_get",
            },
        )
        for row in rows:
            self.assertNotIn("private", row["path"])
            self.assertNotIn("/api/v1", row["path"])
            self.assertIsInstance(row["setup"], str)
            self.assertEqual(tuple(row.keys()), (
                "id",
                "method",
                "path",
                "auth",
                "body_kind",
                "body",
                "expect_status",
                "setup",
                "cold",
                "serial",
                "blast",
            ))

    def test_unknown_field_raises(self):
        good = _row("only", "GET", "/items/")
        extra = dict(good)
        extra["budget_ms"] = 1
        missing = dict(good)
        del missing["blast"]
        for payload in (extra, missing):
            with tempfile.TemporaryDirectory() as directory:
                path = Path(directory) / "catalog.json"
                path.write_text(json.dumps([payload]), encoding="utf-8")
                with self.assertRaises(CatalogError):
                    load_catalog(path)

    def test_nearest_rank_and_excludes_bad_status(self):
        self.assertEqual(nearest_rank([10, 20, 30, 40], 0.50), 20)
        self.assertIsNone(nearest_rank([], 0.50))
        summary = summarize([(1.0, 200), (9.0, 500)], 200)
        self.assertEqual(summary["n"], 1)
        self.assertEqual(summary["error_count"], 1)
        self.assertEqual(summary["p50_ms"], 1.0)

    def test_delete_setup_once_per_sample(self):
        posts = []
        deletes = []

        def transport(method, url, headers, body):
            if url.endswith("/health-check/"):
                return (200, b"true", 1.0)
            if method == "POST":
                posts.append(url)
                return (200, b'{"id":"item-1"}', 2.0)
            deletes.append(url)
            return (200, b"{}", 3.0)

        rows = [
            _row("items_create", "POST", "/items/", body_kind="json", body={"title": "t"}, cold=False, serial=False),
            _row("items_delete", "DELETE", "/items/{{id}}", setup="items_create"),
        ]
        code, payload = run_catalog(
            rows,
            "http://127.0.0.1:8000",
            "super@example.com",
            "SecretPass1",
            transport=transport,
            sleep_fn=lambda _seconds: None,
            hey_runner=None,
            warmup=1,
            serial_samples=2,
        )
        self.assertEqual(code, 0)
        self.assertEqual(len(posts), 4)
        self.assertEqual(len(deletes), 4)
        self.assertTrue(all(url.endswith("/items/item-1") for url in deletes))
        self.assertEqual(payload["rows"]["items_delete"]["error_count"], 0)

    def test_placeholder_n(self):
        bodies = []

        def transport(method, url, headers, body):
            if url.endswith("/health-check/"):
                return (200, b"true", 1.0)
            bodies.append(body)
            return (200, b"{}", 1.0)

        rows = [
            _row(
                "users_signup",
                "POST",
                "/users/signup",
                body_kind="json",
                body={"email": "perf-signup-{{n}}@example.com", "password": "PerfPackUser1"},
            )
        ]
        run_catalog(
            rows,
            "http://127.0.0.1:8000",
            "super@example.com",
            "SecretPass1",
            transport=transport,
            sleep_fn=lambda _seconds: None,
            warmup=1,
            serial_samples=2,
        )
        emails = [json.loads(body.decode("utf-8"))["email"] for body in bodies]
        self.assertEqual(
            emails,
            [
                "perf-signup-0@example.com",
                "perf-signup-10000@example.com",
                "perf-signup-1@example.com",
                "perf-signup-2@example.com",
            ],
        )

    def test_dependent_setup_email_namespaced_by_caller_id(self):
        self.assertEqual(_ctx("e", "p", 0, None)["n"], "0")
        self.assertEqual(
            _ctx("e", "p", 0, None, setup_for="users_get")["n"],
            "users_get-0",
        )

        create_emails = []
        get_urls = []
        create_body = {
            "email": "perf-admin-{{n}}@example.com",
            "password": "PerfPackUser1",
            "full_name": "perf",
        }
        create_row = _row(
            "users_create",
            "POST",
            "/users/",
            auth="superuser",
            body_kind="json",
            body=create_body,
            cold=True,
            serial=False,
        )
        rows_by_id = {create_row["id"]: create_row}
        state = {"super": "tok", "harness": None, "by_email": {}}

        def setup_transport(method, url, headers, body):
            payload = json.loads(body.decode("utf-8"))
            create_emails.append(payload["email"])
            return (
                200,
                json.dumps({"id": "uid-" + str(len(create_emails))}).encode("utf-8"),
                1.0,
            )

        setup_a, ok_a = _run_setup(
            create_row,
            rows_by_id,
            "http://127.0.0.1:8000",
            "super@example.com",
            "SecretPass1",
            setup_transport,
            state,
            0,
            setup_for=None,
        )
        setup_b, ok_b = _run_setup(
            create_row,
            rows_by_id,
            "http://127.0.0.1:8000",
            "super@example.com",
            "SecretPass1",
            setup_transport,
            state,
            0,
            setup_for="users_get",
        )
        self.assertTrue(ok_a)
        self.assertTrue(ok_b)
        self.assertEqual(create_emails[0], "perf-admin-0@example.com")
        self.assertEqual(create_emails[1], "perf-admin-users_get-0@example.com")
        self.assertNotEqual(create_emails[0], create_emails[1])
        self.assertIn("users_get", create_emails[1])

        def catalog_transport(method, url, headers, body):
            if url.endswith("/health-check/"):
                return (200, b"true", 1.0)
            if url.endswith("/login/access-token"):
                return (200, b'{"access_token":"tok"}', 1.0)
            if method == "POST" and url.endswith("/users/"):
                payload = json.loads(body.decode("utf-8"))
                create_emails.append(payload["email"])
                return (
                    200,
                    json.dumps(
                        {"id": "uid-" + str(len(create_emails))}
                    ).encode("utf-8"),
                    1.0,
                )
            if method == "GET" and "/api/v1/users/" in url:
                get_urls.append(url)
                return (200, b'{"id":"ok"}', 1.0)
            return (200, b"{}", 1.0)

        code, payload = run_catalog(
            [
                _row(
                    "login_access_token",
                    "POST",
                    "/login/access-token",
                    body_kind="form",
                    body={"username": "{{email}}", "password": "{{password}}"},
                    cold=True,
                    serial=False,
                ),
                _row(
                    "users_create",
                    "POST",
                    "/users/",
                    auth="superuser",
                    body_kind="json",
                    body=dict(create_body),
                    cold=True,
                    serial=False,
                ),
                _row(
                    "users_get",
                    "GET",
                    "/users/{{user_id}}",
                    auth="superuser",
                    setup="users_create",
                    cold=True,
                    serial=False,
                ),
            ],
            "http://127.0.0.1:8000",
            "super@example.com",
            "SecretPass1",
            transport=catalog_transport,
            sleep_fn=lambda _seconds: None,
            warmup=0,
            serial_samples=0,
        )
        self.assertEqual(code, 0)
        self.assertTrue(any("/api/v1/users/uid-" in url for url in get_urls))
        self.assertIsNotNone(payload["rows"]["users_get"]["cold_ms"])
        self.assertEqual(payload["rows"]["users_get"]["error_count"], 0)
        self.assertTrue(
            any(email.startswith("perf-admin-users_get-") for email in create_emails)
        )

    def test_password_swap_on_warmup(self):
        seen = []

        def transport(method, url, headers, body):
            if url.endswith("/health-check/"):
                return (200, b"true", 1.0)
            seen.append(json.loads(body.decode("utf-8")))
            return (200, b"{}", 1.0)

        rows = [
            _row(
                "users_me_password",
                "PATCH",
                "/users/me/password",
                body_kind="json",
                body={"current_password": "{{password}}", "new_password": "PerfPackSwap1"},
            )
        ]
        run_catalog(
            rows,
            "http://127.0.0.1:8000",
            "super@example.com",
            "SecretPass1",
            transport=transport,
            sleep_fn=lambda _seconds: None,
            warmup=1,
            serial_samples=0,
        )
        self.assertEqual(
            seen,
            [
                {"current_password": "SecretPass1", "new_password": "PerfPackSwap1"},
                {"current_password": "PerfPackSwap1", "new_password": "SecretPass1"},
                {"current_password": "SecretPass1", "new_password": "PerfPackSwap1"},
                {"current_password": "PerfPackSwap1", "new_password": "SecretPass1"},
            ],
        )

    def test_first_call_is_catalog_cold(self):
        urls = []

        def transport(method, url, headers, body):
            urls.append(url)
            if url.endswith("/health-check/"):
                return (200, b"true", 1.0)
            if url.endswith("/login/access-token"):
                return (200, b'{"access_token":"tok"}', 1.0)
            if url.endswith("/users/signup"):
                return (200, b'{"id":"u","email":"perf-pack-user@example.com"}', 1.0)
            return (200, b"{}", 1.0)

        rows = [
            _row(
                "login_access_token",
                "POST",
                "/login/access-token",
                body_kind="form",
                body={"username": "{{email}}", "password": "{{password}}"},
                serial=False,
            ),
            _row("items_list", "GET", "/items/", auth="user", serial=False),
        ]
        run_catalog(
            rows,
            "http://127.0.0.1:8000",
            "super@example.com",
            "SecretPass1",
            transport=transport,
            sleep_fn=lambda _seconds: None,
            warmup=0,
            serial_samples=0,
        )
        catalog_urls = [url for url in urls if not url.endswith("/health-check/")]
        self.assertTrue(catalog_urls[0].endswith("/login/access-token"))
        self.assertNotIn("/users/signup", catalog_urls[0])
        self.assertTrue(any(url.endswith("/users/signup") for url in catalog_urls[1:]))

    def test_compare_exit_missing_label(self):
        catalog = [_row("demo", "GET", "/items/")]
        payload = _result("baseline")
        payload["label"] = "nope"
        payloads = {
            "baseline": payload,
            "treatment-record-011": _result("treatment-record-011"),
            "treatment-hot-cold": _result("treatment-hot-cold"),
            "treatment-head": _result("treatment-head"),
        }
        self.assertEqual(compare_results(catalog, payloads), 1)

    def test_compare_exit_clean(self):
        catalog = [_row("demo", "GET", "/items/")]
        payloads = {
            "baseline": _result("baseline"),
            "treatment-record-011": _result("treatment-record-011"),
            "treatment-hot-cold": _result("treatment-hot-cold"),
            "treatment-head": _result("treatment-head"),
        }
        buffer = io.StringIO()
        with redirect_stdout(buffer):
            code = compare_results(catalog, payloads)
        self.assertEqual(code, 0)
        self.assertEqual(
            buffer.getvalue().strip(),
            "demo cold_ms 1.5|1.5|1.5|1.5 serial_p50 2.0|2.0|2.0|2.0 serial_p95 3.0|3.0|3.0|3.0 serial_p99 4.0|4.0|4.0|4.0 blast_p50 null|null|null|null blast_p95 null|null|null|null blast_p99 null|null|null|null errors 0|0|0|0",
        )

    def test_hey_argv_and_missing_binary(self):
        url = "http://127.0.0.1:8000/api/v1/items/"
        argv = hey_argv("POST", url, [], b"")
        self.assertEqual(
            argv[:8],
            ["hey", "-z", "10s", "-c", "20", "-m", "POST", "-o"],
        )
        self.assertEqual(argv[8], "csv")
        self.assertEqual(argv[-1], url)

        def missing(argv_in, capture_output=True, text=True):
            raise FileNotFoundError("hey")

        with self.assertRaises(HeyError) as caught:
            run_hey(["hey"], runner=missing)
        self.assertIn("hey", str(caught.exception))

    def test_sources_do_not_import_product(self):
        banned = {"app", "impl", "spaces", "httpx", "requests", "git"}
        for path in sorted(ROOT.glob("*.py")):
            for line in path.read_text(encoding="utf-8").splitlines():
                stripped = line.strip()
                if stripped.startswith("import ") or stripped.startswith("from "):
                    head = stripped.split()[1].split(".")[0]
                    self.assertNotIn(head, banned, path.name + " " + stripped)
        run_text = (ROOT / "run_pack.py").read_text(encoding="utf-8")
        self.assertNotIn("--warmup", run_text)
        self.assertNotIn("--serial", run_text)


def _result(label):
    return {
        "label": label,
        "rows": {
            "demo": {
                "cold_ms": 1.5,
                "serial": {"p50_ms": 2.0, "p95_ms": 3.0, "p99_ms": 4.0, "n": 1},
                "blast": None,
                "error_count": 0,
            }
        },
    }


if __name__ == "__main__":
    unittest.main()
