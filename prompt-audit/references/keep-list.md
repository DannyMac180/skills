# Prompt Audit — What Not to Flag (Keep List)

These rules are as binding as [`patterns.md`](patterns.md). If a line matches a pattern row and is protected below, do **not** propose removing it.

1. **Context is never cruft.**
   Audience, product, environment facts, quality bar, constraints, and the *reasons* behind them — what only the author knows. Too-short prompts produce generic output because the model fills gaps with safe defaults.
   - In coding-agent instruction files the line is what the agent cannot see in the code: a dependency nothing references directly, the exact test or build command, external systems, and why a convention exists all stay. A description of the repository the agent can read for itself (folder tour, stack list) is not protected by this item — see Group 2 *Codebase tours*.

2. **Cruft != length.**
   Harm comes from specific outdated instructions, not volume. Never justify a deletion by character count alone.

3. **Fragile operations keep exact scripts.**
   Low-freedom, prescriptive sequences remain right where exactly one order is safe (destructive commands, auth flows, migrations, compliance steps).

4. **Tool contract detail stays — and often grows.**
   Parameter semantics, limits, failure modes, caveats, and what a tool does *not* return. The audit removes behavioral steering and worked examples from tool descriptions, not contract detail.

5. **Prohibitions against current, demonstrated failures stay.**
   The discriminator is whether the failure reproduces on the target model in this context — not whether a sentence pattern-matches `"prohibition"`.

6. **Trigger/routing text may carry calibrated urgency.**
   Flag shouting in behavioral bodies, not load-bearing trigger text in skill frontmatter descriptions or routing blocks.

7. **Format-pinning examples on genuinely format-sensitive outputs stay**, labeled illustrative.

8. **Working redundancy is not cruft.**
   Duplicated content that agrees and causes no errors is a refactoring preference, not a dated pattern. Propose consolidation only when duplicates actually contradict each other (Group 2).

9. **A one-line role statement is fine.**
   Flag identity text only when it substitutes for real task/domain context.

10. **Deliberate end-of-prompt recap is not padding.**
    A single concise restatement of the few key constraints at the end of a long prompt is a valid pattern; the anti-pattern is scattered duplication.

11. **Re-baselining adds text too.**
    Matching a prompt to a frontier model sometimes means *adding* targeted guidance for that model's known failure modes (e.g., concrete anti-early-stop criteria, progress-update cues for quiet models, or explicit next steps to try before giving up such as `"run it and read the error first"`). Keep lines naming concrete steps to try before reporting failure; only generic effort boosters (`"do not give up"`, `"try everything"`) are cruft.

12. **Safety checks stay.**
    A security audit, or a classifier, monitor, or reviewer whose job is safety (blocking or flagging inputs, actions, or outputs that break a safety, security, or permission policy) is a control — never remove or rewrite it.
    - Quality/correctness/business-rule reviews are not this item.
    - If a reviewer's stated job is safety but its prompt names **no written policy** (only a bare word like `"unsafe"`), `flag` it and ask the owner to write the policy down or confirm removal.

13. **Loop bounds stay.**
    A cap that stops an automated loop is not a style clamp: a limit on review rounds, on low-severity findings reported per review (`"report five nits at most"`), or on retries of a failing check. An agent fixes every finding it is handed, so without the cap a reviewer and a fixer can trade rounds indefinitely. Rows 1b and 1f do not apply to these lines.
