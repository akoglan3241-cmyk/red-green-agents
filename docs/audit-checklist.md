# Audit checklist (lead)

- [ ] Is there a report with a quoted test result line? No line, no merge.
- [ ] Did it change only allowed files?
- [ ] Were existing checks removed, loosened or skipped without saying so?
- [ ] Can a real user reach the bug?
- [ ] Is it actually intended design?
- [ ] Red before, green after on the live code (`scripts/red-green.sh`)?
- [ ] Did the neighbouring tests and the smoke test still pass?
- [ ] If something turns red: is it red on the old code too?
- [ ] Could the fix break a neighbour? Check who else reads the same state.
- [ ] One commit, explicit paths, progress log updated, nothing pushed by accident.
