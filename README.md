# Skills

Public AI agent skills by [DannyMac180](https://github.com/DannyMac180).

## Go deeper

I write [**Attention Heads**](https://www.attentionheads.ai/?utm_source=github&utm_medium=readme&utm_campaign=skills) — deep, evidence-backed writing on AI, cognition, and agentic engineering. The **Agentic Engineering Field Notes** series is where I publish practical advice on the craft of using AI. [Subscribe](https://www.attentionheads.ai/subscribe?utm_source=github&utm_medium=readme&utm_campaign=skills) to get new posts to your inbox.

## Available Skills

- [`modsmith`](./skills/modsmith/) - ModSmith: ready-made Claude Mods (quiz after the turn, assumption ledger, next-steps supervisor, mode registry, effort modes, shared Kanban dashboard) plus the judgment Claude Code's built-in mod authoring leaves out: per-turn token and prompt-cache review, vetting someone else's mod before installing, and rules for mods that compose.
- [`codex-dynamic-workflows`](./skills/codex-dynamic-workflows/) - Plan and run supervised AI-agent dynamic workflows with goal mode, subagents or simulated work packets, approval gates, integration, verification, and reusable workflow artifacts.
- [`codex-relay`](./skills/codex-relay/) - Relay: open one new native Codex task from your current task with a compact handoff, end your turn, and receive a single completion or blocker message back. Honors your chosen model and effort, or your default.
- [`be-ambitious`](./skills/be-ambitious/) - Ask for a deeper version of a task, not a bigger one: what a top professional would add, the rawest source material, the specific methods and tools, and an external check that the result is right. Then it rewrites your prompt to ask for exactly that.
- [`be-delusional`](./skills/be-delusional/) - Take any task or improvement idea and push the target by an order of magnitude (10x–100x leap, radical subtraction, total systematization, or formal proof) paired with a hard invariant and an objective proof bar. Then it rewrites your prompt and stops for approval.
- [`move-37`](./skills/move-37/) ([homepage](https://www.attentionheads.ai/move-37?utm_source=github&utm_medium=readme&utm_campaign=move-37)) - Step back from a proposed solution to the underlying problem, surface hidden assumptions, and generate three structurally distinct approaches—including a grounded, non-obvious "Move 37" option—before writing any code.
- [`fable-5-2-prompt-audit`](./skills/fable-5-2-prompt-audit/) - Audit a project's prompts and instructions for lines written for earlier Claude models that Anthropic says to reconsider on Claude Fable 5.2. Reports each finding with file and line, the guidance behind it, and a proposed change; edits nothing without approval.
- [`explain-this`](./skills/explain-this/) - Explain any digital artifact (papers, articles, code) shaped by a persistent learner profile, with comprehension quizzes and spaced-repetition review. On first use it interviews you (~10 min) and creates `~/.explain-this/`.

## Install

### Claude Code plugin marketplace

One step on Claude Code 2.1.275 or later:

```text
/plugin install be-ambitious --marketplace DannyMac180/skills
```

On older versions, add the marketplace once, then install by `<plugin>@modsmith`:

```text
/plugin marketplace add DannyMac180/skills
/plugin install be-ambitious@modsmith
```

| Plugin | What you get |
| --- | --- |
| `be-ambitious`, `be-delusional`, `move-37`, `fable-5-2-prompt-audit`, `explain-this`, `codex-dynamic-workflows` | That skill |
| `modsmith` | The ModSmith skill alone |
| `modsmith-all` | The ModSmith skill plus all six ready-made mods |
| `quiz-after`, `next-steps-supervisor`, `assumption-ledger`, `mode-registry`, `effort-modes`, `artifact-dashboard` | One ModSmith mod (`effort-modes` needs `mode-registry`) |

`codex-relay` is Codex-only (it needs Codex's `create_thread` task tools), so it isn't in the Claude Code marketplace. Install it with skills.sh or by copying the folder.

### skills.sh (any agent)

```bash
npx skills add DannyMac180/skills                          # pick from the list
npx skills add DannyMac180/skills --skill move-37          # one skill
npx skills add DannyMac180/skills --skill codex-relay -a codex -g   # a Codex skill, user scope
```

skills.sh installs `SKILL.md` skill folders only. The ModSmith mods are plugins with hooks, so install those from the marketplace.

### Manual

If your AI agent supports skills, you can point it at the GitHub URL for a skill and ask it to install that skill:

```text
Install the AI agent skill at https://github.com/DannyMac180/skills/tree/main/skills/codex-dynamic-workflows
```

You can also clone this repo and copy a skill folder into your agent's skills directory. Adjust the destination path for your agent; this example uses Codex's user-scope skills folder (`~/.agents/skills`):

```bash
git clone https://github.com/DannyMac180/skills.git
cd skills
mkdir -p "$HOME/.agents/skills"
cp -R skills/codex-dynamic-workflows "$HOME/.agents/skills/"
```

Then start a new agent session and invoke it with:

```text
Use $codex-dynamic-workflows to plan and run a supervised multi-agent workflow for this task: ...
```

## Repository layout

```text
.claude-plugin/marketplace.json   Claude Code marketplace: one plugin per skill, plus the ModSmith mods
skills/<name>/SKILL.md            each skill, with its README, references/ and scripts/ beside it
skills/modsmith/templates/<mod>/  the ModSmith mods (each is its own plugin)
skills/modsmith/bundle/           modsmith-all, an empty plugin that installs ModSmith and all six mods
```

To add a skill, create `skills/<name>/SKILL.md` (skills.sh picks it up automatically), then add an entry to `marketplace.json` with `"source": "./skills/<name>"`, `"strict": false` and `"skills": ["./"]`.

## License

MIT
