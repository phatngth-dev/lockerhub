#!/usr/bin/env python3
"""Compatibility entry point for the modular LockSys design builder.

The build order lives in pages/__init__.py and the OpenPencil pipeline lives in
main.py, mirroring the taphoa-pos-dev3 helpers/kit/page_*/main split.
"""
import sys

from main import main

if __name__ == "__main__":
    sys.exit(main())
