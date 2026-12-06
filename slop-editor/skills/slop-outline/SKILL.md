---
name: slop-outline
description: Explore 3-4 distinct structural outlines before writing a throwaway draft.
disable-model-invocation: true
---

# Slop Outline

Find the piece's structural skeleton before drafting. Keep every section entry to one line—leave all draft prose unwritten.

1. **Load the thinking.** Read `brief.md` if present; otherwise use the points after `/slop-outline` (or ask for them in one line and stop).
2. **Bias check.** If the user has not shared their own rough outline yet, ask once whether they want to sketch 3–5 bullets first (to form an opinion before seeing options) or jump straight to options. Skip if they already provided one or asked for options directly.
3. **Propose 3–4 distinct skeletons.** Build each on a different architecture (e.g., *inverted pyramid*, *narrative arc*, *problem → solution*, *dialectic / steelman-then-turn*, *case-to-principle*). Every option must include:
   - **Architecture & trade-off** (1 line)
   - **One-line outline per section**
   - **Reader end-state:** what the reader should *know* or *feel* after the final line
4. **Save `outline.md`.** Once the user picks or hybridizes an option, write the chosen skeleton to `outline.md`.
5. **Hand off Stage 3 to the human.** Tell the user to close the chat, write a fast throwaway *"Screw you, [editor]"* draft into `draft.md` themselves (drafting is how thinking finishes), and return in a **fresh session** with `/slop-cold-read`.
