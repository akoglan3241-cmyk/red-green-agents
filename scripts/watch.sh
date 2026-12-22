#!/usr/bin/env bash
# Block until one job ends, print it, and mark it seen. Run again for the next one.
jobs=${JOBS_DIR:-./jobs}
while :; do
  for f in "$jobs"/*/ENDED; do
    [ -e "$f" ] || continue
    d=${f%/ENDED}
    [ -e "$d/SEEN" ] && continue
    touch "$d/SEEN"
    report=missing
    [ -s "$d/REPORT.md" ] && report=present
    echo "ENDED ${d##*/} rc=$(cat "$f") report=$report"
    exit 0
  done
  sleep "${POLL_SECONDS:-15}"
done
