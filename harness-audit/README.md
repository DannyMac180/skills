# Harness Audit

Provider- and framework-agnostic agent harness audit skill. Finds stale model workarounds, broken loop/context/caching mechanics, over-constrained orchestration, and missing resource signals in any agent harness (Anthropic, OpenAI, Gemini, open-weights, LangGraph, Vercel AI SDK, Agent SDKs, or custom loops).

Adapted from Lance Martin's [*"Unhobbling agent harnesses"*](https://claude.dev/blog/unhobbling-agent-harnesses/) and Anthropic's `harness-audit` guidance, generalized for any model or harness. The rows on approval layers, command-text rules, sandbox fallbacks, completion gates, and review loops follow Lydia Hallie's [*"Rethinking Claude Code best practices"*](https://claude.dev/blog/rethinking-claude-code-best-practices/).

## What it does

1. **Establishes scope, provider(s), and target model** non-interactively and states assumptions upfront.
2. **Inventories the harness surface** — loop limits, tools and preconditions, permissions and execution environment, completion and review gates, context/compaction management, sub-agents and review stages, injected text, request settings, session-start/resume hooks, plus optional usage logs and run transcripts.
3. **Establishes provenance** via read-only git history and comments to tie each component to the model and failure it was added for.
4. **Classifies every component** into four classes (*guards the model now supplies itself*, *per-model settings*, *measured values*, *facts/capabilities the model cannot supply itself*).
5. **Scans four anti-pattern groups + missing signals** (`references/patterns.md`) filtered through a binding keep list (`references/keep-list.md`).
6. **Delivers two artifacts without editing files** (unless explicitly requested): a confidence-ordered **audit report** and a **proposed diff** (one component per hunk, labeled *mechanical* vs. *behavioral*), paired with a **Step 7 verification plan**.

Pairs with [`prompt-audit`](../prompt-audit/) for auditing system prompts, tool descriptions, and agent instruction files (`AGENTS.md`, `CLAUDE.md`, `SKILL.md`, etc.).

## Example

```text
/harness-audit
```

Or scoped to a directory and target model:

```text
Use /harness-audit on src/agent/ targeting gpt-5.4 (or gemini-2.5-pro, claude-opus-5-5, etc.)
```

## Install

Point your agent at the folder:

```text
Install the AI agent skill at https://github.com/DannyMac180/skills/tree/main/harness-audit
```

Or copy `harness-audit/` into your agent's skills directory (e.g., `~/.claude/skills/`, `~/.agents/skills/`, or `~/.gemini/config/skills/`).
