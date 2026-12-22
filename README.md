# isoako - Multi-agent orchestration

How we develop a mobile 3D RTS (Godot 4.7, GDScript) with one AI "lead" and several cheaper AI "workers".
This repository describes the method only. It contains no game code.

*Türkçe özet aşağıda.*

## Roles

| Role | Job |
| --- | --- |
| Owner | Sets the goal, decides product questions, is the only one who can approve irreversible actions |
| Lead (Claude Code) | Splits work, writes briefs, audits results, runs tests on the live project, commits |
| Workers (Codex CLI first, OpenCode as fallback) | One narrow task each, in a private copy of the project |

## The loop

1. **Pick a narrow topic** ("villager job switching", "storage cap and overflow").
2. **Copy the project** into a private folder per worker, so parallel tests never collide.
3. **Write a cold-start brief**: goal, allowed files, forbidden files, time limit, required report.
4. **Run 3-4 workers in parallel**; a watcher script reports each one as it ends.
5. **Audit**: read the report and the diff. A report is a claim, not proof.
6. **Prove on the live project**: the new test must fail before the fix and pass after it.
7. **Run related tests, a compile audit and a smoke test**, update the progress log, commit.
8. Refill the free slot.

## Rules that earned their place

- **Red before green.** No fix is merged without a test that failed on the unchanged code.
- **Real player paths only.** A bug that appears only when a test pokes internal fields is rejected.
- **Never loosen a test.** If an expectation is stale, move the assertion to where the information lives now and keep the check count.
- **Design is not a bug.** Behaviour that code comments or existing tests describe as intended stays.
- **Headless honesty.** Render-only checks are listed as SKIPPED, never silently passed.
- **One concern per commit**, explicit paths, no bulk staging.
- **"Nothing found" is a good result.** Many topics end with no change.
- **Say what was not verified** (no phone, no screenshots, a flaky run).
- **Secrets never enter briefs, logs, commits or notes.**

## A brief that works

```text
TOPIC: <one topic only>
ALLOWED / FORBIDDEN FILES: ...
CHECK: drive shipped player actions; add one small test that FAILS on unchanged code
FIX: smallest change; no balance changes; do not edit existing tests
LIMIT: 45 minutes; run tests in the foreground
REPORT.md: cause, change, result lines quoted verbatim, unresolved, NOT VERIFIED
```

## What went wrong along the way

- Workers that stopped early produced reports with no result line. Treat as unverified.
- Contradictory rules in a brief make a worker do nothing. Check the shared header against the task.
- A fix can create a new gap elsewhere (making working villagers react to the alarm meant they then lost their job). Audit the neighbours.
- A loaded machine causes timeouts and one-off red runs. Re-run and compare with the old code before blaming the change.

## Türkçe özet

Bir yönetici yapay zeka işi küçük parçalara böler; işçiler projenin ayrı kopyalarında paralel çalışır.
Bir düzeltme ancak testi düzeltmeden önce kırmızı, sonra yeşil ise alınır. Testler gevşetilmez,
tasarım kararları hata sayılmaz, doğrulanmayan şey "doğrulanmadı" diye yazılır.

## Related reading

- [Multi-agent orchestration](https://dev.meta.ai/models/muse-wonder)
