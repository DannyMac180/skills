# Earn Your Tokens

A user-invoked skill (`disable-model-invocation: true`, zero always-on context load) from [Attention Heads](https://www.attentionheads.ai/?utm_source=github&utm_medium=readme&utm_campaign=skills). Audits all unstructured agent-facing text in a repo, replaces mechanically enforceable rules with executable code, types, lints, and tests, and runs a blinded ablation eval to prune whatever fails to earn its context window.

Inspired by [Lauren Tan (@poteto)](https://x.com/poteto/status/2128595523787431957).

## What it does

1. **Inventory** — Lists every agent-facing doc, rule, and skill file with its byte size and classifies every claim as *restates code* (delete), *enforceable* (convert to lint/type/CI/test, then delete), or *irreducible* (candidate to keep).
2. **Enforce and prune** — Implements automated checks for enforceable rules first, verifies they pass and catch violations, deletes dead prose, and shrinks root instructions.
3. **Blinded ablation eval** — Follows [`references/ablation-protocol.md`](./references/ablation-protocol.md): pre-registers a prune rule, runs 3 fresh isolated replicates across 3 clean-commit conditions (`A` full, `B` domain-only, `C` minimal root), audits transcripts for leaks and unopened files, and grades blinded diffs + built artifacts with a separate judge model and automated probes.
4. **Scorecard and final cut** — Reports condition medians, opened-vs-unopened files, and where extra text helped or hurt; deletes everything failing the pre-registered prune rule; encodes recurring failure modes as tests, types, or lints.

## Example

```text
/earn-your-tokens
```

## Install

Point your agent at the folder:

```text
Install the AI agent skill at https://github.com/DannyMac180/skills/tree/main/earn-your-tokens
```

Or copy `earn-your-tokens/` into your agent's skills directory (for Claude Code, `~/.claude/skills/`; for Codex, `~/.agents/skills/`).
