#!/usr/bin/env bash
# Run one Godot test scene headless with isolated user data and a time limit.
# Usage: godot-test.sh <project-dir> <res://path.tscn>     env: GODOT, TEST_TIMEOUT
[ $# -eq 2 ] || { echo "usage: $0 <project-dir> <scene>" >&2; exit 2; }
data=$(mktemp -d); log=$(mktemp); trap 'rm -rf "$data" "$log"' EXIT
APPDATA="$data" XDG_DATA_HOME="$data" timeout "${TEST_TIMEOUT:-600}" \
  "${GODOT:-godot}" --headless --path "$1" "$2" > "$log" 2>&1
rc=$?
cat "$log"
if grep -qE 'SCRIPT ERROR|Parse Error' "$log"; then echo "FAIL: script error in log"; exit 1; fi
exit $rc
