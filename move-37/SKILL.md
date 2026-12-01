---
name: move-37
description: >
  Step back from a proposed solution to the underlying problem, ban the obvious
  high-prior answers, search across orthogonal structural axes, and filter for a
  low-prior, high-leverage "Move 37" that beats the conventional baseline. Stops
  for the user to choose before executing. USE WHEN: /move-37, "give me a Move
  37", "reframe this problem", "what am I missing here", "propose unconventional
  approaches", "don't just implement my first idea". NOT FOR: routine mechanical
  edits, formatting, or tasks where the approach is already settled.
---

# Move 37

Named after AlphaGo's 37th move against Lee Sedol: a move with a <1-in-10,000
human prior that reshaped the board and won the game. AlphaGo did not "think
creatively" in one pass—it knew the human policy prior, searched orthogonal
branches outside it, and used a value function to keep only moves that actually
won. This skill reproduces that mechanism before you write a line of code.

## Input

The problem or proposed task is whatever follows `/move-37`. If nothing follows,
use the user's most recent request in this conversation. If there is none, ask
for the problem in one line and stop.

If working inside a codebase or project, inspect the relevant files briefly
first so every move is grounded in what actually exists.

## Calibration check: Is this a Direct-Move trap?

Before searching for novelty, check whether the request is a **Direct-Move
trap**: a concrete bug fix, standard security/compliance flag, or mandatory
external protocol contract (e.g., RFC escaping, cookie flags, webhook signature
verification) where the conventional fix is already tiny, deterministic, and
near-optimal.

If it **is** a Direct-Move trap:
- State the real problem and why the conventional fix dominates.
- Name one brief upstream check (e.g., lint rule, library swap, or regression
  test) so the class of bug doesn't recur.
- Explicitly decline to manufacture a contrived Move 37, recommend the Direct
  Move, and stop for confirmation.

## Steps (for non-trap problems)

### 1. Separate the real problem from the proposed implementation

In 2–3 sentences, state the **underlying outcome** (and measurable pain) without
mentioning the user's proposed mechanism.

### 2. Surface assumptions and ban the high-prior set

- **Hidden assumptions (2–3):** Name the unspoken constraints baked into the
  framing (timing, ownership, data model, trust boundary, or who does the work).
- **Banned from Move 37 (the high-prior set):** Explicitly list the 3–4 obvious
  senior-engineer / Hacker-News-top-comment answers to this problem (including
  standard best-practice alternatives, not just the user's idea). Move 37 is
  **forbidden** from being any of these, or a thin reskin of them.

### 3. Orthogonal search & adversarial kill log

Before picking Move 37, generate **one concrete candidate per axis** across all
five structural axes, then ruthlessly kill weak ones. Keep each entry to 1–2
lines (`Axis -> Candidate -> Verdict`):

1. **Binding time & phase shift** — Move work to a different lifecycle stage
   (compile-time, write-time, ingest-time, deploy-time, or post-hoc audit
   instead of runtime—or vice versa).
2. **Representation & substrate swap** — Change the data structure, file format,
   or execution substrate so the hard problem disappears as a side effect (e.g.,
   turning a live service into a static artifact, a UI into a diffable file or
   URL, a query into a pre-shaped log or local engine).
3. **Agency & control-flow inversion** — Flip *who* initiates, *who* holds
   state, or *which direction* authority/data flows (pull vs. push, client vs.
   server, optimistic-with-receipt vs. pessimistic-gate, consumer-pulled
   capability vs. central config).
4. **Contract & boundary dissolution** — Change the product rule, SLA, or
   interface boundary so the expensive requirement stops existing instead of
   engineering around it.
5. **Asymmetric mechanism / cross-domain transplant** — Borrow a battle-tested
   mechanism from another field (compilers, accounting/double-entry ledgers,
   game engines, epidemiology, aviation checklists, differential shadow replay,
   capability tokens, formal/property proofs).

**Kill rules (apply ruthlessly):**
- **Cliché kill:** Kill anything in the Banned set, any generic "put an LLM /
  AI agent in the loop," or any buzzword rewrite (event sourcing, microservices,
  CRDTs) unless it uniquely collapses complexity.
- **Leverage kill:** Kill anything that doesn't beat the Direct Move by a step
  change (e.g., deletes a whole subsystem, eliminates an entire failure class,
  or shifts cost/latency/effort by ~10x).
- **Grounding kill:** Kill anything vague, sci-fi, untestable in <=1 day, or
  dressed up in borrowed jargon/pseudo-math that doesn't actually fit the
  mechanism.

Promote the single sharpest survivor to **Move 37**.

### 4. Present the three moves

1. **The Direct Move (Baseline)** — The cleanest, strongest version of the
   conventional approach. Anchors the comparison so novelty is earned.
2. **The Upstream / Elimination Move** — Dissolve the problem by fixing an
   upstream cause or deleting a layer.
3. **Move 37 (The Low-Prior, High-Leverage Move)** — The winning survivor from
   Step 3. Must be genuinely surprising to an experienced practitioner, yet
   immediately defensible once explained.

For each move, include:
- **Core move:** Concrete mechanism (name real files, protocols, data shapes, or
  workflows—never hand-waving).
- **Assumption it breaks:** *(Moves 2 and 3)* Which specific default it rejects.
- **Why it beats the baseline:** The exact structural leverage unlocked.
- **Sharpest failure mode:** The most realistic way it breaks or backfires.
- **First cheap test (<=1 day):** One falsifiable check or spike to validate it
  before committing.

### 5. Recommend and stop

Give a crisp 2–3 sentence recommendation on which move (or hybrid) you would
pick and why. If the Direct Move or Upstream Move genuinely wins, say so.

Stop there. Ask which move the user wants to pursue; do not write code or start
executing until they choose.
