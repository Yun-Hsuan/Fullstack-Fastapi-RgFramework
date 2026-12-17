"""Ready gate, catalog samples, and hey blast. No branch on row id.

Dependent setup binds n as {caller_row_id}-{n_value} so setup emails do not
collide with standalone catalog rows that reuse the same {{n}} templates.
"""

import json
import re
import time
from pathlib import Path

from catalog_load import CatalogError, load_catalog
from hey_blast import HeyError, hey_argv, run_hey
from http_call import request_once
from stats import summarize


READY_ATTEMPTS = 60
READY_INTERVAL_S = 0.5
_PLACEHOLDER = re.compile(r"\{\{([^{}]+)\}\}")
HARNESS_EMAIL = "perf-pack-user@example.com"
HARNESS_PASSWORD = "PerfPackUser1"


class BindError(Exception):
    pass


def read_catalog():
    return load_catalog(Path(__file__).resolve().parent / "catalog.json")


def bind_text(template, ctx):
    def replace(match):
        key = match.group(1)
        if key not in ctx:
            raise BindError(key)
        return str(ctx[key])

    return _PLACEHOLDER.sub(replace, template)


def bind_body(body, ctx):
    if isinstance(body, dict):
        return {key: bind_body(value, ctx) for key, value in body.items()}
    if isinstance(body, list):
        return [bind_body(value, ctx) for value in body]
    if isinstance(body, str):
        return bind_text(body, ctx)
    return body


def _json_obj(body_bytes):
    if not body_bytes:
        return None
    try:
        data = json.loads(body_bytes.decode("utf-8"))
    except (UnicodeDecodeError, json.JSONDecodeError):
        return None
    if isinstance(data, dict):
        return data
    return None


def _ctx(email, password, n_value, setup_obj, setup_for=None):
    if setup_for:
        n_bind = f"{setup_for}-{n_value}"
    else:
        n_bind = str(n_value)
    ctx = {"email": email, "password": password, "n": n_bind}
    if setup_obj:
        for key, value in setup_obj.items():
            ctx[str(key)] = value
        if "id" in setup_obj and "user_id" not in setup_obj:
            ctx["user_id"] = setup_obj["id"]
    return ctx


def _encode(body_kind, body):
    if body_kind == "json":
        raw = json.dumps(body, separators=(",", ":")).encode("utf-8")
        return raw, "application/json"
    if body_kind == "form":
        from urllib.parse import urlencode

        raw = urlencode(body).encode("utf-8")
        return raw, "application/x-www-form-urlencoded"
    return b"", None


def _needs_harness(row, rows_by_id):
    if row["auth"] != "user":
        return False
    setup_id = row["setup"]
    if setup_id == "":
        return True
    return "password" not in rows_by_id[setup_id]["body"]


def _per_sample_user(row, rows_by_id, setup_obj):
    if row["auth"] != "user" or not setup_obj or "email" not in setup_obj:
        return False
    setup_id = row["setup"]
    if setup_id == "":
        return False
    return "password" in rows_by_id[setup_id]["body"]


def run_catalog(
    rows,
    base_url,
    email,
    password,
    transport=request_once,
    sleep_fn=time.sleep,
    hey_runner=None,
    warmup=30,
    serial_samples=300,
    label="",
):
    rows_by_id = {row["id"]: row for row in rows}
    state = {"super": None, "harness": None, "by_email": {}}
    ready_polls, ready_ok = _ready(base_url, transport, sleep_fn)
    if not ready_ok:
        return 2, None
    row_results = {}
    setup_memory = {}
    harness_done = False
    for row in rows:
        if _needs_harness(row, rows_by_id) and not harness_done:
            harness_ok = _harness_user(base_url, transport, state)
            harness_done = True
            if not harness_ok:
                row_results[row["id"]] = _empty_row(1)
                setup_memory[row["id"]] = None
                continue
        row_results[row["id"]], setup_memory[row["id"]] = _run_row(
            row,
            rows_by_id,
            base_url,
            email,
            password,
            transport,
            state,
            warmup,
            serial_samples,
        )
    hey_error = None
    exit_code = 0
    for row in rows:
        if not row["blast"]:
            continue
        try:
            blast_summary, blast_errors = _blast_row(
                row,
                rows_by_id,
                base_url,
                email,
                password,
                state,
                setup_memory.get(row["id"]),
                hey_runner,
            )
        except HeyError:
            hey_error = "hey"
            row_results[row["id"]]["error_count"] += 1
            exit_code = 3
            break
        row_results[row["id"]]["blast"] = {
            "p50_ms": blast_summary["p50_ms"],
            "p95_ms": blast_summary["p95_ms"],
            "p99_ms": blast_summary["p99_ms"],
            "n": blast_summary["n"],
        }
        row_results[row["id"]]["error_count"] += blast_summary["error_count"] + blast_errors
    if exit_code == 0 and any(item["error_count"] for item in row_results.values()):
        exit_code = 1
    payload = {
        "label": label,
        "base_url": base_url,
        "started_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "defaults": {
            "warmup": warmup,
            "serial_samples": serial_samples,
            "hey_z": "10s",
            "hey_c": 20,
        },
        "process_cold_id": next(row["id"] for row in rows if row["cold"]),
        "ready_polls": ready_polls,
        "hey_error": hey_error,
        "rows": row_results,
    }
    return exit_code, payload


def _ready(base_url, transport, sleep_fn):
    url = base_url + "/api/v1/utils/health-check/"
    polls = 0
    while polls < READY_ATTEMPTS:
        polls += 1
        status, _body, _elapsed = transport("GET", url, {}, b"")
        if status == 200:
            return polls, True
        if polls < READY_ATTEMPTS:
            sleep_fn(READY_INTERVAL_S)
    return polls, False


def _harness_user(base_url, transport, state):
    signup_body = {
        "email": HARNESS_EMAIL,
        "password": HARNESS_PASSWORD,
        "full_name": "perf",
    }
    raw, content_type = _encode("json", signup_body)
    status, _body, _elapsed = transport(
        "POST",
        base_url + "/api/v1/users/signup",
        {"Content-Type": content_type},
        raw,
    )
    if status not in (200, 400):
        return False
    return _login(base_url, transport, state, HARNESS_EMAIL, HARNESS_PASSWORD, harness=True)


def _login(base_url, transport, state, username, secret, harness=False):
    form = {"username": username, "password": secret}
    raw, content_type = _encode("form", form)
    status, body, _elapsed = transport(
        "POST",
        base_url + "/api/v1/login/access-token",
        {"Content-Type": content_type},
        raw,
    )
    parsed = _json_obj(body)
    if status != 200 or not parsed or "access_token" not in parsed:
        return False
    _note_token(state, username, parsed["access_token"], harness)
    return True


def _note_token(state, username, token, harness):
    if harness:
        state["harness"] = token
    state["by_email"][username] = token


def _empty_row(error_count):
    return {
        "cold_ms": None,
        "serial": {"p50_ms": None, "p95_ms": None, "p99_ms": None, "n": 0},
        "blast": None,
        "error_count": error_count,
    }


def _run_row(row, rows_by_id, base_url, email, password, transport, state, warmup, serial_samples):
    plan = []
    if row["cold"]:
        plan.append(("cold", 0))
    if row["serial"]:
        plan.extend(("warmup", 10000 + index) for index in range(warmup))
        plan.extend(("serial", index + 1) for index in range(serial_samples))
    serial_samples_seen = []
    extra_errors = 0
    cold_ms = None
    setup_obj = None
    setup_failed = False
    for kind, n_value in plan:
        if row["setup"]:
            if row["method"] == "DELETE" or setup_obj is None:
                if row["method"] != "DELETE" and setup_failed:
                    extra_errors += 1
                    continue
                setup_obj, setup_ok = _run_setup(
                    rows_by_id[row["setup"]],
                    rows_by_id,
                    base_url,
                    email,
                    password,
                    transport,
                    state,
                    n_value,
                    setup_for=row["id"],
                )
                if not setup_ok:
                    setup_failed = True
                    extra_errors += 1
                    continue
        sent = _send_sample(
            row,
            rows_by_id,
            base_url,
            email,
            password,
            transport,
            state,
            n_value,
            setup_obj,
            allow_swap=True,
        )
        if sent is None:
            extra_errors += 1
            continue
        status, elapsed, swap_ok, _parsed = sent
        if kind == "cold":
            cold_ms = elapsed
        if status != row["expect_status"]:
            if kind == "serial":
                serial_samples_seen.append((elapsed, status))
            else:
                extra_errors += 1
            continue
        if not swap_ok:
            extra_errors += 1
            continue
        if kind == "serial":
            serial_samples_seen.append((elapsed, status))
    summary = summarize(serial_samples_seen, row["expect_status"])
    result = {
        "cold_ms": cold_ms,
        "serial": {
            "p50_ms": summary["p50_ms"],
            "p95_ms": summary["p95_ms"],
            "p99_ms": summary["p99_ms"],
            "n": summary["n"],
        },
        "blast": None,
        "error_count": summary["error_count"] + extra_errors,
    }
    return result, setup_obj


def _run_setup(
    setup_row,
    rows_by_id,
    base_url,
    email,
    password,
    transport,
    state,
    n_value,
    setup_for=None,
):
    sent = _send_sample(
        setup_row,
        rows_by_id,
        base_url,
        email,
        password,
        transport,
        state,
        n_value,
        None,
        allow_swap=False,
        setup_for=setup_for,
    )
    if sent is None:
        return None, False
    status, _elapsed, _swap_ok, parsed = sent
    if status != setup_row["expect_status"]:
        return None, False
    if parsed is None:
        parsed = {}
    return parsed, True


def _send_sample(
    row,
    rows_by_id,
    base_url,
    email,
    password,
    transport,
    state,
    n_value,
    setup_obj,
    allow_swap,
    setup_for=None,
):
    token = _token_for(row, rows_by_id, base_url, transport, state, setup_obj, email)
    if token is False:
        return None
    ctx = _ctx(email, password, n_value, setup_obj, setup_for=setup_for)
    try:
        path = bind_text(row["path"], ctx)
        body = bind_body(row["body"], ctx)
    except BindError:
        return None
    raw, content_type = _encode(row["body_kind"], body)
    headers = {}
    if token:
        headers["Authorization"] = "Bearer " + token
    if content_type:
        headers["Content-Type"] = content_type
    url = base_url + "/api/v1" + path
    status, response_body, elapsed = transport(row["method"], url, headers, raw)
    parsed = _json_obj(response_body)
    if parsed and "access_token" in parsed and isinstance(body, dict) and "username" in body:
        if body["username"] == email:
            state["super"] = parsed["access_token"]
        else:
            state["by_email"][body["username"]] = parsed["access_token"]
    swap_ok = True
    if (
        allow_swap
        and row["body_kind"] == "json"
        and isinstance(body, dict)
        and "current_password" in body
        and "new_password" in body
        and status == row["expect_status"]
    ):
        swapped = dict(body)
        swapped["current_password"], swapped["new_password"] = (
            body["new_password"],
            body["current_password"],
        )
        swap_raw, swap_type = _encode("json", swapped)
        swap_headers = dict(headers)
        if swap_type:
            swap_headers["Content-Type"] = swap_type
        swap_status, _swap_body, _swap_elapsed = transport(
            row["method"], url, swap_headers, swap_raw
        )
        swap_ok = swap_status == row["expect_status"]
    return status, elapsed, swap_ok, parsed


def _token_for(row, rows_by_id, base_url, transport, state, setup_obj, email):
    if row["auth"] == "none":
        return None
    if _per_sample_user(row, rows_by_id, setup_obj):
        secret = rows_by_id[row["setup"]]["body"]["password"]
        if not _login(base_url, transport, state, str(setup_obj["email"]), str(secret)):
            return False
        return state["by_email"].get(str(setup_obj["email"]))
    if row["auth"] == "superuser":
        if not state["super"]:
            return False
        return state["super"]
    if not state["harness"]:
        return False
    return state["harness"]


def _blast_row(row, rows_by_id, base_url, email, password, state, setup_obj, hey_runner):
    token = _token_for(row, rows_by_id, base_url, None, state, setup_obj, email)
    if token is False:
        empty = summarize([], row["expect_status"])
        return empty, 1
    ctx = _ctx(email, password, 0, setup_obj)
    try:
        path = bind_text(row["path"], ctx)
        body = bind_body(row["body"], ctx)
    except BindError:
        empty = summarize([], row["expect_status"])
        return empty, 1
    raw, content_type = _encode(row["body_kind"], body)
    headers = []
    if token:
        headers.append("Authorization: Bearer " + token)
    if content_type:
        headers.append("Content-Type: " + content_type)
    url = base_url + "/api/v1" + path
    argv = hey_argv(row["method"], url, headers, raw)
    kwargs = {}
    if hey_runner is not None:
        kwargs["runner"] = hey_runner
    samples = run_hey(argv, **kwargs)
    return summarize(samples, row["expect_status"]), 0
