# red-green-agents

**Multi-agent orchestration with proof: a fix is merged only if its test was red before and green after.** By isoako.

One AI **lead**, several cheaper AI **workers**, each in a private copy of the project.
This is the method we use to develop a mobile 3D RTS (Godot 4.7), packaged as small scripts
you can use on any project. No game code is included.

*Türkçe özet aşağıda.*

## Quick start

Needs bash, coreutils (sha256sum, timeout), tar, diff and a command-line coding agent. The default worker is the Codex CLI.

```bash
git clone https://github.com/akoglan3241-cmyk/red-green-agents
cd red-green-agents

# optional: a second agent used when the first one dies without a report
export FALLBACK_CMD='opencode run -m <provider/model> "$1"'

bash scripts/new-job.sh ~/my-project storage1 templates/topic.example.md
bash scripts/watch.sh                                   # blocks until a job ends
bash scripts/status.sh                                  # all jobs at a glance
bash scripts/audit.sh ~/my-project jobs/storage1        # report, diff, red flags
bash scripts/review.sh ~/my-project jobs/storage1       # second agent, sees only task + diff
bash scripts/red-green.sh ~/my-project jobs/storage1 "npm test" tests/storage.test.js -- src/storage.js
bash scripts/apply.sh ~/my-project jobs/storage1        # all or nothing
```

Workers run code on your machine. Read the sandbox options of your agent before you start,
and never give a worker a folder that contains secrets.

## The loop

1. Pick one narrow topic.
2. Copy the project for the worker, so parallel tests never collide.
3. Brief it cold: goal, allowed and forbidden files, time limit, report format.
4. Run 3-4 in parallel and refill a slot as soon as it ends.
5. Audit the report and the diff. A report is a claim, not proof.
6. Merge only if the test was red before the fix and green after it.
7. Run the related tests and a smoke test, log it, commit.

## Rules that earned their place

- **Red before green.**
- **Real user paths only.**
- **Never loosen a test.**
- **Design is not a bug.**
- **"Nothing found" is a good result.**
- **Say what was not verified.**
- **Secrets never enter briefs, logs, commits or notes.**

## What is inside

| Path | Purpose |
| --- | --- |
| `scripts/new-job.sh` | copy the project, write the brief, start the worker |
| `scripts/run-worker.sh` | primary worker with one fallback |
| `scripts/watch.sh` | wait for the next finished job |
| `scripts/audit.sh` | diff plus red flags: out of scope, edited tests, deletions, secrets, no report |
| `scripts/status.sh` | state, age and change count of every job |
| `scripts/review.sh` | independent reviewer |
| `scripts/apply.sh` | copy changes only if in scope and the live files did not move |
| `tests/smoke.sh` | tests the toolkit itself with a fake worker (runs in CI) |
| `docs/research.md` | related projects and what we borrowed |
| `scripts/red-green.sh` | prove a fix on a throwaway copy |
| `scripts/godot-test.sh` | isolated headless Godot test that also fails on script errors |
| `templates/` | worker rules, example topic, `AGENTS.md`, progress log row |
| `docs/tools.md` | every tool we use, with links |
| `docs/godot.md`, `docs/memory.md` | Godot traps and how context survives sessions |
| `docs/audit-checklist.md`, `docs/case-studies.md` | how results are accepted or rejected |

## Türkçe özet

Bir yönetici yapay zeka işi küçük konulara böler; işçiler projenin ayrı kopyalarında paralel çalışır.
`new-job.sh` işi başlatır, `watch.sh` biteni bildirir, `audit.sh` farkı gösterir,
`red-green.sh` testin düzeltmesiz kırmızı, düzeltmeyle yeşil olduğunu kanıtlar.

## Related reading

- [Multi-agent orchestration](https://dev.meta.ai/models/muse-wonder)
