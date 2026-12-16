#!/usr/bin/env bash
# Fat host_toolchain recipe: pin bun+uv into repo .tools/bin only (clean grid).
# Never writes ~/.bun or ~/.local/bin.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
PINS="$SCRIPT_DIR/tool_pins.env"

# shellcheck disable=SC1091
set -a
. "$PINS"
set +a

TOOLS="$ROOT/.tools"
BIN="$TOOLS/bin"
CACHE="$TOOLS/cache"
mkdir -p "$BIN" "$CACHE"

need_cmd() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "bootstrap_tools: missing required host helper: $1" >&2
    exit 1
  }
}

need_cmd curl
need_cmd unzip

install_bun() {
  local target="$BIN/bun"
  if [[ -x "$target" ]]; then
    local have
    have="$("$target" --version 2>/dev/null || true)"
    if [[ "$have" == "$BUN_VERSION" ]]; then
      echo "bootstrap_tools: bun $BUN_VERSION already at .tools/bin/bun"
      return 0
    fi
  fi

  if [[ -x "$TOOLS/bun-linux-x64/bun" ]]; then
    local orphan
    orphan="$("$TOOLS/bun-linux-x64/bun" --version 2>/dev/null || true)"
    if [[ "$orphan" == "$BUN_VERSION" ]]; then
      ln -sfn "../bun-linux-x64/bun" "$target"
      echo "bootstrap_tools: linked bun $BUN_VERSION from .tools/bun-linux-x64"
      return 0
    fi
  fi

  local zip="$CACHE/bun-${BUN_VERSION}-linux-x64.zip"
  local url="https://github.com/oven-sh/bun/releases/download/bun-v${BUN_VERSION}/bun-linux-x64.zip"
  echo "bootstrap_tools: downloading bun $BUN_VERSION"
  curl -fsSL "$url" -o "$zip"
  rm -rf "$TOOLS/bun-linux-x64"
  unzip -q -o "$zip" -d "$TOOLS"
  chmod +x "$TOOLS/bun-linux-x64/bun"
  ln -sfn "../bun-linux-x64/bun" "$target"
  echo "bootstrap_tools: installed bun $BUN_VERSION -> .tools/bin/bun"
}

install_uv() {
  local target="$BIN/uv"
  local uv_home="$TOOLS/uv-${UV_VERSION}"
  if [[ -x "$target" ]]; then
    local have
    have="$("$target" --version 2>/dev/null | awk '{print $2}' || true)"
    if [[ "$have" == "$UV_VERSION" ]]; then
      echo "bootstrap_tools: uv $UV_VERSION already at .tools/bin/uv"
      return 0
    fi
  fi

  echo "bootstrap_tools: downloading uv $UV_VERSION"
  rm -rf "$uv_home"
  mkdir -p "$uv_home"
  curl -fsSL "https://astral.sh/uv/${UV_VERSION}/install.sh" \
    | env UV_INSTALL_DIR="$uv_home" UV_NO_MODIFY_PATH=1 sh

  if [[ -x "$uv_home/uv" ]]; then
    ln -sfn "../uv-${UV_VERSION}/uv" "$target"
  elif [[ -x "$uv_home/bin/uv" ]]; then
    ln -sfn "../uv-${UV_VERSION}/bin/uv" "$target"
  else
    echo "bootstrap_tools: uv install finished but binary missing under $uv_home" >&2
    exit 1
  fi
  echo "bootstrap_tools: installed uv $UV_VERSION -> .tools/bin/uv"
}

install_bun
install_uv

echo "bootstrap_tools: clean grid ready"
echo "  $BIN/bun -> $("$BIN/bun" --version)"
echo "  $BIN/uv  -> $("$BIN/uv" --version)"
