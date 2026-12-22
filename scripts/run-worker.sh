#!/usr/bin/env bash
# Run one worker inside its job folder, with a time limit and one fallback.
job=$1
cd "$job" || exit 1
prompt=$(cat PROMPT.md)
limit=${JOB_TIMEOUT:-3600}
default_worker='codex exec --skip-git-repo-check -s workspace-write "$1"'
timeout "$limit" bash -c "${WORKER_CMD:-$default_worker}" worker "$prompt"
rc=$?
if [ ! -s REPORT.md ] && [ -n "${FALLBACK_CMD:-}" ]; then
  echo "primary worker left no report (rc=$rc), trying fallback"
  timeout "$limit" bash -c "$FALLBACK_CMD" worker "$prompt"
  rc=$?
fi
echo "$rc" > ENDED
