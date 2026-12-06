# Slop Editor

An 8-skill writing & editing pack based on Felix Rieseberg’s essay [*"The slop machine is a great editor"*](https://felixrieseberg.com/the-slop-machine-is-a-great-editor/), extended with a fast short-form pass for tweets and Substack Notes.

LLMs still write textual elevator music, but they are superhuman thought partners and editors. `slop-editor` splits the writing workflow into separate, user-invoked skills (`disable-model-invocation: true`, zero always-on context load) so the model stays in its lane—clarifying thinking, proposing structures, critiquing cold, trimming 10%, riffing on individual lines, and playing with language—while **you** write the draft.

## The 8 Skills

| Command | Stage | What it does | Guardrail |
|---|---|---|---|
| `/slop-editor` | Router | Routes short-form pieces to `/slop-short`, or checks `brief.md`, `outline.md`, and `draft.md` in your folder and tells you which long-form stage comes next. | Never skips ahead or drafts for you. |
| `/slop-think` | 1. Actually have something to say | Plays your word salad back in plain words, red-teams weak spots, and pins down audience, stakes, and desired outcome. | Writes zero prose. Saves `brief.md`. |
| `/slop-outline` | 2. Create an outline *(McPhee)* | Proposes 3–4 structurally distinct skeletons with one-line section summaries and end-state for the reader. | Writes zero prose. Saves `outline.md` and reminds you to write Stage 3 yourself. |
| *(Human only)* | 3. Write a throwaway draft | Close the chat and write a *"Screw you, [editor]"* dirty draft into `draft.md`. | Intentionally has no AI skill. |
| `/slop-cold-read` | 4a. First-reader critique | Reads `draft.md` in a fresh context (spawns a clean read-only subagent if the session has prior context): what you're claiming, where it got lost, what it'd skip, flow friction. | Critique only—never rewrites. |
| `/slop-cut` | 4b. Stephen King’s `-10%` rule | Counts words, sets a `≥ 10%` cut target, and audits hedges, *"very"*, announcer sentences, and dead weight. | Proposes cuts—never silently edits. |
| `/slop-variations` | 4c. "Read, fix, read again" | Generates 5 structurally distinct variations of one specific clunky sentence or paragraph. | Touches only the flagged passage. |
| `/slop-play` | 5. Play with language | Runs playful literary lenses (Schopenhauer, Shklovsky’s *ostranenie*, Germanic coinage, cadence) on key moments. | Side-by-side riffs to steal from—never an auto-rewrite. |
| `/slop-short` | Short-form *(Tweets & Notes)* | Fast, chat-native pass: one-idea & cold-context check, scroll-stop & slop-template audit, `-30%` to `-50%` / 280-char compression, and 3–4 structural riffs. | Requires your rough draft—no file ceremony, no engagement-bait slop. |

## File Trail

Inside whatever folder you're writing in (every editing skill also accepts a custom file path or pasted text):

```text
brief.md          # written by /slop-think
outline.md        # written by /slop-outline
draft.md          # written by YOU (Stage 3 throwaway draft -> iterated in Stage 4)
edits/            # optional saved critiques (cold-read.md, cut-list.md)
```

## Install

**Claude Code plugin marketplace:**

```text
/plugin marketplace add DannyMac180/skills
/plugin install slop-editor@modsmith
```

**Any agent (Codex, Antigravity, etc.):**

```bash
git clone https://github.com/DannyMac180/skills.git
mkdir -p "$HOME/.agents/skills"
cp -R skills/slop-editor/skills/* "$HOME/.agents/skills/"
```
