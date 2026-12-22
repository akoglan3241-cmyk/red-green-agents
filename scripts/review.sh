#!/usr/bin/env bash
# Second opinion: a fresh agent sees only the task and the diff, never the worker's report.
# Usage: review.sh <project-dir> <job-dir>     env: REVIEW_CMD (prompt as "$1")
[ $# -eq 2 ] || { echo "usage: $0 <project-dir> <job-dir>" >&2; exit 2; }
here=$(cd "$(dirname "$0")" && pwd); . "$here/lib.sh"
project=$1 job=$2
diffs=$(changes "$job" | while IFS=$'\t' read -r kind path; do
  case $kind in
    M) diff -u --strip-trailing-cr "$project/$path" "$job/project/$path" ;;
    A) diff -u /dev/null "$job/project/$path" ;;
    D) echo "DELETED $path" ;;
  esac
done)
[ -n "$diffs" ] || { echo "nothing to review"; exit 0; }
prompt="Review this change. Do not edit files. Answer APPROVE or REJECT on the first line, then reasons.
Reject if: a real user cannot reach the problem, a check was weakened, the scope grew, or intended behaviour changed.

TASK:
$(sed -n '/^TASK:/,$p' "$job/PROMPT.md")

DIFF:
$diffs"
default_reviewer='codex exec --skip-git-repo-check -s read-only "$1"'
bash -c "${REVIEW_CMD:-$default_reviewer}" reviewer "$prompt" | tee "$job/REVIEW.md"
