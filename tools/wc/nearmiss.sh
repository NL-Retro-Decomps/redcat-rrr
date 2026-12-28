#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 The redcat-rrr contributors
# Additional attribution term under GPL section 7(b): see NOTICE.md
# nearmiss.sh: rank every near miss of src/check.sh by instruction diffs (fndiff.py), smallest first.
# Prints "DIFFS 0xADDR name" lines; src/nearmiss.txt is built from this.
# usage: tools/wc/nearmiss.sh [> .work/nm_ranked.txt]
cd "$(dirname "$0")/../.." || exit 1
PY=.work/venv/bin/python
src/check.sh 2>&1 | grep "differs from" | awk '{print $1, $6}' |
while read n a; do
    r=
    for o in .work/src/*.OBJ; do
        r=$($PY tools/wc/fndiff.py rrr "$o" "${n%_}" "$a" 2>&1 | tail -1 |
            grep -oE "[0-9]+ instruction diffs" | cut -d' ' -f1)
        [ -n "$r" ] && break
    done
    echo "${r:-?} $a ${n%_}"
done | sort -n
