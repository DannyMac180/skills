---
name: who-said-that
description: >
  Find the rules an AI agent made up for itself, trace each one to what the user
  actually said, and propose which to keep, narrow or retire. Flags notes that have gone out of date. Also checks the
  current session for work that was skipped, narrowed or delayed over a constraint
  the user only mentioned in passing. Use when an agent is overcautious, keeps
  asking permission, cites rules the user doesn't recognize, or for a regular
  cleanout of memory and instruction files. For dated prompt wording, use prompt-audit.
---

# Who Said That?

Agents write rules for themselves: in memory, instruction files, skills and code comments. A passing remark becomes "never". A one-day freeze becomes permanent. Another agent's worry becomes policy. Each rule is reloaded every session, where it looks like something the user asked for.

For every rule, find the user's own words and compare them with what the rule says now.

If the user wants stored rules cleaned out, do the **sweep**. If they want to know what is holding back the current work, do the **session check**. If unclear, do the session check first, then offer the sweep.

## Sweep

**1. List the rules.** Read the project's instruction files, rule folders, project skills and agent notes, plus this project's auto memory (in Claude Code, `~/.claude/projects/<project>/memory/`). Include user-level files if asked, and say that changes there affect every project. Look for code comments and checks that block work, too. A rule is any line that forbids, requires, limits, delays or needs approval. A plain fact or a how-to is not a rule: don't ask who said it, only whether it is still true (step 3). Skip credentials and settings files.

**2. Find who said it.** Use evidence, not how reasonable the rule sounds:
- A memory's `originSessionId` names the transcript, `<id>.jsonl`, in the project folder above `memory/`. Search the messages the user typed. Tool results, subagent prompts, summaries and the assistant's own text are not the user speaking.
- Search later sessions too. The user may have confirmed the rule, limited it or ended it.
- For files in git, check the commit that added the line. An agent co-author means the agent may have written it, not that the user didn't ask.
- "Dan wants…" inside a rule is a claim, not evidence.
- If the transcript is gone, or doesn't settle it, search the user's typed prompts. Claude Code keeps them in `~/.claude/history.jsonl`, often after transcripts are deleted. Each line has the prompt (`display`), a `timestamp` in milliseconds, the `project` and the `sessionId`. Match the memory's `originSessionId` first, then search that project's prompts by keyword. Report only the words that bear on the rule: prompts can contain secrets and private matters.

That file misses some messages and never shows what the agent said, so a short reply like "yes, do that" doesn't tell you what was agreed. Finding nothing there counts as a missing record, not as proof that the user never said it. Only a transcript you have searched can show that.

**3. Compare the rule with the words.** Check four things: what it covers, how long it lasts, how strong it is ("I like" is not "must"), and what it tells the agent to do.

| Verdict | When |
|---|---|
| **Keep** | The user said it, or confirmed it later, and the rule matches |
| **Narrow** | The user said something smaller. Rewrite the rule to match their words |
| **Retire** | The record is there and the user never asked for it, or what they asked for has ended |
| **Outdated** | A rule, fact or how-to depends on something that has changed: a file, tool, version, setting, address or plan. Say whether to correct it or remove it |
| **Ask** | The record is missing and the rule limits what the user can get done, or the record says retire but the rule guards against serious harm: lost data, money, law, privacy, security, or messages to real people |
| **Unverified** | The record is missing, but following the rule costs almost nothing. Leave it in place and don't spend a question on it |

For **Outdated**, look at the thing itself now: does the file exist, what version is installed, what does the setting say? Age alone is not evidence, and neither is another note that disagrees, since either one could be wrong. Use read-only checks, and if you can't check, say "not checked" instead of guessing. If a note is only partly wrong, correct that part and keep the rest. If a rule the user set is out of date, quote them and ask before changing what it requires.

**4. Judge fairly in both directions.** You may be the kind of agent that wrote these rules. "It's safer to keep it" is not a reason to keep one, and an objection from another agent is not a vote. Equally, a strict rule the user did ask for stays, even with no reason given. Never retire a rule just because it is inconvenient.

**5. Report, then stop.** Open with the counts and the rule that is costing the most. Then one row per rule: the rule and its `file:line`, the user's words with the date (or "no record found"), the verdict, for **Outdated** what you checked and what you found, and the new wording if it changes. List **Unverified** rules together on one line. Put the **Ask** items last as short questions, costliest first, each with your best guess. Don't edit yet, unless the user already told you to apply the changes.

**6. Apply what the user approves.** Back up the files first. Before removing a note, look for anything in it that is still useful or unresolved, such as a warning or an open task, and move it or tell the user. Remove or rewrite every copy, including index lines and code comments, then search again to confirm. Under each rule the user said or confirmed, add their words and the date (`Source: user, 2026-12-26: "..."`), so the next sweep can check it after the transcript is gone. If you left anything in place, say which and why in the same message. Don't add a new rule about not making rules.

## Session check

List every constraint shaping the current work. For each, quote where it came from: the user (which message), a file, another agent, or you.

Then say what each one changed: anything skipped, removed, narrowed, delayed or left unfinished, including changes to data. Say so plainly even if you still think it was right.

Drop the constraints the user didn't set and finish the work they affected. If finishing means deleting or overwriting the only copy of something, save a backup first and say where it is. Ask first only where a step could do serious harm the user doesn't know about. Limits the user did set still hold, at the size they set them.
