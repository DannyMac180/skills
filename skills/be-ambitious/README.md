# Be ambitious

A small skill from [Attention Heads](https://www.attentionheads.ai/?utm_source=github&utm_medium=readme&utm_campaign=skills). Give it a task and it asks for a deeper version of that task, not a bigger one.

Adapted from a prompt shared by Felix Rieseberg (Anthropic).

## What it does

Before rewriting your prompt, it answers four questions for the task's field:

1. What would a top professional do here that you aren't asking for?
2. What is the rawest material they would start from, instead of something already digested?
3. Which specific methods and tools would they use?
4. What, other than you or the model, would show the result is right?

Then it rewrites your prompt to ask for exactly that, and stops so you can review it before running.

## Examples

```text
/be-ambitious Summarize the latest research on intermittent fasting.
```

```text
/be-ambitious Find out why our checkout page got slower last week.
```

## Install

**Claude Code** (plugin marketplace, one step on 2.1.275+):

```text
/plugin install be-ambitious --marketplace DannyMac180/skills
```

On older Claude Code: `/plugin marketplace add DannyMac180/skills`, then `/plugin install be-ambitious@modsmith`.

**Any agent** ([skills.sh](https://skills.sh)):

```bash
npx skills add DannyMac180/skills --skill be-ambitious
```

Or point your agent at the folder:

```text
Install the AI agent skill at https://github.com/DannyMac180/skills/tree/main/skills/be-ambitious
```

Or copy `be-ambitious/` into your agent's skills directory (for Claude Code, `~/.claude/skills/`).
