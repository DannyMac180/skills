# Be superintelligent

A skill from [Attention Heads](https://www.attentionheads.ai/?utm_source=github&utm_medium=readme&utm_campaign=be-superintelligent) ([skill homepage](https://www.attentionheads.ai/be-superintelligent?utm_source=github&utm_medium=readme&utm_campaign=be-superintelligent)). Point it at any project, task, roadmap, backlog, or time estimate to break **dual conservatism** (both yours and the model's), redesign the plan for superintelligent execution, build the anti-slop verification harness first, and track real model ceilings in `IMPOSSIBLE.md`.

Inspired by [Addy Osmani's essay *Your Ambition is your Agent's Bottleneck*](https://x.com/addyosmani/status/2128026328871952420):

> Pretend your agent is a superintelligence. It doesn't matter if you believe it's true, just run that superintelligent version of the task. ... Give the agent the bigger goal, guardrails, and a clear definition of done. Don't script the steps. Let a real thought-out check help decide.

## What it does

### 1. Upgrade Mode (default)

Before writing a line of code, it walks through five steps:

1. **Diagnose the rung & dual conservatism** — Places your plan on the **2x / 5x / 10x / 100x ladder** and calls out both your human-speed anchor and the model's reflex to hedge.
2. **÷30 Constraint Triage ("Why not tomorrow?")** — Divides your estimate by ~30 as a diagnostic forcing function and sorts every blocker into **Real constraints** (start in parallel today), **Inherited constraints** (cut/bypass), and **Verification constraints** (build first).
3. **Pick the Superintelligent Play** — Upgrades the plan using the play that fits your scope: *End-to-End Collapse*, *Risk × Verification Batching*, *Experiment Funnel* (20x prototypes over 1 meeting), *Build-to-Learn with Kill Switch*, or the *2-Person AI-Native Competitor* test.
4. **Build the 4-Layer Anti-Slop Harness First** — Specifies the written "good" spec, automated rejection checks, safe exposure (flags/previews/rollback), and real signal + default kill date before unleashing the agent.
5. **Emit the Unscripted Prompt & Stop** — Outputs a single copyable prompt with goal, guardrails, verification harness, and Definition of Done (without micromanaged steps) and waits for your go-ahead.

### 2. `IMPOSSIBLE.md` Log & Re-run Modes

When an ambitious run hits a wall, `/be-superintelligent log` actively creates or updates `IMPOSSIBLE.md` in your repo root—recording the task, prompt, context, failing check, and honest diagnosis (`underspecified`, `missing-check`, or `model-ceiling`). Run `/be-superintelligent rerun` after improving your checks or when a new model drops to test whether the ceiling moved.

## How it fits the Attention Heads prompt stack

- [`/be-ambitious`](../be-ambitious/) — Go **deeper** on craft for a single task (Felix Rieseberg)
- [`/be-delusional`](../be-delusional/) — Push **one axis 10x–100x** with a hard invariant (Lauren Tan)
- [`/move-37`](../move-37/) — **Reframe laterally** by banning obvious answers (AlphaGo)
- **`/be-superintelligent`** — **Redesign the plan, timeline, and verification loop** so 10x speed doesn't scale slop (Addy Osmani)

## Examples

```text
/be-superintelligent We scoped enterprise SSO for next quarter (about 10 weeks).
```

```text
/be-superintelligent Here's our prioritized backlog for Q2—help us rethink what we can ship this month without drowning in review.
```

```text
/be-superintelligent We've been debating three onboarding UX ideas for two weeks.
```

```text
/be-superintelligent log The agent couldn't migrate our legacy billing webhooks without breaking idempotency tests.
```

```text
/be-superintelligent rerun
```

## Install

Point your agent at the folder:

```text
Install the AI agent skill at https://github.com/DannyMac180/skills/tree/main/be-superintelligent
```

Or copy `be-superintelligent/` into your agent's skills directory (for Claude Code, `~/.claude/skills/`).
