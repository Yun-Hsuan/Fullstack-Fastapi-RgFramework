"""Nearest-rank percentiles. Status mismatches stay out of the rank set."""

import math


def nearest_rank(sorted_ms, p):
    if not sorted_ms:
        return None
    index = math.ceil(p * len(sorted_ms)) - 1
    if index < 0:
        index = 0
    if index >= len(sorted_ms):
        index = len(sorted_ms) - 1
    return sorted_ms[index]


def summarize(samples, expect_status):
    kept = sorted(ms for ms, status in samples if status == expect_status)
    error_count = sum(1 for _ms, status in samples if status != expect_status)
    return {
        "p50_ms": nearest_rank(kept, 0.50),
        "p95_ms": nearest_rank(kept, 0.95),
        "p99_ms": nearest_rank(kept, 0.99),
        "n": len(kept),
        "error_count": error_count,
    }
