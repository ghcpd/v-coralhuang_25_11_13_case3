#!/usr/bin/env bash
set -euo pipefail

PYTHON_CMD=python3
if ! command -v "$PYTHON_CMD" &>/dev/null; then
  PYTHON_CMD=python
fi

if ! command -v "$PYTHON_CMD" &>/dev/null; then
  echo "Python is not installed or not on PATH."
  exit 1
fi

OS_TYPE=$(uname -s 2>/dev/null || echo Unknown)
case "$OS_TYPE" in
  Darwin*) OS_HINT="macOS" ;;
  Linux*) OS_HINT="Linux" ;;
  *) OS_HINT="$OS_TYPE" ;;
esac

echo "Detected operating system: $OS_HINT"

VENV_DIR=".venv"
if [ ! -d "$VENV_DIR" ]; then
  "$PYTHON_CMD" -m venv "$VENV_DIR"
fi

# shellcheck disable=SC1090
source "$VENV_DIR/bin/activate"
pip install --upgrade pip
pip install -r requirements.txt

echo "Development environment ready. Use 'source $VENV_DIR/bin/activate' before running tests or scripts."
