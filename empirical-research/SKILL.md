---
name: empirical-research
description: Decide whether a proposal fits the project's principles and goals using observable evidence. Use for new feature asks, architecture choices, dependency or tool adoption, and "should we do X?" questions. Skip trivial edits and questions a single direct lookup can answer.
---

# Empirical research

Take the proposed change from the request or current discussion. Compare it with keeping the current behavior. A verdict grants no extra permission to implement, deploy, or change policy.

## 1. Find the decision criteria

- Read the project's `design-principles/SKILL.md` and `project-goals/SKILL.md` and follow their references. Check both project-wide goals and those of the affected subsystem.
- If either is missing or thin, check repo instructions, design docs, accepted decision records, and tests. Cite the file and section or line for each criterion. Separate explicit commitments from inferred conventions. Use existing behavior as a baseline. Never promote it to a requirement without support.
- Distinguish hard constraints from preferences. Use documented priorities. If the project gives no usable criteria, test the explicit outcome in the request. Mark other assumptions as provisional and leave missing targets or conflicts visible. Continue with checks that hold across plausible interpretations.

## 2. Decide what would settle it

Before testing, write down the choice, who or what it affects, and the observable difference that would justify changing course. Name a result that would rule the proposal out.

Set a small budget in checks, time, or cost. Reserve one check to challenge the provisional result. Stop after that challenge when the criteria settle the choice, or at the budget limit. A limit on research supplies no evidence for either side.

## 3. Try to rule it out cheaply

Run the least expensive authorized check that could disprove the key claim. Choose evidence that answers the actual question.

- For behavior, run a failing case or a disposable prototype against the baseline and proposal on identical inputs.
- For performance, compare representative workloads under the same conditions. Repeat noisy measurements and report the spread.
- For compatibility, identify the version from the lockfile or runtime. Check the matching primary docs, release notes, or source. Test the integration if the docs leave room for doubt.
- For precedent, inspect the relevant diff, tests, and reason for a change or revert. Check whether those conditions still hold.

Record the command and input, commit and path, or source URL and version alongside the observation. Keep inferences separate. A failed lookup is **unknown**. Report absence only within a scope you successfully checked.

## 4. Challenge the provisional verdict

Name the strongest case for reversing it. Actually try it, even if the first result looked decisive. For example, replay an edge case, remove a benchmark confounder, or test the smallest fix for a rejected proposal.

If recommending a fix, test the new failure mode it introduces. Keep an unverified fix as a follow-up to the original verdict.

Record what changed, including conflicting results. If blocked, report the untested claim and how it limits the decision. Never report a planned check as evidence.

## 5. Make the call

For each relevant principle and goal, give its citation, **supports / violates / untouched / unknown**, and a reason tied to evidence. Use **untouched** for a demonstrated lack of impact. Show how any proposed variant changes the assessment. A tally cannot override a hard constraint.

When the rules omit a decision criterion or conflict, cite the case that exposes it. Propose exact wording and a destination in `design-principles` or `project-goals` (or the equivalent doc). State which future decision it would settle. Leave the edit unapplied and decide under the current rules. Keep implementation details of a proposed fix out of project policy.

Return a short record of the decision, criteria, checks, strongest counterevidence, remaining unknowns, and any proposed edits. End with one verdict, confidence (high, medium, or low) with a reason, and the specific observation or policy change that would reverse it.

- **Adopt** when the proposal meets the stated bar and respects the constraints.
- **Adapt** when a specific tested revision meets the bar. Say exactly what changes.
- **Reject** when evidence rules out the proposal as stated or shows it misses a required benefit.
- **Escalate to the human** when a material tradeoff, missing authority, or unresolved fact could change the choice and no permitted check within budget can settle it. Ask one focused question and explain how the answer changes the call.

Decide without asking when the same verdict holds across the remaining uncertainty. If no empirical check succeeded, escalate and name the smallest check needed.

## Worked example (illustrative repo)

**Input** — `/empirical-research Should we ignore URL fragments when deduplicating bookmarks?`

**Output**

Merge repeat saves without losing a section. Check a repeat, a different section, then two aliases and stop.

- Python set of bookmark keys for `/guide#install` twice, then `/guide#usage` once. Full URLs gave two keys. Applying `url.split("#", 1)[0]` gave one.
- Both rules support merging repeat saves (`goals.md §Imports`). Ignoring fragments violates “preserve every saved section” (`principles.md §Navigation`). Full URLs preserve both.
- The strongest case for stripping is two anchors that lead to the same place. For `<h2 id="install"><span id="setup">Install</span></h2>`, full URLs kept two keys for one section. Stripping kept one. How often this happens in real imports is unknown.

**Reject** blanket stripping. High confidence because one lost section breaks the explicit rule. Reverse if the product changes its unit of saving from a section to a page.
