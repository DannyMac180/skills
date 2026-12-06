---
name: slop-cold-read
description: Critique a draft as a cold first reader in a fresh context without rewriting it.
disable-model-invocation: true
---

# Slop Cold Read

Deliver an honest first-reader critique with zero prior bias. Output critique only—leave `draft.md` untouched and supply no replacement prose.

1. **Locate the draft.** Read `draft.md`, or use the file path or pasted text after `/slop-cold-read`. If none is given, ask for it in one line and stop.
2. **Enforce a cold context.**
   - If this session already contains brainstorming, outlining, or earlier discussion of the piece, dispatch a **fresh read-only subagent** given *only* the raw draft text and the four rubric questions below.
   - If this session is fresh, run the rubric directly.
   - If subagents are unavailable in a non-fresh session, flag at the top that the read is warm and suggest running `/slop-cold-read` in a new session next time.
3. **Answer all four rubric questions.** Ground every finding in exact paragraph numbers or short quotes:
   - **What I think you're claiming:** Back-translate the thesis in 2–3 sentences purely from the draft (for the author to compare against `brief.md`).
   - **Where I got lost:** Exact spots where logic jumped, terms blurred, or the thread broke.
   - **Which paragraphs I'd skip:** Passages that stall, repeat a landed point, or clear their throat.
   - **Language & flow friction:** Odd grammar, overused or mixed metaphors, and clunky rhythm.
4. **Hand off.** Offer to save the critique to `edits/cold-read.md`, and note `/slop-cut` and `/slop-variations` as next passes.
