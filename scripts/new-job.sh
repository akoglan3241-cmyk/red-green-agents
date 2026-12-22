#!/usr/bin/env bash
# Start one worker on a private copy of a project.
# Usage: new-job.sh <project-dir> <job-name> <topic-file>
# A topic line "ALLOW: src/a/* tests/new_*" limits which files the job may change.
# Env: JOBS_DIR (./jobs), MAX_JOBS (4), JOB_TIMEOUT seconds (3600),
#      WORKER_CMD / FALLBACK_CMD: commands that receive the prompt as "$1"
set -euo pipefail
[ $# -eq 3 ] || { echo "usage: $0 <project-dir> <job-name> <topic-file>" >&2; exit 2; }
project=$1 name=$2 topic=$3
here=$(cd "$(dirname "$0")/.." && pwd)
. "$here/scripts/lib.sh"
jobs=${JOBS_DIR:-./jobs}
job=$jobs/$name
[ -e "$job" ] && { echo "job '$name' already exists, pick a new name" >&2; exit 1; }
[ -d "$project" ] || { echo "no such project: $project" >&2; exit 1; }
running=0
for d in "$jobs"/*/; do [ -f "$d/STARTED" ] && [ ! -f "$d/ENDED" ] && running=$((running+1)); done
[ "$running" -lt "${MAX_JOBS:-4}" ] || { echo "already $running jobs running (MAX_JOBS)" >&2; exit 1; }
mkdir -p "$job/project"
(cd "$project" && tar --exclude=.git -cf - .) | (cd "$job/project" && tar -xf -)
manifest "$job/project" > "$job/BASE"
cat "$here/templates/shared-header.md" "$topic" > "$job/PROMPT.md"
sed -n 's/^ALLOW: *//p' "$topic" > "$job/ALLOW"
date +%s > "$job/STARTED"
nohup bash "$here/scripts/run-worker.sh" "$job" > "$job/worker.log" 2>&1 < /dev/null &
echo "started $name"
