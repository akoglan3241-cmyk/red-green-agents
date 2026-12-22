# Related projects and what we took from them

Read from their public READMEs; we did not run them and copied no code.

| Project | Idea worth knowing | What we do with it |
| --- | --- | --- |
| [AgentXFlow](https://github.com/harlixay7/AgentXFlow) | write scopes, machine verification instead of self-reports, merge queue | `ALLOW:` globs, `apply.sh` |
| [prax-agent](https://github.com/PraxWorks/prax-agent) | reviewer with a separate context, shared time budget | `review.sh`, `JOB_TIMEOUT` |
| [shift](https://github.com/chen9965/shift) | competing patches, tests designed separately | not yet |
| [worktrunk](https://github.com/max-sixty/worktrunk) | fast git worktrees for parallel agents | worth using for large repositories; we copy folders |
| [ccpm](https://github.com/automazeio/ccpm) | GitHub issues as shared state, instant status without an LLM | `status.sh` |
| [spec-kitty](https://github.com/open-kitty/spec-kitty) | lanes: planned, in progress, review, done | not yet |
| [agent-orchestrator](https://github.com/OrchestratorInc/agent-orchestrator) | CI failures and review comments go back to the owning worker | not yet |
| [loop-engineering](https://github.com/cobusgreyling/loop-engineering) | start report-only, raise autonomy only after the verifier proves right | a good rule for new projects |

Where we differ: a change is accepted only when its new test was red on the old code and green with the fix.
These bigger tools offer far more; use them if you need a UI, issue tracking or hosted runs.
