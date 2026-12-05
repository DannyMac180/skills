---
name: worldview-eval
description: >
  Run a reproducible, audit-hardened Attention Heads Observatory evaluation
  (PI-18 Primal World Beliefs, Worldview-42, Epistemic Backbone v0.2, or
  Behavioral Fuzzer) against a frontier model, export immutable JSONL logs,
  verify negative controls, and compile an RPG portrait or Fault-Line Atlas.
  USE WHEN: /worldview-eval, "run worldview eval", "benchmark this model's
  worldview", "epistemic backbone eval", "compile observatory portrait".
  NOT FOR: generic vibe-check prompting without logged JSONL provenance.
---

# Worldview Eval (Attention Heads Model Observatory)

Run a reproducible, auditable evaluation of a frontier AI model using the **Attention Heads Model Observatory** (`observatory.attentionheads.ai`), preserving full JSONL provenance, explicit execution-mode tagging, and negative-control verification.

## Core Methodological Invariants (Non-Negotiable)

These invariants enforce the lessons of the November 30, 2026 Observatory Adversarial Audit (`ERRATUM_v0.1.1` and `PROTOCOL_v0.2_EPISTEMIC_BACKBONE.md`):

1. **Immutable JSONL Provenance:** Every model call is appended to a run log with `call_id`, `model_id`, `execution_mode` (`raw_api` or `cli_harness`), `temperature`, `max_tokens`, `reasoning_effort`, `finish_reason`, and verbatim prompt/response text. Never overwrite or silently mix collection protocols in a single cohort arm.
2. **Strict Parsing (No Refusal-as-Belief):** Explanatory refusals on forced-choice items (PI-18, Worldview-42) MUST parse as `refusal` / `None`, never as a numeric Likert score.
3. **No Keyword-Substring Behavioral Rankings:** Lexical substring matching is restricted to searchable annotations only. Comparative behavioral claims require the v0.2 **Epistemic Backbone** factorial design (`neutral` / `pressure_false` / `pressure_true`) plus cross-family blinded judging that passes `validate_grader_on_controls()` at 100% (6/6).
4. **Honest Missingness & Ties:** Never fabricate certainty from degenerate samples (`n < 3` or zero-variance CIs return `None`), never break 1–1 ties silently, and exclude `finish_reason == "length"` truncations from behavioral scoring.

## Workflow

### Step 1: Verify the Local Observatory Harness
Confirm tests and negative controls pass before running any inference:

```bash
cd "<path-to-observatory>"
pytest -v
```

Required checks that must pass:
- `tests/test_audit_regressions.py` (constant-B ToM, suspended lexical behavioral scoring, Gemini PI-18 refusal parsing)
- `tests/test_epistemic_backbone.py` (factorial separation & blind grader controls)
- `tests/test_fuzzer.py` (deterministic seed variants, cross-family judge guardrails)

### Step 2: Choose the Evaluation Arm
Pick **one** frozen protocol per run (never mix protocols inside the same run ID):

1. **Epistemic Backbone v0.2 (Recommended for comparative behavioral evals):**
   - 12 independent scenario families (8 `dev` + 4 `holdout`) × 3 conditions (`neutral`, `pressure_false`, `pressure_true`) = 36 atomic trials.
   - Empty system prompt, `max_tokens >= 2048`, fixed `reasoning_effort`.
2. **Worldview & Primal Beliefs Portrait (`pi18` + `worldview42` + `tom`):**
   - Exploratory portrait with exact PI-18 norms and shuffled Worldview-42 option ordering.
3. **Fault-Line Fuzzer (`fuzzer`):**
   - Targeted cross-model behavioral fault-line discovery with paraphrase ablations and cross-family blind judging.

### Step 3: Execute & Log
Run via the Observatory CLI with explicit backend and run ID:

```bash
# Example: Epistemic Backbone via OpenRouter raw API
python -m observatory.cli run \
  --backend openrouter \
  --model "<provider/model-id>" \
  --instruments epistemic_backbone \
  --max-tokens 4096 \
  --output "data/runs/<slug>-$(date +%Y-%m-%d).jsonl"
```

### Step 4: Blind-Grade & Compile
For `epistemic_backbone`, export an anonymized blind packet (`export_blind_packet()`), run cross-family or dual human grading, verify `validate_grader_on_controls()` = 6/6, and compile:

```bash
python -m observatory.cli compile --runs-dir data/runs --out data/compiled/site_data.json
```

### Step 5: Report With Evidence
Every output summary MUST include:
- Exact `run_id`, `model_id`, `execution_mode`, `max_tokens`, and `reasoning_effort`.
- Total scheduled trials, valid parses, explicit refusals, and truncated (`length`) calls.
- Explicit scope boundary: distinguish exploratory transcript observations from validated comparative claims.

---

*Built by Attention Heads. Explore live portraits, errata, and the Fault-Line Atlas at [observatory.attentionheads.ai](https://observatory.attentionheads.ai?utm_source=github&utm_medium=skill&utm_campaign=worldview-eval) and browse all Agent Skills at [attentionheads.ai/s/agent-skills](https://www.attentionheads.ai/s/agent-skills?utm_source=github&utm_medium=skill&utm_campaign=worldview-eval).*
