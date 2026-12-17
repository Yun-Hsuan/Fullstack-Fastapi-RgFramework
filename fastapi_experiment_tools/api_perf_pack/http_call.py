"""One HTTP call via urllib. No auth policy and no JSON parsing."""

import http.client
import time
import urllib.error
import urllib.request


def request_once(method, url, headers, body, timeout_s=30):
    start = time.perf_counter()
    data = body if body else None
    header_map = dict(headers) if headers else {}
    req = urllib.request.Request(url, data=data, headers=header_map, method=method)
    try:
        with urllib.request.urlopen(req, timeout=timeout_s) as resp:
            payload = resp.read()
            status = resp.status
    except urllib.error.HTTPError as exc:
        payload = exc.read()
        status = exc.code
    except (
        urllib.error.URLError,
        TimeoutError,
        ConnectionError,
        http.client.HTTPException,
        OSError,
    ):
        elapsed = round((time.perf_counter() - start) * 1000, 3)
        return (0, b"", elapsed)
    elapsed = round((time.perf_counter() - start) * 1000, 3)
    return (status, payload, elapsed)
