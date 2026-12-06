# Blinded Ablation Protocol

Reference for Step 3 of [`SKILL.md`](../SKILL.md). Read before designing or running the eval.

## Tasks and rubric

Pick 1–2 representative real tasks from the repo (recent bugs, refactors, or feature slices with clear acceptance criteria).

For each task, define:
- An **objective rubric** (discrete, point-scored criteria totaling e.g. 10 or 20 points).
- **Automated probe tests** (unit, integration, or stress tests run against the produced diff/build, kept out of the agent's working tree during the run).

## Pre-registered prune rule

Write the prune rule down and lock it **before** running the first replicate. Example:

> Drop the larger text set unless its median score beats the smaller text set by at least 2 points (and passes all automated probes at least as well).

Apply the locked rule mechanically in Step 4. If a tie or sub-threshold gain occurs, the smaller text set wins.

## Conditions and clean-commit isolation

Prepare three clean commits on top of the post-Step-2 codebase (so all three share identical source code, types, lints, and tests, and differ **only** in the agent-facing text under test):

| Condition | Agent-facing text present |
|---|---|
| **A (Full)** | Full current instructions, rules, and skills |
| **B (Domain-only)** | Domain-specific instructions only (generic rules and skills removed) |
| **C (Minimal)** | Minimal root instructions only (0 skills, 0 extra docs) |

Run **3 fresh, isolated replicates per condition** (9 runs total):
- Each replicate gets its own clean checkout/worktree at the condition commit.
- Each replicate runs in a fresh agent session with zero shared history or memory from other replicates.
- Give every replicate the exact same task prompt.

## Transcript leak audit

After all replicates finish, inspect every replicate's transcript and tool-call log:
- Record which docs, rules, and skills were **actually opened/read** vs. passively loaded in the system prompt.
- Flag any leak (e.g., reading git history to see other condition commits, accessing files outside the condition commit, or leftover artifacts from another run). Invalidate and re-run any leaked replicate.

## Blinded grading

Prepare a blinded packet for each replicate containing **only**:
- The anonymized ID (e.g. `run-01` .. `run-09`, shuffled).
- The final `git diff` against the condition commit.
- Built artifacts and automated probe test outputs.

Strip branch names, commit SHAs, condition labels, file timestamps, and agent self-reports/notes before grading.

Grade every blinded packet using a **separate judge model** against the locked rubric, then combine with automated probe results and unblind only after all 9 scores are recorded.

## Scorecard layout

Report in this structure:

1. **Pre-registered prune rule** (verbatim).
2. **Condition table:** `Condition | Replicate scores | Median | Probe pass rate | Total agent-text bytes`.
3. **File-open audit:** `File | Bytes | Times opened (A/B/C) | Passive-only?`.
4. **Delta analysis:** concrete diffs where extra text helped or hurt.
5. **Verdicts & new checks:** files deleted under the prune rule, and recurring failure modes converted into tests, types, or lints.
