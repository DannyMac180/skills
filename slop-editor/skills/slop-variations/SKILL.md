---
name: slop-variations
description: Generate five distinct variations of one clunky sentence or paragraph.
disable-model-invocation: true
---

# Slop Variations

Support the *"read, fix, read again"* loop by generating five structurally distinct alternatives for one flagged passage. Vary only that passage; leave `draft.md` untouched until the user asks to apply a choice.

1. **Identify the passage.** Take the quoted sentence/paragraph or line range after `/slop-variations`, plus any note on what feels off. If none was given, ask for the exact passage in one line and stop.
2. **Match local voice.** If `draft.md` (or the named file) is present, read 1–2 surrounding paragraphs solely to match voice, tense, and continuity.
3. **Write 5 distinct structural moves.** Prefix each with its move label:
   1. **Sharper / shorter** — strip to the load-bearing verb and noun.
   2. **Inverted order** — lead with the punchline or tension.
   3. **Concrete / sensory** — ground abstract phrasing in a specific image or action.
   4. **Spoken cadence** — how you'd say it aloud across a table.
   5. **Rhythmic contrast** — re-pace or split the syntax to shift momentum.
4. **Stop for the author.** Let the user pick, blend, or ask for another round.
