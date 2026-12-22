#!/usr/bin/env bash
# End-to-end test of the toolkit with a fake worker. No AI agent needed.
here=$(cd "$(dirname "$0")/.." && pwd); T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
fails=0
ok() { if eval "$2" >/dev/null 2>&1; then echo "ok   $1"; else echo "FAIL $1"; fails=1; fi; }
mkdir -p "$T/proj/src" "$T/proj/tests"; echo 'echo 1' > "$T/proj/src/a.sh"; echo keep > "$T/proj/tests/old_test.sh"
printf 'ALLOW: src/* tests/new_*\nFix the number.\n' > "$T/topic.md"
export JOBS_DIR=$T/jobs POLL_SECONDS=1
export WORKER_CMD='false'
export FALLBACK_CMD='cd project && echo "echo 2" > src/a.sh && echo "[ \"\$(bash src/a.sh)\" = 2 ]" > tests/new_test.sh && echo report > ../REPORT.md'
ok "job starts"            'bash "$here/scripts/new-job.sh" "$T/proj" j1 "$T/topic.md"'
ok "watch reports the end" 'timeout 30 bash "$here/scripts/watch.sh" | grep "ENDED j1"'
ok "status lists it"       'bash "$here/scripts/status.sh" | grep -E "j1 +done"'
ok "clean audit passes"    'bash "$here/scripts/audit.sh" "$T/proj" "$T/jobs/j1"'
ok "red then green"        'bash "$here/scripts/red-green.sh" "$T/proj" "$T/jobs/j1" "bash tests/new_test.sh" tests/new_test.sh -- src/a.sh'
ok "useless test rejected" '! bash "$here/scripts/red-green.sh" "$T/proj" "$T/jobs/j1" true tests/new_test.sh -- src/a.sh'
ok "review runs"           'REVIEW_CMD="echo APPROVE" bash "$here/scripts/review.sh" "$T/proj" "$T/jobs/j1" | grep APPROVE'
echo 'echo 9' > "$T/proj/src/a.sh"
ok "stale live file refused" '! bash "$here/scripts/apply.sh" "$T/proj" "$T/jobs/j1"'
echo 'echo 1' > "$T/proj/src/a.sh"
ok "apply copies changes"  'bash "$here/scripts/apply.sh" "$T/proj" "$T/jobs/j1" && [ "$(bash "$T/proj/src/a.sh")" = 2 ]'
echo changed > "$T/jobs/j1/project/tests/old_test.sh"
ok "test edit is flagged"  'bash "$here/scripts/audit.sh" "$T/proj" "$T/jobs/j1" | grep "existing test changed"'
ok "scope is enforced"     'bash "$here/scripts/audit.sh" "$T/proj" "$T/jobs/j1" | grep "out of scope"'
ok "timeout is reported"   'WORKER_CMD="sleep 20" FALLBACK_CMD= JOB_TIMEOUT=1 bash "$here/scripts/new-job.sh" "$T/proj" j2 "$T/topic.md" && timeout 30 bash "$here/scripts/watch.sh" | grep "j2 rc=124"'
ok "job limit holds"       'WORKER_CMD="sleep 5" MAX_JOBS=1 bash "$here/scripts/new-job.sh" "$T/proj" j3 "$T/topic.md" && ! MAX_JOBS=1 bash "$here/scripts/new-job.sh" "$T/proj" j4 "$T/topic.md"'
exit $fails
