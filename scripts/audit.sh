#!/usr/bin/env bash
# Report, changed files and automatic red flags for one job.
# Usage: audit.sh <project-dir> <job-dir>      exit 1 when a red flag is raised
# Env:   TEST_GLOB pattern of test files (default: *test*)
[ $# -eq 2 ] || { echo "usage: $0 <project-dir> <job-dir>" >&2; exit 2; }
here=$(cd "$(dirname "$0")" && pwd); . "$here/lib.sh"
project=$1 job=$2 flags=0
flag() { echo "RED FLAG: $*"; flags=$((flags+1)); }
if [ -s "$job/REPORT.md" ]; then sed -n '1,40p' "$job/REPORT.md"; else flag "no report, treat as unverified"; fi
echo "--- changes"
while IFS=$'\t' read -r kind path; do
  [ -n "$kind" ] || continue
  echo "$kind $path"
  allowed "$job" "$path" || flag "out of scope: $path"
  shopt -s nocasematch
  [[ $kind != A && $path == ${TEST_GLOB:-*test*} ]] && flag "existing test changed: $path"
  shopt -u nocasematch
  [ "$kind" = D ] && { flag "file deleted: $path"; continue; }
  if grep -qE '(AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY|ghp_[A-Za-z0-9]{36}|sk-[A-Za-z0-9_-]{32,})' "$job/project/$path" 2>/dev/null; then
    flag "possible secret in $path"
  fi
  [ "$kind" = M ] && diff -u --strip-trailing-cr "$project/$path" "$job/project/$path" | sed -n '3,60p'
done < <(changes "$job")
echo "--- red flags: $flags"
[ "$flags" -eq 0 ]
