# Discover Your Genius

An [Attention Heads](https://www.attentionheads.ai/s/agent-skills) skill for finding a creative habit you might overlook because it feels ordinary to you.

A teacher draws the bus route for a new student. At home she rearranges the kitchen so her father can cook again. Is she especially good at explaining things, or does she notice the first obstacle someone faces when trying to do something alone? Those possibilities suggest different projects. The skill helps you tell them apart.

## Try it

```text
Install the AI agent skill at https://github.com/DannyMac180/skills/tree/main/discover-your-genius
```

Or clone the repo and copy the whole folder, including its optional portrait files. For example, for Codex:

```sh
git clone https://github.com/DannyMac180/skills.git
mkdir -p "$HOME/.agents/skills"
cp -R skills/discover-your-genius "$HOME/.agents/skills/"
```

For Claude Code use `~/.claude/skills/`, for Antigravity use `~/.gemini/config/skills/`, or use your agent's configured skills directory. Start a new session. Invoke the skill by name in the format your agent supports, such as `$discover-your-genius` in Codex.

```text
/discover-your-genius Interview me here. Use no files. Start with my hobby projects.
```

```text
/discover-your-genius Use only the three drafts I attached. What do I keep doing even when the subject changes?
```

```text
/discover-your-genius Here’s last week’s touchstone and what happened when I tried it. Where was our theory wrong?
```

In a plain chat, paste the body of [SKILL.md](SKILL.md) and ask for the interview. A Markdown touchstone works without files or code.

## What to expect

The agent shows you the moments behind its interpretation, what you seem to be learning and an alternative explanation. You correct it before choosing a name together. You can skip the label. If the evidence is thin, expect a follow-up question.

You get a short note, a five-step practice and a seven-day experiment. If you want an interactive portrait, ask for one after the conversation. A file-capable agent uses the [portrait guide](references/PORTRAIT.md) and [field notes helper](assets/field-notes.js) to create an offline HTML file around your own metaphor.

Share only material you are comfortable letting your agent process. The skill asks the agent to stay within your chosen sources. Your agent's normal data policies still apply. The portrait stores notes in the browser where possible. Export Markdown before moving the file or clearing browser data. Keep personal files and exports private.

Inspired by [Kaufman and Levin’s preprint](https://doi.org/10.20944/preprints202612.1538.v1). This exercise gives you an idea to test. It can't certify talent or infer your motivation from engagement numbers.
