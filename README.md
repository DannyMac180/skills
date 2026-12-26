# Skills

Public AI agent skills by [DannyMac180](https://github.com/DannyMac180).

## Go deeper

> **Part of Attention Heads Agent Skills**  
> Every skill in this repo is free, open-source, and installable in one click. For field notes, before/after benchmarks, and new skill releases as they ship, read the companion dispatches at **[attentionheads.ai/s/agent-skills](https://www.attentionheads.ai/s/agent-skills?utm_source=github&utm_medium=readme&utm_campaign=skills-repo)** or [subscribe free](https://www.attentionheads.ai/subscribe?utm_source=github&utm_medium=readme&utm_campaign=skills-repo).

## Available Skills

- [`who-said-that`](./who-said-that/) - Find the rules your agent made up for itself, trace each one to what you actually said, and keep, narrow or remove it after you approve. Also flags out-of-date notes and checks the current session for work it skipped over a constraint you never set. History lookup is written for Claude Code.

- [`discover-your-genius`](./discover-your-genius/) - Find a recurring creative strength in work you choose to share or through a short interview. Correct the interpretation, name it together, and try a seven-day experiment. Includes an optional offline interactive portrait.

- [`harness-audit`](./harness-audit/) - Audit any agent harness (loop mechanics, tools, sub-agent orchestration, context management, resource signals, and request settings) for anti-patterns and stale model workarounds across any LLM provider or framework. Reports findings with `file:line`, provenance, and confidence plus a proposed diff and verification plan without editing files.

- [`prompt-audit`](./prompt-audit/) - Audit prompts, tool descriptions, and agent instruction files (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.cursorrules`, skills, rules, subagent definitions, and system prompts in code) for dated prompting patterns, stale repo facts, and contradictions across any LLM provider or coding harness. Reports findings and a proposed diff without editing files.

- [`earn-your-tokens`](./earn-your-tokens/) - Audit all unstructured agent-facing text in a repo (`AGENTS.md`, `CLAUDE.md`, skills, rules, specs), replace enforceable rules with executable code, types, lints, and tests, and run a 3×3 blinded ablation eval with a pre-registered prune rule to delete whatever fails to earn its context window.

- [`slop-editor`](./slop-editor/) - Eight user-invoked writing and editing skills based on Felix Rieseberg's *"The slop machine is a great editor"*: `/slop-editor` router, `/slop-think` (thought partner, zero prose), `/slop-outline` (3–4 McPhee structural skeletons + human-only dirty-draft reminder), `/slop-cold-read` (fresh-context first-reader critique), `/slop-cut` (Stephen King's `-10%` trim), `/slop-variations` (5 distinct rewrites of one passage), `/slop-play` (playful literary lenses), and `/slop-short` (fast chat-native editor for tweets and Substack Notes).

- [`worldview-eval`](./worldview-eval/) ([observatory](https://observatory.attentionheads.ai?utm_source=github&utm_medium=readme&utm_campaign=worldview-eval)) - Run reproducible, audit-hardened Attention Heads Model Observatory evaluations (PI-18 Primal World Beliefs, Worldview-42, Epistemic Backbone v0.2, and Behavioral Fuzzer) with immutable JSONL provenance and negative-control verification.

- [`modsmith`](./modsmith/) - ModSmith: ready-made Claude Mods (quiz after the turn, assumption ledger, next-steps supervisor, mode registry, effort modes, shared Kanban dashboard) plus the judgment Claude Code's built-in mod authoring leaves out: per-turn token and prompt-cache review, vetting someone else's mod before installing, and rules for mods that compose.
- [`codex-dynamic-workflows`](./codex-dynamic-workflows/) - Plan and run supervised AI-agent dynamic workflows with goal mode, subagents or simulated work packets, approval gates, integration, verification, and reusable workflow artifacts.
- [`codex-relay`](./codex-relay/) - Relay: open one new native Codex task from your current task with a compact handoff, end your turn, and receive a single completion or blocker message back. Honors your chosen model and effort, or your default.
- [`be-superintelligent`](./be-superintelligent/) ([homepage](https://www.attentionheads.ai/be-superintelligent?utm_source=github&utm_medium=readme&utm_campaign=be-superintelligent)) - Break dual conservatism on any project, task, roadmap, or backlog by modeling your agent as a superintelligence: runs the ÷30 constraint triage (Real, Inherited, Verification), designs a 4-layer anti-slop verification harness with kill criteria, emits an unscripted goal + guardrails prompt, and maintains an `IMPOSSIBLE.md` log in your repo when ambitious runs hit a wall.
- [`be-ambitious`](./be-ambitious/) - Ask for a deeper version of a task, not a bigger one: what a top professional would add, the rawest source material, the specific methods and tools, and an external check that the result is right. Then it rewrites your prompt to ask for exactly that.
- [`be-delusional`](./be-delusional/) - Take any task or improvement idea and push the target by an order of magnitude (10x–100x leap, radical subtraction, total systematization, or formal proof) paired with a hard invariant and an objective proof bar. Then it rewrites your prompt and stops for approval.
- [`move-37`](./move-37/) ([homepage](https://www.attentionheads.ai/move-37?utm_source=github&utm_medium=readme&utm_campaign=move-37)) - Step back from a proposed solution to the underlying problem, surface hidden assumptions, and generate three structurally distinct approaches—including a grounded, non-obvious "Move 37" option—before writing any code.
- [`fable-5-2-prompt-audit`](./fable-5-2-prompt-audit/) - Audit a project's prompts and instructions for lines written for earlier Claude models that Anthropic says to reconsider on Claude Fable 5.2. Reports each finding with file and line, the guidance behind it, and a proposed change; edits nothing without approval.
- [`explain-this`](./explain-this/) - Explain any digital artifact (papers, articles, code) shaped by a persistent learner profile, with comprehension quizzes and spaced-repetition review. On first use it interviews you (~10 min) and creates `~/.explain-this/`.

## Install

**Claude Code plugin marketplace (ModSmith).** Run `/plugin marketplace add DannyMac180/skills`, then `/plugin install modsmith-all@modsmith` for the skill plus all six ready-made mods, or `/plugin install modsmith@modsmith` for the skill alone and `/plugin install quiz-after@modsmith` (or any other ModSmith mod) one by one.

**Any agent.** If your AI agent supports skills, you can point it at the GitHub URL for a skill and ask it to install that skill:

```text
Install the AI agent skill at https://github.com/DannyMac180/skills/tree/main/codex-dynamic-workflows
```

You can also clone this repo and copy a skill folder into your agent's skills directory. Adjust the destination path for your agent; this example uses Codex's user-scope skills folder (`~/.agents/skills`):

```bash
git clone https://github.com/DannyMac180/skills.git
cd skills
mkdir -p "$HOME/.agents/skills"
cp -R codex-dynamic-workflows "$HOME/.agents/skills/"
```

Then start a new agent session and invoke it with:

```text
Use $codex-dynamic-workflows to plan and run a supervised multi-agent workflow for this task: ...
```

## License

MIT
