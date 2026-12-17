#!/usr/bin/env bash
# Launch a child command under the closed subject env profile.
# Usage: ./run_with_subject_env.sh <label> -- <command> [args...]
set -euo pipefail

PACK_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=subject_env.sh
source "${PACK_DIR}/subject_env.sh"

usage() {
  echo "usage: $0 <label> -- <command> [args...]" >&2
  echo "labels: baseline | treatment-record-011 | treatment-hot-cold | treatment-head" >&2
}

if [[ $# -lt 3 ]]; then
  usage
  exit 2
fi

LABEL="$1"
shift

if ! subject_env_validate_label "${LABEL}"; then
  echo "error: unknown label: ${LABEL}" >&2
  usage
  exit 2
fi

if [[ "${1:-}" != "--" ]]; then
  echo "error: missing -- before command" >&2
  usage
  exit 2
fi
shift

if [[ $# -lt 1 ]]; then
  echo "error: empty command after --" >&2
  usage
  exit 2
fi

case "${LABEL}" in
  baseline)
    export UV_PROJECT_ENVIRONMENT="${SUBJECT_ENV_BASELINE_UV_PROJECT_ENVIRONMENT}"
    exec "$@"
    ;;
  treatment-record-011|treatment-hot-cold|treatment-head)
    exec env -u UV_PROJECT_ENVIRONMENT "$@"
    ;;
esac

echo "error: unreachable profile for label: ${LABEL}" >&2
exit 2
