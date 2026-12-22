#!/usr/bin/env bash
# Copy a job's changes into the live project. Refuses when it is not safe.
# Usage: apply.sh <project-dir> <job-dir>   (run audit.sh and red-green.sh first)
[ $# -eq 2 ] || { echo "usage: $0 <project-dir> <job-dir>" >&2; exit 2; }
here=$(cd "$(dirname "$0")" && pwd); . "$here/lib.sh"
project=$1 job=$2
list=$(changes "$job")
[ -n "$list" ] || { echo "nothing to apply"; exit 0; }
# check everything first, then copy: all or nothing
problems=0
while IFS=$'\t' read -r kind path; do
  allowed "$job" "$path" || { echo "out of scope: $path"; problems=1; }
  base=$(awk -F'\t' -v p="$path" '$2==p {print $1}' "$job/BASE")
  if [ -f "$project/$path" ]; then
    now=$(sha256sum < "$project/$path" | cut -d' ' -f1)
    [ "$now" = "$base" ] || { echo "live file changed since the job started: $path"; problems=1; }
  elif [ -n "$base" ]; then
    echo "live file is gone: $path"; problems=1
  fi
done <<< "$list"
[ "$problems" = 0 ] || { echo "NOT APPLIED"; exit 1; }
while IFS=$'\t' read -r kind path; do
  if [ "$kind" = D ]; then echo "skipped deletion, remove by hand: $path"; continue; fi
  mkdir -p "$project/$(dirname "$path")" && cp "$job/project/$path" "$project/$path" && echo "applied $path"
done <<< "$list"
