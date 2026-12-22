#!/usr/bin/env bash
# Prove a fix: the test must FAIL without it and PASS with it.
# Usage: red-green.sh <project-dir> <job-dir> "<test command>" <test-files> -- <fix-files>
# Paths are relative to the project. Works on a throwaway copy, never on the live tree.
set -u
[ $# -ge 6 ] || { echo "usage: $0 <project> <job> \"<cmd>\" <test files...> -- <fix files...>" >&2; exit 2; }
project=$1 job=$2 cmd=$3; shift 3
tests=(); while [ $# -gt 0 ] && [ "$1" != "--" ]; do tests+=("$1"); shift; done
[ "${1:-}" = "--" ] && shift
fixes=("$@")
[ ${#tests[@]} -gt 0 ] && [ ${#fixes[@]} -gt 0 ] || { echo "need test files and fix files" >&2; exit 2; }
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
(cd "$project" && tar --exclude=.git -cf - .) | (cd "$work" && tar -xf -)
put() { mkdir -p "$work/$(dirname "$1")" && cp "$job/project/$1" "$work/$1"; }
for f in "${tests[@]}"; do put "$f" || exit 2; done
if (cd "$work" && bash -c "$cmd"); then echo "REJECT: test passes without the fix"; exit 1; fi
for f in "${fixes[@]}"; do put "$f" || exit 2; done
if (cd "$work" && bash -c "$cmd"); then echo "ACCEPT: red before, green after"; exit 0; fi
echo "REJECT: test still fails with the fix"; exit 1
