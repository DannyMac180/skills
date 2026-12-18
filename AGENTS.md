# Skills Repo Instructions

## Slash-menu names

For new skills, use the lowercase, hyphenated skill folder name as the `name` in `SKILL.md` and as `interface.display_name` in `agents/openai.yaml` when present. For example, use `discover-your-genius` without a leading slash. Article and README titles can still use title case.

## Auto-installing skills to connected harnesses

After creating or editing any skill (single `<skill>/SKILL.md` or bundled `<pack>/skills/<skill>/SKILL.md`), install it to all connected T3 Code harnesses before finishing:

```bash
./scripts/install-skills.sh <skill-or-pack-name>
```

This syncs to Claude (`~/.claude/skills`), Codex (`~/.codex/skills` and `~/.agents/skills`), and Antigravity (`~/.gemini/config/skills`). Git `post-commit` and `post-merge` hooks also run this automatically for changed skills (`./scripts/install-skills.sh --install-hooks` to set up on a fresh clone).
