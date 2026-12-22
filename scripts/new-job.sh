#!/usr/bin/env bash
# Start one worker on a private copy of a project.
# Usage: new-job.sh <project-dir> <job-name> <topic-file>
# Env:   JOBS_DIR   where job folders live              (default: ./jobs)
#        WORKER_CMD primary worker, reads prompt as $1  (default: Codex CLI)
#        FALLBACK_CMD used when the primary fails without a report
set -euo pipefail
[ $# -eq 3 ] || { echo "usage: $0 <project-dir> <job-name> <topic-file>" >&2; exit 2; }
project=$1 name=$2 topic=$3
here=$(cd "$(dirname "$0")/.." && pwd)
jobs=${JOBS_DIR:-./jobs}
job=$jobs/$name
[ -e "$job" ] && { echo "job '$name' already exists, pick a new name" >&2; exit 1; }
[ -d "$project" ] || { echo "no such project: $project" >&2; exit 1; }
mkdir -p "$job/project"
# Copy without VCS data. Add your own excludes for large caches.
(cd "$project" && tar --exclude=.git -cf - .) | (cd "$job/project" && tar -xf -)
cat "$here/templates/shared-header.md" "$topic" > "$job/PROMPT.md"
touch "$job/STARTED"
nohup bash "$here/scripts/run-worker.sh" "$job" > "$job/worker.log" 2>&1 < /dev/null &
echo "started $name"
