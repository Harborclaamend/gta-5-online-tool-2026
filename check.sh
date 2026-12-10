#!/bin/sh
set -eu
test -s presets.txt
grep -q . presets.txt
# 45c4-e523
