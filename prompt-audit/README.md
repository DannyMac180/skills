# Prompt Audit

Provider- and harness-agnostic audit skill for prompts, tool descriptions, and coding-agent instruction files (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.cursorrules`, skills, rules, subagent definitions, and system prompts in code). Finds outdated model workarounds, boosters, replaced scaffolds, stale repo facts, and cross-file contradictions — without blindly shrinking load-bearing context.

Adapted from Lance Martin's [*"Unhobbling agent harnesses"*](https://claude.dev/blog/unhobbling-agent-harnesses/) and Anthropic's `prompt-audit` guidance, generalized for any model or harness. The instruction-file rows on codebase tours, tool-checkable rules, and hard rules that need enforcement outside the model follow Lydia Hallie's [*"Rethinking Claude Code best practices"*](https://claude.dev/blog/rethinking-claude-code-best-practices/).

## What it does

1. **Establishes scope and target model(s)** non-interactively, separating application prompts from coding-agent configuration files.
2. **Inventories every prompt surface** — system prompts, prompt-assembly code, tool/MCP descriptions, instruction files, skills, subagent definitions, memory/notes, request-building code, and few-shot blocks.
3. **Establishes provenance** via read-only git history and idiom analysis to trace workarounds to the model and failure they patched.
4. **Applies the deletion rule** (*"Could the target model already know this?"*) to preserve author-only context while challenging stale behavioral constraints.
5. **Scans four anti-pattern groups** (`references/patterns.md`) — dated prompt text, brittle skill/instruction files, tool descriptions, and request config/architecture — filtered through a 13-item binding keep list (`references/keep-list.md`).
6. **Delivers two artifacts without editing files** (unless explicitly requested): a confidence-ordered **audit report** and a **proposed diff** (one finding per hunk), paired with a **Step 7 verification plan**.

Pairs with [`harness-audit`](../harness-audit/) for auditing agent loop code, tool preconditions, context management, sub-agent orchestration, and resource signals.

## Example

```text
/prompt-audit
```

Or scoped to specific files and a target model:

```text
Use /prompt-audit on AGENTS.md and prompts/ targeting gemini-2.5-pro (or gpt-5.4, claude-opus-5-5, etc.)
```

## Install

Point your agent at the folder:

```text
Install the AI agent skill at https://github.com/DannyMac180/skills/tree/main/prompt-audit
```

Or copy `prompt-audit/` into your agent's skills directory (e.g., `~/.claude/skills/`, `~/.agents/skills/`, or `~/.gemini/config/skills/`).
