#!/usr/bin/env bash
# Show a job's report and every file it changed compared with the live project.
# Usage: audit.sh <project-dir> <job-dir>
[ $# -eq 2 ] || { echo "usage: $0 <project-dir> <job-dir>" >&2; exit 2; }
[ -s "$2/REPORT.md" ] && sed -n '1,40p' "$2/REPORT.md" || echo "NO REPORT: treat as unverified"
echo "--- changed or new files"
(cd "$2/project" && find . -type f -newer ../STARTED | sort) | while read -r f; do
  if [ -f "$1/$f" ]; then
    cmp -s "$1/$f" "$2/project/$f" || { echo "M $f"; diff -u --strip-trailing-cr "$1/$f" "$2/project/$f" | sed -n '3,60p'; }
  else
    echo "A $f"
  fi
done
