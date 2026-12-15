#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
/tmp/opencode/pdfvenv/bin/python design/source/build_design.py
