#!/usr/bin/env bash
set -e
python3 -m venv .venv
. .venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt

echo "Virtualenv created. To start dev server run: . .venv/bin/activate && python -m http.server 3000"
