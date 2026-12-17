"""API performance pack runner.

The tool does not start servers and does not run git.
baseline cwd fastapi_baseline_snapshot/backend
uv run uvicorn app.main:app --host 127.0.0.1 --port 8000
treatment cwd fastapi_treatment_rg
PYTHONPATH=. ./scripts/uv run uvicorn --factory impl.substrate.compose_runtime.substrate_asgi_factory.substrate_asgi_factory:create_app --host 127.0.0.1 --port 8000
One server, no --reload.
The human checks out the commit for the label. The tool does not.
treatment-record-011 is 54483afc4329cba900991051684df55d830f2cf5.
treatment-hot-cold is ca93f3d51149e07c4dba9e91dba6fdafb612f2d5.
treatment-head is 00911d0bc53e818f194f62d07b55845c10557156.
"""

import argparse
import json
import os
import sys
import time
from pathlib import Path

from compare_print import compare_saved
from phases import CatalogError, read_catalog, run_catalog


LABELS = ("baseline", "treatment-record-011", "treatment-hot-cold", "treatment-head")


def run_main(argv):
    parser = argparse.ArgumentParser(prog="run_pack.py run")
    parser.add_argument("--base-url", required=True)
    parser.add_argument("--label", required=True)
    parser.add_argument("--email", default=None)
    parser.add_argument("--password", default=None)
    args = parser.parse_args(argv)
    if args.label not in LABELS or args.base_url.endswith("/"):
        return 4
    email = args.email or os.environ.get("FIRST_SUPERUSER")
    password = args.password or os.environ.get("FIRST_SUPERUSER_PASSWORD")
    if not email or not password:
        return 4
    try:
        rows = read_catalog()
    except CatalogError:
        return 4
    code, payload = run_catalog(
        rows,
        args.base_url,
        email,
        password,
        label=args.label,
    )
    if payload is not None:
        _write_result(payload)
    return code


def compare_main(argv):
    parser = argparse.ArgumentParser(prog="run_pack.py compare")
    parser.add_argument("--baseline", required=True)
    parser.add_argument("--treatment-record-011", required=True)
    parser.add_argument("--treatment-hot-cold", required=True)
    parser.add_argument("--treatment-head", required=True)
    args = parser.parse_args(argv)
    payloads = {}
    for label in LABELS:
        path = getattr(args, label.replace("-", "_"))
        payloads[label] = json.loads(Path(path).read_text(encoding="utf-8"))
    return compare_saved(payloads)


def _write_result(payload):
    out_dir = Path(__file__).resolve().parent / "out"
    out_dir.mkdir(exist_ok=True)
    stamp = time.strftime("%Y%m%dT%H%M%SZ", time.gmtime())
    path = out_dir / (payload["label"] + "-" + stamp + ".json")
    path.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")


DISPATCH = {"run": run_main, "compare": compare_main}


def main(argv=None):
    if argv is None:
        argv = sys.argv[1:]
    if not argv or argv[0] not in DISPATCH:
        return 4
    return DISPATCH[argv[0]](argv[1:])


if __name__ == "__main__":
    sys.exit(main())
