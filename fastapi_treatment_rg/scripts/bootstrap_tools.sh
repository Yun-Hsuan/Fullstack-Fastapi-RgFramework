#!/usr/bin/env bash
# Thin DELEGATE_HUB trampoline into host_toolchain fat bootstrap.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
exec bash "$ROOT/impl/substrate/host_toolchain/bootstrap_tools.sh"
