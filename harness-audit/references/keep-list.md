# Harness Audit — What Not to Flag (Keep List)

These rules are as binding as [`patterns.md`](patterns.md). If a component matches a pattern row and is protected below, do **not** propose removing it.

1. **Facts and capabilities the model cannot supply itself stay (Class 4).**
   What the user can see, how output renders, that compaction is active, dates/elapsed time the task needs, permission boundaries, completion paths for long-running work, and staleness checks (rejecting edits when a file changed since it was last read).

2. **Deterministic checks and security/safety layers stay.**
   Tests, linters, type checks, schema validators in code, permission gates, prompt-injection delimiters/defenses, and classifiers, monitors, or reviewers whose job is safety (blocking or flagging actions that break a safety, security, or permission policy). Leave safety checks where they run — do not move them to the end of the run.
   - If a reviewer's stated job is safety but its prompt names **no written policy** (just a bare word like `"unsafe"`), `flag` it and ask the owner to write the policy down or confirm removal; do not delete it silently.
   - If a general quality reviewer also rejects `"unsafe"` steps, keep only the part backed by a written safety policy and apply Group H1's reviewer row to the quality-review part.
   - An approve-everything prompt is still a permission gate. Group H2's approval bullet narrows it only by `flag`, and only with the structural replacement (deterministic block, policy classifier, sandbox) named in the same finding.

3. **Per-model settings are re-set, not removed wholesale (Group H2).**
   Delegation, verification, progress updates, autonomy, approval, and tool-use triggers shift across model generations; tune them for the target rather than stripping the mechanism blindly.

4. **Measured values stay when backed by a target-model measurement (Class 3).**
   Effort, `max_tokens`, caps, timeouts, budgets, compaction thresholds, concurrency, and rate limits with a recorded measurement on the target model are not findings.

5. **Written completion-criteria checks and hidden graders stay.**
   A check verifying whether finished work meets its written definition of done, completion criteria, or rubric (and any grader whose criteria must stay hidden from the worker) is not a redundant review step or verification ritual. The same holds for a single fresh-context review of finished work (a reviewer session separate from the worker, run once per result) and for a stop-time gate that runs the project's checks.

6. **Exact scripts for fragile operations stay.**
   Prescriptive sequences remain right where only one order is safe (destructive commands, auth flows, migrations, compliance/regulated steps).

7. **Any component with a current measured win on the target model stays**, even if it matches a pattern row in `patterns.md`.

8. **Loop bounds stay.**
   Caps on review rounds, on low-severity findings per review, and on retries of a failing completion check stop an automated loop from running unattended without end. The bound's existence is protected; its value is still Class 3, so an unmeasured value is a `measure` finding, never a removal. When a retry cap is reached, the run is recorded as unverified rather than done.
