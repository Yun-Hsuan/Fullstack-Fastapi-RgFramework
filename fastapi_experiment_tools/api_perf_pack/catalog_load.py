"""Load the closed catalog. Unknown or missing keys fail."""

import json
from pathlib import Path


CLOSED_FIELDS = (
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
)

_METHODS = {"GET", "POST", "PUT", "PATCH", "DELETE"}
_AUTHS = {"none", "user", "superuser"}
_BODY_KINDS = {"none", "form", "json"}


class CatalogError(Exception):
    pass


def _fail(message):
    raise CatalogError(message)


def load_catalog(path):
    raw = json.loads(Path(path).read_text(encoding="utf-8"))
    if not isinstance(raw, list):
        _fail("catalog must be a list")
    rows = []
    seen = set()
    for item in raw:
        if not isinstance(item, dict):
            _fail("row must be an object")
        keys = tuple(item.keys())
        if keys != CLOSED_FIELDS:
            unknown = [key for key in item.keys() if key not in CLOSED_FIELDS]
            missing = [key for key in CLOSED_FIELDS if key not in item]
            if unknown:
                _fail("unknown key " + unknown[0])
            _fail("missing key " + missing[0])
        row_id = item["id"]
        if not isinstance(row_id, str) or row_id == "" or row_id in seen:
            _fail("bad id")
        seen.add(row_id)
        if item["method"] not in _METHODS:
            _fail("bad method")
        if item["auth"] not in _AUTHS:
            _fail("bad auth")
        if item["body_kind"] not in _BODY_KINDS:
            _fail("bad body_kind")
        if not isinstance(item["body"], dict):
            _fail("bad body")
        if item["body_kind"] == "none" and item["body"] != {}:
            _fail("body must be empty")
        if type(item["expect_status"]) is not int:
            _fail("bad expect_status")
        if not isinstance(item["setup"], str):
            _fail("bad setup")
        for flag in ("cold", "serial", "blast"):
            if type(item[flag]) is not bool:
                _fail("bad " + flag)
        path_text = item["path"]
        if not isinstance(path_text, str) or not path_text.startswith("/"):
            _fail("bad path")
        if "/api/v1" in path_text or "private" in path_text:
            _fail("bad path")
        rows.append(item)
    ids = {row["id"] for row in rows}
    for row in rows:
        setup = row["setup"]
        if setup != "" and setup not in ids:
            _fail("bad setup")
    return rows
