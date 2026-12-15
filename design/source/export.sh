#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
bash design/source/build.sh
python3 design/mockups/gen_annotations.py --check
