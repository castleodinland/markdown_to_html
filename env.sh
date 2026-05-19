#!/usr/bin/env bash
set -euo pipefail

python3 -m pip install -r requirements_v12.18.txt
python3 -m playwright install chromium
python3 -m playwright install chrome
