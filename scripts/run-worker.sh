#!/usr/bin/env bash
# Run one worker inside its job folder; fall back once if it dies without a report.
job=$1
cd "$job" || exit 1
prompt=$(cat PROMPT.md)
default_worker='codex exec --skip-git-repo-check -s workspace-write "$1"'
bash -c "${WORKER_CMD:-$default_worker}" worker "$prompt"
rc=$?
if [ ! -s REPORT.md ] && [ -n "${FALLBACK_CMD:-}" ]; then
  echo "primary worker left no report (rc=$rc), trying fallback"
  bash -c "$FALLBACK_CMD" worker "$prompt"
  rc=$?
fi
echo "$rc" > ENDED
