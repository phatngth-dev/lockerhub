#!/usr/bin/env python3
"""Compatibility shim for earlier design source paths.

The modular split now lives in helpers.py (tokens and primitives), kit.py
(composed components), pages/pXX_*.py (one builder per frame), and main.py
(OpenPencil pipeline). Old M1 to M12 builders from the earlier design set were
retired when the 24-frame Material 3 pack replaced them.
"""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403
