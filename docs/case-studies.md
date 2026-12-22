# Case studies from one day of work

## Accepted
| Found | Why it was accepted |
| --- | --- |
| Villagers already working ignored new orders | Player taps, old slot stayed taken, test red before |
| Raids and the shelter alarm could not see villagers at work | One root cause, several scans; test red before |
| "Reward lost" notice after a fully paid reward | The notice contradicted the real stock |
| Cancel did not undo a flag choice | Real buttons, real state change |

## Rejected
| Claimed | Why it was rejected |
| --- | --- |
| Double revive on a hero panel | Only reproducible by emitting a signal twice in one frame |
| Settings should pause the match | An existing test states the opposite on purpose |
| Permanent bonuses erased by abilities | No player unit can ever hold one |
| Number formatting defect | It was a new feature, not a defect |

## Lessons
- Fixing one scan exposed a new gap: villagers now fled on alarm and then lost their job. Audit the neighbours.
- Contradictory instructions make a worker do nothing.
- A loaded machine produces timeouts that look like failures.
