"""Compare three labeled result files. Latency does not change the exit code."""

import json
from pathlib import Path

from catalog_load import load_catalog


_LABELS = ("baseline", "treatment-record-011", "treatment-hot-cold", "treatment-head")


def compare_results(catalog, three_payloads):
    if tuple(three_payloads.keys()) != _LABELS:
        return 1
    catalog_ids = [row["id"] for row in catalog]
    has_status_error = False
    for label in _LABELS:
        payload = three_payloads[label]
        if payload.get("label") != label:
            return 1
        rows = payload.get("rows")
        if not isinstance(rows, dict):
            return 1
        if set(rows.keys()) != set(catalog_ids):
            return 1
        for row in rows.values():
            if row.get("error_count", 1) != 0:
                has_status_error = True
    for row_id in catalog_ids:
        print(_line(row_id, three_payloads))
    if has_status_error:
        return 1
    return 0


def compare_saved(three_payloads):
    catalog = load_catalog(Path(__file__).resolve().parent / "catalog.json")
    return compare_results(catalog, three_payloads)


def _fmt(value):
    if value is None:
        return "null"
    return str(value)


def _pick(payload, row_id, kind, field):
    row = payload["rows"][row_id]
    if kind == "cold":
        return row.get("cold_ms")
    if kind == "errors":
        return row.get("error_count")
    block = row.get("serial") if kind == "serial" else row.get("blast")
    if not block:
        return None
    return block.get(field)


def _triple(three_payloads, row_id, kind, field):
    parts = [_fmt(_pick(three_payloads[label], row_id, kind, field)) for label in _LABELS]
    return "|".join(parts)


def _line(row_id, three_payloads):
    return " ".join(
        [
            row_id,
            "cold_ms",
            _triple(three_payloads, row_id, "cold", None),
            "serial_p50",
            _triple(three_payloads, row_id, "serial", "p50_ms"),
            "serial_p95",
            _triple(three_payloads, row_id, "serial", "p95_ms"),
            "serial_p99",
            _triple(three_payloads, row_id, "serial", "p99_ms"),
            "blast_p50",
            _triple(three_payloads, row_id, "blast", "p50_ms"),
            "blast_p95",
            _triple(three_payloads, row_id, "blast", "p95_ms"),
            "blast_p99",
            _triple(three_payloads, row_id, "blast", "p99_ms"),
            "errors",
            _triple(three_payloads, row_id, "errors", None),
        ]
    )
