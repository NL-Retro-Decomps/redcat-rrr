#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 The redcat-rrr contributors
# Additional attribution term under GPL section 7(b): see NOTICE.md
# Print one function from .work/ghidra/<prog>.c (decomp.sh output).
#   tools/ghidra/fn.sh rrr 0x11526 [more addrs...]
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
PROG=$1; shift
for a in "$@"; do
    a=$(printf '%08x' "$a")
    awk -v a="$a" '/^\/\/ ==== /{p = ($3 == a)} p' "$ROOT/.work/ghidra/$PROG.c"
done
