---
name: earn-your-tokens
description: Audit agent-facing prose in a repo, replace enforceable rules with code, lints, and tests, and run a blinded ablation eval to prune whatever fails to earn its context window.
disable-model-invocation: true
---

# Earn Your Tokens

Replace unstructured agent-facing text with executable code, types, lints, and tests, then prove empirically which remaining prose earns its context window.

Work on a dedicated branch or worktree so every cut and eval condition stays reproducible.

## 1. Inventory

Find every agent-facing text file in the repo (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.cursorrules`, `.cursor/rules/**`, `.claude/**`, `SKILL.md` and sibling skill docs, and architecture/spec markdown docs written for agents). Skip dependency and build directories (`node_modules`, `.venv`, `dist`, `.git`).

For each file, record its path, byte size, and classify **every claim** into one of three buckets:

- **Restates code** — duplicates types, signatures, directory layout, scripts, or config the environment already answers. Action: *delete*.
- **Enforceable** — mechanically checkable by a linter, compiler flag, typed API, CI check, or test. Action: *enforce, then delete*.
- **Irreducible** — a genuine judgment call or unwritten convention no automated check can catch. Action: *candidate to keep, tightened to bare essentials*.

**Done when:** every discovered file is listed with its byte size and every claim inside it is assigned to one bucket.

## 2. Enforce and prune

Convert every **enforceable** claim into an automated check (lint rule, type constraint, CI gate, or test) and verify the check passes on the clean repo and catches a violation. Only after the check is live, delete its prose.

Delete all **restates code** prose. Shrink root instructions to the **irreducible** candidates only.

**Done when:** zero *restates code* claims remain, every *enforceable* claim has a live passing check before its prose is deleted, and the before/after byte delta is recorded.

## 3. Blinded ablation eval

Before keeping any remaining instructions or skills, read [`references/ablation-protocol.md`](references/ablation-protocol.md) and execute the full protocol.

**Done when:** the prune rule is pre-registered before replicate 1, all 9 isolated replicates (`A`/`B`/`C` × 3) are completed, the transcript leak audit is clean, and every replicate has a blinded judge score and automated probe result.

## 4. Scorecard and final cut

Deliver the scorecard:
- Condition medians and per-replicate scores (`A` vs `B` vs `C`) plus probe pass rates.
- Which docs and skills were opened vs. never opened across replicates.
- Specific cases where extra text helped or hurt.
- Keep/delete verdict for every tested surface under the pre-registered prune rule.

Delete everything that fails the pre-registered prune rule. Encode every recurring failure mode observed during the eval as a test, type, or lint rule.

**Done when:** every failing surface is deleted, every recurring failure mode is encoded as an executable check, and the final byte count and scorecard are reported.
