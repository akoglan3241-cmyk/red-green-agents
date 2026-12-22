#!/usr/bin/env bash
# One line per job: state, minutes, report, changed files.
here=$(cd "$(dirname "$0")" && pwd); . "$here/lib.sh"
printf '%-24s %-8s %5s %-7s %s\n' JOB STATE MIN REPORT CHANGED
for d in "${JOBS_DIR:-./jobs}"/*/; do
  d=${d%/}; [ -f "$d/STARTED" ] || continue
  state=running; end=$(date +%s)
  if [ -f "$d/ENDED" ]; then
    rc=$(cat "$d/ENDED"); state=done
    [ "$rc" = 0 ] || state="rc=$rc"; [ "$rc" = 124 ] && state=timeout
    end=$(date -r "$d/ENDED" +%s)
  fi
  report=no; [ -s "$d/REPORT.md" ] && report=yes
  printf '%-24s %-8s %5s %-7s %s\n' "${d##*/}" "$state" "$(( (end - $(cat "$d/STARTED")) / 60 ))" "$report" "$(changes "$d" | wc -l | tr -d ' ')"
done
