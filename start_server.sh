#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PYTHON="$ROOT_DIR/.venv/bin/python"
PYMOL_PYTHON="$ROOT_DIR/tools/pymol_env/bin/python"

if [ -x "$PYTHON" ] && "$PYTHON" -c "import fastapi, uvicorn" 2>/dev/null; then
  :
elif [ -x "$PYMOL_PYTHON" ] && "$PYMOL_PYTHON" -c "import fastapi, uvicorn" 2>/dev/null; then
  PYTHON="$PYMOL_PYTHON"
else
  echo "No se encontro un entorno Python valido. Ejecuta ./install.sh primero." >&2
  exit 1
fi

HOST="${PYMOL_API_HOST:-127.0.0.1}"
PORT="${PYMOL_API_PORT:-8010}"

cd "$ROOT_DIR"
exec "$PYTHON" -m uvicorn app:app --host "$HOST" --port "$PORT"
