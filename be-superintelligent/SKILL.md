---
name: be-superintelligent
description: >
  Break dual conservatism (both yours and the model's) on any project, task,
  roadmap, or backlog by mentally modeling your agent as a superintelligence
  paired with a 4-layer anti-slop verification harness. Runs Addy Osmani's ÷30
  constraint triage (Real, Inherited, Verification), upgrades the plan to a
  10x–100x play with upfront kill criteria, outputs an unscripted goal +
  guardrails + Definition of Done prompt, and maintains an IMPOSSIBLE.md log in
  the repo when ambitious runs hit a wall. USE WHEN: /be-superintelligent,
  "be superintelligent", "divide by 30", "move the machines", "push this
  roadmap", "why not tomorrow", "log to IMPOSSIBLE.md", "rerun IMPOSSIBLE.md".
  NOT FOR: trivial one-line edits, formatting fixes, or tasks where you only
  want deeper domain craft (/be-ambitious), a single-axis metric leap
  (/be-delusional), or an architectural reframe (/move-37).
---

# Be superintelligent

Inspired by Addy Osmani's essay [*Your Ambition is your Agent's Bottleneck*](https://x.com/addyosmani/status/2128026328871952420):

> Pretend your agent is a superintelligence. It doesn't matter if you believe
> it's true, just run that superintelligent version of the task. ... Give the
> agent the bigger goal, guardrails, and a clear definition of done. Don't
> script the steps. Let a real thought-out check help decide.
>
> 10x production is easy these days, but 10x validated production is the goal
> now.

Most teams drop an electric motor into a steam-engine factory: they take a
90-day human-paced plan and celebrate getting it done in 30 days. That happens
because of **dual conservatism**—humans anchor on how long typing used to take,
and models trained on human text recite cautious timelines and modest scopes
right back.

The flip side is symmetric: anything that makes good work 10x cheaper also
makes **slop** 10x cheaper. So this skill pairs superintelligent ambition with
verification-first engineering, upfront kill criteria, and an empirical
`IMPOSSIBLE.md` log.

## Modes & input

Inspect the user's input to choose the right mode:

1. **Upgrade Mode (default)** — Triggered by `/be-superintelligent <task, plan, roadmap, backlog, or estimate>` (or, if nothing follows, the user's most recent plan/task in this conversation). If there is none, ask for the task or plan in one line and stop.
2. **`IMPOSSIBLE.md` Log Mode** — Triggered by `/be-superintelligent log ...`, "hit a wall", "add to IMPOSSIBLE.md", or when an ambitious run fails a verification check. Actively creates or updates `IMPOSSIBLE.md` in the repo root.
3. **`IMPOSSIBLE.md` Re-run Mode** — Triggered by `/be-superintelligent rerun [item]` or "re-test the impossible list". Reads `IMPOSSIBLE.md`, sharpens the input and check for an open entry, and prepares a fresh run to see if the ceiling moved.

If working inside a codebase or project, briefly inspect the relevant files,
test suite, CI config, or roadmap/backlog docs first so every constraint, check,
and file path is grounded in what actually exists.

---

## Core rules

- **Break dual conservatism.** Call out both the user's human-speed assumption
  and your own reflex as a model to hedge, pad timelines, or soften scope. Never
  water the answer down to fit the team's current pace.
- **Move the machines, don't swap the motor.** A 3x speedup on an unchanged plan
  is still a 2x mindset. Ask: *if building cost a tenth as much, would we still
  make this same plan?*
- **Only add zeros as fast as your checks can keep up.** Never unleash a 10x
  build without the verification harness that catches slop before it ships.
- **Code is cheap; promises aren't.** Every speculative build gets an upfront
  success threshold and a default kill date so cheap experiments don't become
  permanent maintenance debt.
- **Give intent, guardrails, and Definition of Done—never script the steps.**
  Micromanaging how the agent works re-imposes a human ceiling.

---

## Mode 1: Upgrade Mode (Task, Project, Roadmap, or Backlog)

Work through these five steps concisely and concretely before writing the final
prompt.

### 1. Diagnose the rung & dual conservatism

Place the current request on the **2x → 5x → 10x → 100x ladder**:
- **2x** — Same thing, faster (bottleneck: reviewing).
- **5x** — Parallel streams, no waiting on handoffs (bottleneck: coordinating).
- **10x** — Different things: 10 features instead of 3; a quarter's roadmap in weeks (bottleneck: automated checking).
- **100x** — Different questions: 20 experiments instead of 1 meeting; build the next product (bottleneck: judgment, taste, and killing).

Then state in 2–3 crisp bullets:
- **User's conservative anchor:** What human-typing-era assumption is capping the scope or timeline.
- **Model's conservative reflex:** How an AI assistant would normally hedge or under-scope this exact ask.

### 2. Run the ÷30 Constraint Triage ("Why not tomorrow?")

Take the stated (or implied) timeline/effort and divide by ~30 (e.g., 90 days →
3 days; 3 weeks → tomorrow; 1 week → 2 hours). Treat this as a **diagnostic
forcing function**, not a reckless promise.

Ask *"What would have to be true to hit that date?"* and sort every blocker into
three piles:

| Pile | What belongs here | Action |
| :--- | :--- | :--- |
| **Real constraints** | External reviews (legal/security), physical migration runtime, customer notice windows, third-party dependencies | **This is your real plan.** Start these in parallel today, before code is written. |
| **Inherited constraints** | Multi-round design docs, "QA needs a week", sprint ceremonies, sequential handoffs, "the agent said it takes a week" | **Cut or bypass.** Sized for human-speed work; try the project without them. |
| **Verification constraints** | "We wouldn't know if it worked", "nobody could review that much in a day", missing sandboxes, missing evals | **Build these first.** This is the true ceiling on how fast you can go. |

### 3. Pick the Superintelligent Play

Select the sharpest play (or combine two) that fits the user's scope—whether
it's a single feature/project or a full quarterly roadmap:

- **End-to-End Collapse** *(single project / feature)* — Hand the agent the full
  end-to-end outcome instead of one safe slice. Replace a spec doc or wireframe
  with a real working prototype in a sandbox.
- **Risk × Verification Batching** *(backlog / maintenance)* — Split the list into
  *Low-risk / Easy-to-verify* (batch with agents, gate with automated checks,
  ship behind flags, zero meetings) vs. *High-risk / Hard-to-verify* (pricing,
  core UX, trust boundaries—reserve human judgment here).
- **Experiment Funnel** *(debated decision / UX — when build time < meeting time)*
  — Skip the meeting. Build 5–10 real working prototypes → dogfood all of them
  (kill half immediately) → 5-user test the survivors → small cohort / fake-door
  → A/B test the finalist.
- **Build-to-Learn with Kill Switch** *(uncertain feature bet)* — Ship a decent
  guess flagged to a small cohort with a **written success threshold** and a
  **default kill date** agreed before launch.
- **2-Person AI-Native Competitor** *(roadmap / product strategy — the Andy Grove
  test)* — Ask what a two-person startup starting today with frontier agents
  would build in 2 weeks to steal your users, what they would deliberately *not*
  build, and what user pain they'd erase.

### 4. Design the 4-Layer Anti-Slop Harness (Build First)

Before writing feature code, specify all four layers concretely for this repo or
project (name real commands, files, flags, or metrics—no hand-waving):

1. **Written "good" spec:** What separates a shippable result from plausible slop,
   stated *before* building.
2. **Automated rejection:** Exact tests, evals, type checks, contract tests,
   visual diffs, or performance budgets that reject bad output without human
   line-by-line review.
3. **Safe exposure:** Preview environment, feature flag, staged rollout, or
   instant rollback / kill switch.
4. **Real signal & kill rule:** How real users/telemetry validate it, what
   metric triggers a keep vs. kill, the **kill date** (if experimental), and the
   downstream health signals to watch (**revert rate** as the slop meter,
   evidence-to-decision time, on-time kill rate).

Explicitly name any **missing verification checks** that must be built *before*
the main build runs.

### 5. Emit the Unscripted Superintelligence Prompt & Stop

Write the upgraded execution prompt in a single fenced block the user can copy
or run directly. Keep it punchy, direct, and in the user's voice. It must
include:

- **The superintelligent goal** (unwatered-down scope and target)
- **Step 0: Verification harness first** (the specific checks/sandboxes to build
  or confirm green before shipping changes)
- **Guardrails & blast-radius limits** (what cannot break, feature flag /
  rollback requirements, kill criteria if experimental)
- **Clear Definition of Done** (objective evidence required—tests, screenshots,
  benchmarks, telemetry—not "looks good")
- **No micromanaged implementation steps** (state the outcome and constraints;
  let the agent find the path)
- **Honest wall protocol:** If the task cannot pass the checks without faking
  them, stop and log the attempt to `IMPOSSIBLE.md` with the root cause
  (*underspecified*, *missing check*, or *model ceiling*).

Stop after the fenced prompt. Offer in one line to:
1. Run it now (starting with any missing verification checks), or
2. Adjust the target rung / constraints first.

Do not start executing until the user confirms.

---

## Mode 2: `IMPOSSIBLE.md` Log Mode

When an ambitious run fails or hits a wall (or the user invokes
`/be-superintelligent log ...`), actively create `IMPOSSIBLE.md` at the repo
root (or update it if it already exists).

Before writing, diagnose the failure honestly into one of three categories:
- **`underspecified`** — The goal or "good" spec was vague, so the agent guessed.
- **`missing-check`** — The agent lacked a runnable check, sandbox, or feedback
  loop to verify its own work.
- **`model-ceiling`** — The goal and check were clear, and the current model
  genuinely could not clear the bar yet.

Append a structured entry using this exact template (create the file with a
short header if missing):

```markdown
# IMPOSSIBLE.md

Empirical log of ambitious tasks the agent tried and failed to pass under real
verification. Re-run entries as checks, prompts, and models improve.

---

## [YYYY-MM-DD] <Short task title>

- **Status:** `OPEN` | `SOLVED`
- **Diagnosis:** `underspecified` | `missing-check` | `model-ceiling`
- **Model / Harness:** <model name and agent harness, if known>
- **Goal:** <What we tried to achieve>
- **Prompt used:**
  > <Exact or condensed prompt>
- **Context:** <Repo commit / key files / environment>
- **Failing check:** <Exact command, test, eval, or criterion that failed, plus observed result>
- **Next time, try:** <Better input, tighter spec, or missing check to add before re-running>
```

Confirm the file path written and briefly state whether the fastest path to
turning it green is fixing the spec/check now or waiting for the next model.

---

## Mode 3: `IMPOSSIBLE.md` Re-run Mode

When the user invokes `/be-superintelligent rerun [item]`:

1. Read `IMPOSSIBLE.md` from the repo root. If it doesn't exist, say so in one
   line and offer to start one after the next ambitious run.
2. List all `OPEN` entries (or select the specific one requested).
3. For the chosen entry, review its `Diagnosis` and `Next time, try` field:
   - Sharpen the prompt and/or tighten the verification check so you aren't just
     re-running an underspecified prompt.
   - Present the upgraded re-run prompt and ask for confirmation before running.
4. Once executed:
   - If it **passes** all checks, update the entry's `Status` to `SOLVED` and add
     a `Solved on` line with date, model, and what unlocked it.
   - If it **still fails**, append a brief dated attempt note with the new model
     and observed delta so progress over time is visible.
