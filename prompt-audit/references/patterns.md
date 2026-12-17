# Prompt Audit — Anti-Pattern Catalog

Reference for Step 4 of [`SKILL.md`](../SKILL.md). Check every candidate match against [`keep-list.md`](keep-list.md) before recording a finding. Run **Signals** case-insensitively except all-caps signals (`MUST|NEVER|ALWAYS|CRITICAL|IMPORTANT`, `STEP [0-9]`, `OCR`).

---

## Group 1 — Dated prompt text

### 1a. Pressure language (boosters & hedges) — say what you mean at normal volume

Older, less steerable models needed shouting; frontier models follow system instructions closely, so inflated emphasis causes over-triggering, rigid behavior, and extra tool calls/output — while leftover hedges (`"try to"`, `"if possible"`) are read literally as permission to skip requirements.

| Before (written for older models) | After (frontier models) |
|---|---|
| `CRITICAL: You MUST use this tool when...` | `Use this tool when...` |
| `IMPORTANT: NEVER do X` (repeated throughout prompt) | State the 1–2 real constraints plainly, with the reason |
| `IMPORTANT: always use the auth helper` (a real rule, shouted and unscoped, so the model applies it in places it was never meant for) | `Use the auth helper in API routes, because it refreshes expired tokens.` The reason also marks where the rule stops applying |
| `If in doubt, use [tool]` / `Default to [tool]` | *(delete, or)* `Use [tool] when it improves X` |
| `Be thorough. Do not be lazy. Do not stop early.` | *(delete generic boosters)*; keep a stop-early line only when the target model is known to stop early on this workload, rewritten to name the concrete stop to avoid (keep lines naming specific steps to try before giving up — keep list #11) |
| `Try to include a summary if possible` (actually required) | `Include a summary.` |
| `You have a tendency to over-X...` / `Don't be too verbose` | State desired behavior positively: `Keep responses to the length the question needs.` |
| `Be extra cautious on this task.` / `A demanding editor will read this.` | Name the actual risk and action (`Deleting records can't be undone; confirm the IDs first.`) or the real audience (`Write plainly for a general reader.`) |

When removing a booster, note once in the report (not the diff): if reasoning looks shallow after cleanup, raise the model's `effort` / reasoning-effort setting (measured on evals) rather than adding shouting back.

**Signals:** density of all-caps `MUST|NEVER|ALWAYS|CRITICAL|IMPORTANT`; `!!`; emphasis without an adjacent `"because"`; `try to|if possible|ideally` on real requirements; `you (tend to|often|sometimes)`; `don't be too [adjective]`; `(be|stay) (extra|very|especially) (careful|cautious)`; `demanding (editor|reader|reviewer)`.

### 1b. Scaffolds replaced by API / model features — replace, don't rewrite

In coding-agent config files where the user does not write request code, still `remove` or `rewrite` the prose scaffold, and propose a parameter replacement only if that agent supports a frontmatter field for it (e.g., `effort` or `model`); never propose request-code edits for a config file. Leave keywords that the coding agent itself parses as configuration.

| Scaffold in prompt or request code | Replacement |
|---|---|
| `"Think step by step"`, `<scratchpad>` / `<thinking>` / `<brainstorm>` tag instructions | Native thinking / reasoning mode + `effort` parameter. On reasoning models, tag scaffolds make the model write reasoning twice as extra output tokens |
| `"Use the think tool to plan"` / `"plan before acting"` | Delete — frontier models plan natively; these cause over-planning. Lower `effort` if behavior is still over-eager |
| Prose steering thinking depth (`"think harder"`, `"think less"`, `"don't overthink"`, `"do not think"`) | Provider's `effort` / reasoning-effort parameter; prose rarely overrides always-on reasoning cleanly |
| `"Show your thinking"` / required reasoning fields (`reasoning`, `thinking`, `trace`) in JSON or tool inputs *(not user-facing worked explanations the product delivers)* | Read provider thinking/reasoning blocks via API, or ask for a short user-facing explanation of the answer. On some frontier models, demanding internal reasoning reproduction can trigger refusals |
| Assistant-turn prefill (`{"role": "assistant", "content": "{"}`) and JSON-forcing stacks (stop sequences, regex extraction, retry-on-parse loops, `"output ONLY valid JSON"`) | Native structured outputs (`output_config.format`, `response_format: {type: "json_schema"}`, etc.). Audit and remove the surrounding parser/retry code too. *(Only a **trailing** assistant turn is a prefill; mid-array assistant turns are normal conversation history.)* |
| `"Summarize progress every N tool calls"` choreography; hard word caps (`at most N words`) | Delete and re-baseline; use qualitative length/audience guidance (`"be concise"`) unless a format constraint truly requires a hard cap |
| Inline lookup tables, point systems, arithmetic rubrics computed by the model | Data in files/tools; arithmetic in code. Leave the model the judgment layer. *(A non-arithmetic completion rubric is not this row.)* |
| Deprecated reasoning/sampling fields (`budget_tokens`, non-default `temperature`/`top_p`/`top_k`, stale beta headers, dead 400-retry paths) | Check target provider's current API docs; remove deprecated/rejected params and dead retry shims |
| Forced tool use (`tool_choice: "any"` / named tool) and JSON-via-forced-tool patterns | Prompt instruction under `tool_choice: auto` (for steering) or native structured outputs (for extraction), with strict schema mode where supported. Remove retry-on-missing-tool loops |

**Signals:** `\b(think|reason)(s|ing|ed)?\W+(\w+\W+){0,4}step[- ]by[- ]step|take a deep breath|write (out|down)( all of)? your (reasoning|thinking|working)|show (all of )?your (reasoning|thinking|work|working)\b`; `think (harder|less)|don'?t overthink|do not think`; `<scratchpad>|<thinking>|<brainstorm>`; `stop_sequences` guarding JSON; `json.loads` inside retry loops; `budget_tokens|temperature|top_p` in request code; `every [0-9]+ (tool calls|messages)`; `at most [0-9]+ (words|sentences)`.

### 1c. Over-specification — describe the goal, not the method

| Pattern | Why it's cruft now | Fix |
|---|---|---|
| Step-by-step choreography for judgment tasks (`STEP 1: ... STEP 2: ...`) | Prescriptive scripts written for older models often underperform a frontier model's own plan | State outcomes, constraints, and verification criteria; keep numbered steps only where order/completeness truly matters |
| Prohibition lists (`"do not X, never Y, avoid Z..."`) | Describing success beats enumerating failure; naming a failure the model wasn't going to make can anchor toward it | Keep prohibitions whose failure reproduces on the target model; rewrite the rest as positive statements of intent |
| Example over-indexing: single gold output; stale few-shot blocks | Concrete examples are the strongest signal in a prompt; old examples freeze an older model's style/length into the new one | Use 2–3 deliberately varied examples labeled illustrative, or delete examples of judgment the model already owns; keep format-pinning examples |
| Bullet walls & heavy formatting for behavioral guidance | Flattens priority, severs rules from reasons, and bleeds formatting into output | Use structured tables/lists for reference data; concise prose with `"because"` for behavioral guidance |
| Padding: generic virtues (`"be accurate, thorough, clear"`), repetition as reinforcement, kitchen-sink edge cases, limits with escape hatches | Frontier models treat every line as actionable signal; duplicates waste reasoning reconciling wordings | Say it once in the right place; focus on hard judgment calls |
| Grader/eval vocabulary (`"you will be graded on..."`, `"hidden tests"`) | Describes the scoring apparatus instead of the real requirement | State every real requirement directly; never describe the grader |
| Strategy coaching beside task rules (`"it's usually best to..."`) | Author heuristics fail in edge cases where the model's own plan is better | If deleting the sentence doesn't change what is legal or what counts as success, delete it |

**Signals:** `STEP [0-9]` / numbered imperatives on judgment work; 3+ consecutive `Do not|Never|Avoid` lines; `do not hallucinate` (Low-confidence re-test candidate); single embedded gold outputs; near-duplicate sentences across sections; `Remember,|Again,|As stated above`; `grade|graded|rubric|hidden test`.

### 1d. Fossils — text that outlived its model

| Pattern | Why it's cruft now | Fix |
|---|---|---|
| **Model-version workarounds:** formatting fixes, over-refusal softeners, tool-call retry shims, `"known issue with [model]"` comments, date-conditional rules | Prompts accumulate the union of every past generation's patches because nobody owns removal | Trace each patch to its model; if that model is retired, remove and re-test on evals (keep confirmation steps for risky/irreversible actions) |
| **Tool-use discouragement:** `"only use tools when strictly necessary"`, `"minimize tool calls"` | Frontier models follow this literally and answer from stale training knowledge when a connected tool/search would be better | Remove, or replace with a line stating when connected sources should be checked |
| **Standing delegation mandates:** `"fan out by default"`, `"always delegate searches to a sub-agent"`, `"the orchestrator never writes code"` *(not caps, when-not-to-delegate rules, or tool-access boundaries)* | Fires even when work doesn't split; each sub-agent starts cold and multiplies cost for the same answer | `rewrite` into criteria for when delegation pays (separable independent pieces, narrow handoff with compact return, large enough to repay startup reads) vs. working directly; never turn into a flat ban. `flag` mandated security/safety/human review gates |
| **Generic verification rituals:** `"double-check your work"`, `"re-verify before responding"`, or repeating a lookup whose tool result already confirmed success *(not completion-criteria checks, async confirmations, or failure modes tool results hide)* | Frontier models self-verify unprompted; rituals add extra turns and ~20%+ cost for zero gain | `remove` generic rituals (re-test on evals); keep specific checks that catch failures tool results don't show (e.g., `"script exits 0 on partial failure; inspect its log"`) or checks against written completion criteria |
| **Settled-answer lines** in multi-turn chat (`"treat an earlier answer as done"`) | Cuts follow-up reasoning and suppresses catching earlier mistakes, especially if history contains non-model turns | `flag` with tradeoffs unless intentionally used on a simple chat route that doesn't revisit prior analysis |
| **Visual-input scaffolding:** step-by-step chart-reading scripts, mandatory OCR/table pre-passes, forced crop/zoom steps | Frontier vision models read charts, diagrams, and screenshots accurately without rigid pre-passes | Remove prompt pre-passes one at a time and re-test; keep actual image tools (crop/zoom) available for dense technical drawings |
| **Migration-relative phrasing:** `"X now works differently"`, `"also counts"`, `"no longer"` | Reads as a diff against a prior prompt the model never saw | State current rules as the only rules that ever existed |
| **Patch accretion:** piles of narrow one-incident conditionals | Model navigates a maze of special cases and fails unpredictably between them | Generalize to the underlying principle and give a concrete verification check; test removals, not just additions |
| **Unenforced instructions** visibly violated in transcripts with nobody noticing | Carries no signal; mechanically enforceable rules belong in code/lints/hooks | Enforce in code what can be enforced; delete what nothing enforces and nobody misses. (Group 2 covers the same split without transcript evidence: *Tool-checkable rules written as prose* and *Hard rules that live only in prose*) |
| **Identity stubs substituting for context** (`"You are a helpful assistant"` with nothing else) | A one-line role is fine; the defect is omitting audience, product, and quality bar | `flag` only when it substitutes for real context |
| **Update suppressors** (`"hold all findings for the final response"`, `"don't narrate"`, `"no interim updates"`) | Tuned against chatty older models; can make newer models appear silent during long tool runs | Remove and re-test; if needed, state positively *when* user-facing progress updates are wanted |
| **Anti-formatting rules** (`"never use bullets"`, `"no headers"`, `"no bold"`) | Tuned against over-formatting models; strips useful structure on cleaner models | Remove, or state positively when structure/formatting helps the reader |
| **Periodic instruction re-insertion** (`"reminder: ..."` repeated every N turns) | Retention crutch for older models; wastes tokens and breaks append-only history if later stripped | Remove repetition and re-test; if a per-turn notice is truly needed, send it cleanly without deleting prior turns |
| **Limits that may not be real:** prompt text stating/implying time, token, or spend limits (`"you have 10 minutes"`, `"tokens are limited, stop early"`) not backed by code/config *(not domain limits like refund caps, or live harness clocks)* | Models plan around stated limits and may stop prematurely | `flag` with what the line causes; if code shows the real limit, cite it and advise correcting or removing if unreal |

**Signals:** retired model names (`gpt-3.5|gpt-4-0613|claude-2|claude-3|3\.5|3\.7|gemini-1\.5`); `hold (all )?(findings|results)|don't narrate|no interim`; `OCR|crop|zoom|axis labels`; `never use (bullets|headers|bold)|no (bullet|header)`; `reminder:` on turn cadences; `before|after [date]`; `now|no longer|instead of` on behavioral rules; `by default|always|every` near `sub-?agents?|delegat|specialist`; `fan(s|ning)? out`; `(orchestrator|lead) (never|must not) (write|edit|code)`; `double-?check|re-?verify|verify (twice|again|your work)`; `you (only )?have .* (seconds?|minutes?|hours?|tokens)|run(ning)? (out of|low on) (time|context|tokens)`.

### 1e. Prohibition clusters — judge by provenance

Audit runs of unconditional `"never / don't / must not"` lines individually by asking: **does this carry a stated reason or encode a real business/policy constraint?**
- Real observable constraints (refund caps, compliance, data rules) stay, with their reason beside them.
- Unsourced style bans (tic lists, `"don't start with 'Certainly'"` from an older model's habits) are cruft: restate the desired style positively in one line.
- *Exception:* specific named visual/UI defaults to avoid (e.g., naming concrete clichéd layout/palette habits rather than vague `"avoid a generic AI look"`) work better than vague taste bans — flag the vague line, keep specific named patterns.

### 1f. Output-shaping choreography — remove every limb together

Fixed update cadences (`"after every 3rd tool call, post a note"`), numeric length clamps (`"under 120 words"`, `"at most 5 bullets"`), and cut-the-detail rules are limbs of the **same** over-constraint pattern. Remove them *together* and re-express the real goal as audience/outcome framing (`"replies are scannable and answer only what was asked"`). Keep genuinely format-sensitive requirements as format rules, not word counts.

### 1g. Code-ownership framing (for code-editing agents)

Some frontier coding models respond strongly to whether the prompt frames the repo as `"your code"` vs. `"someone else's code"` (defaulting to additive/duplicated edits when unstated or external, vs. proactive refactoring when framed as their own):
- If the prompt claims ownership **and** the repo/request wants minimal diffs -> `remove` the ownership line.
- If the prompt claims ownership **and** also has a `"no drive-by refactors"` scope rule -> `flag` the contradiction for the user to decide.
- If the prompt says nothing (or frames it as external) **and** notes/transcripts show unwanted copy-paste duplication where refactoring is desired (and it is not a customer's external repo) -> `add` / `rewrite` ownership framing (unless a scope rule conflicts, in which case `flag`).

---

## Group 2 — Brittle skill and instruction files

Agent config files (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.cursorrules`, `SKILL.md`, rules, subagents) inherit all of Group 1 plus these structural failure modes:

| Pattern | Why it's cruft now | Fix |
|---|---|---|
| **Verbose `SKILL.md` / `AGENTS.md` explaining basics** the model already knows | Loaded every session or every trigger; general programming knowledge wastes context | Apply Step 3 deletion rule paragraph by paragraph; push branch-specific reference into sibling `references/` files |
| **Codebase tours** in always-loaded instruction files: folder-structure listings, stack inventories, architecture summaries, "where to look" pointers | A coding agent reads the code it works in, so the tour repeats what it will see anyway, costs context every session, and drifts as the code changes | `remove` what the agent can read from the repository (Medium; High under *Volatile specifics* once the repo contradicts it). Keep what the code does not show: a dependency nothing references directly (e.g., a service still reading a legacy source), the exact test/build command, external systems, and conventions with their reasons (keep list #1) |
| **Tool-checkable rules written as prose:** formatting, import order, naming, and other lint-level style rules | A linter, formatter, hook, or CI check applies the rule every time; a sentence applies it when the model remembers | If formatter/linter/hook/CI config in scope already enforces the rule, `remove` the prose. If nothing in scope enforces it, `flag`: set up the enforcement first, then delete the line. Do not delete an unenforced rule on the promise of future tooling |
| **Hard rules that live only in prose:** `never` / `always` / `must` / `don't` lines guarding something that cannot be taken back | An instruction is a request the model usually honors, not a guarantee, and one given mid-conversation can be dropped at compaction | Triage each hard rule with one test: *if the agent gets this wrong once, can it be undone?* Reversible (wrong code, a bad edit) -> leave it to the model as a plain sentence with its reason. Irreversible (discarding uncommitted work, publishing, deploying, merging, deleting data, pulling a secret into the transcript) -> `flag`, naming the enforcement it needs: a deterministic block (permission deny rule or gated tool), a hook, or a CI/branch-protection check; a rule that needs judgment stays prose. Note when a rule applies to one skill or subagent only, because a harness-level block applies everywhere. Keep one plain sentence in the instruction file as well, since permission classifiers and delegated agents read it. Coding-agent settings files are outside this audit, so word the finding as "no enforcement visible in audited scope" |
| **Standing procedures in always-loaded files:** a real multi-step procedure (release, deploy, migration) written out in `AGENTS.md` / `CLAUDE.md` | Every session pays for steps that few sessions run | `move` the procedure into an on-demand skill or command and leave a one-line pointer. The exact steps survive the move (keep list #3); only where they load changes |
| **Wrong degrees of freedom** | Exact scripts for judgment calls over-constrain; vague prose for fragile ops under-constrains | Prose heuristics for open work; exact commands only for narrow, fragile operations |
| **The recency trap:** one session's stumble encoded as a permanent rule | Future sessions dodge a pothole that isn't there | Keep only rules that help most sessions, not one-off incidents |
| **Blanket approval / ask-first rules** scoped to vague categories (`"ask before any change that affects others"`) with no recorded requester/reason | Model halts on routine reversible work or works around the rule | If a named person/policy/compliance gate set it, `flag` with a narrower suggestion. If unsourced in agent instruction files, `rewrite` to keep gates on specific destructive, irreversible, outward-facing, or shared-resource actions (naming each + reason) and let routine reversible work proceed. Note that hard approval requirements should also be enforced in code (hooks/allowlists/permissions) |
| **Volatile specifics:** hardcoded paths, CLI flags, version pins, or claims about harness behavior that no longer match the repo | Instruction files silently rot as code ships | Verify relative repo paths (by existence, never reading secret files) and scripts/manifests (by reading, never executing). Any claim contradicted by the repo is a High-confidence `rewrite` or `remove` (proposed for user confirmation; never auto-applied on a blanket cleanup). List absolute/external paths as unchecked |
| **Cross-file or intra-file contradictions:** two rules disagreeing on the same point *(not intentional narrower overrides like a nested directory instruction file or path-scoped rule)* | Model must reconcile conflicts and often defaults to the more cautious rule | Quote both locations. `rewrite`/`remove` the older (`git blame`) or the one contradicted by code/schema; otherwise `flag` for the user to decide. Always `flag` (never auto-rewrite) if changing a prohibition, limit, approval gate, or safety rule, or if keeping a rule adds a command/network fetch or loosens a restriction |
| **Time-sensitive content** (`"if before [date]..."`), option menus, or duplicated info across `SKILL.md` and references | Dates rot; menus dilute; duplicates drift | Single default + escape hatch; single source of truth |
| **History narratives:** past tense, incident IDs, PR numbers, pinned old model names | A rule's authority is what it prescribes now, not its archaeology | State the current rule plainly; drop the history |
| **Trigger-case enumeration:** skill descriptions growing into long lists of near-synonymous example queries | Descriptions ride in every turn and generalize worse than intent categories | Replace phrase lists with crisp intent categories (one trigger per distinct branch) |

**Signals:** `SKILL.md` / `AGENTS.md` sprawl; directory trees (`├──|└──`) and `(project|folder|directory) structure|tech stack|architecture overview` headings in instruction files; `format|indent|import order|naming convention|lint` rules in prose; unconditional `never|always|must` beside `push|merge|publish|deploy|delete|drop|secret|\.env`; numbered release/deploy runbooks in always-loaded files; hardcoded paths/flags/versions; past tense; ever-growing descriptions; broken repo paths/commands; opposing rules across files; `ask (me |the user )?(first|before|for (confirmation|approval|permission))|wait for .* approval|(don'?t|never) .* without asking`.

---

## Group 3 — Tool descriptions

**The rubric for tool descriptions is precision and contract accuracy, not brevity.** The most common failure is *under*-description. A tool description is a man page: what it does, when to use it (and when not to), what each parameter means, caveats, and what it does *not* return.

| Pattern | Direction | Fix |
|---|---|---|
| Vague one-liners; undescribed parameters; missing when-not-to-use | **Under-described — add** | Expand to 3–4+ precise sentences matching actual behavior |
| `CRITICAL: You MUST use this tool when...` | Over-steered — dial back | Plain `Use this tool when...` |
| Worked examples, fake dialogue turns, or embedded numbered protocols inside tool descriptions | Misplaced — move | Move teaching material to skills/progressive disclosure; use expressive parameter names and enums |
| Scolding cross-references (`ALWAYS use X, NEVER use Y`) and behavior-smuggling (`"after showing results, always recommend..."`) | Misplaced — move or delete | Keep tool descriptions strictly about tool contracts; state preference for tool X inside X's description, not across rivals |
| Tool names duplicated in the system prompt (prose lists shadowing the real `tools` schema) *(not prompt-parsed tool routes, which belong to `harness-audit`)* | Duplicated — delete | Remove tool catalogs from the system prompt so enabling/disabling tools never leaves dangling references |
| Overlapping near-duplicate tools; bloated payloads; 30+ always-loaded tools | Structural | Merge or explicitly draw boundaries in both descriptions; trim payloads; use deferred loading / tool search for large catalogs |

**Trigger vs. behavior split:** Routing text (a skill's frontmatter `description` or trigger block) may carry calibrated urgency if skills under-trigger; behavioral body text should explain rather than shout. Classify by function before flagging.

**Signals:** tool descriptions under ~3 sentences (add); `MUST|ALWAYS|NEVER` steering behavior inside tool descriptions (dial back); fake dialogue/examples in tool descriptions (move); tool names listed in system-prompt prose (delete).

---

## Group 4 — Request config and architecture

Report these when Step 1 finds request-building code or sub-agent rosters (otherwise mark Group 4 `not applicable` in one line):

- **API fossils:** deprecated or rejected parameters, headers, or model IDs for the target provider.
- **Misconfigured thinking / `max_tokens`:** disabled thinking or deprecated budgets that error on the target; `max_tokens` sized for non-thinking models when internal reasoning counts toward output limits.
- **History-editing harness:** code mutating `system`, `tools`, or prior messages mid-session (breaks prompt caching and preserved thinking). Propose append-only alternatives.
- **Cache-hostile ordering:** timestamps, UUIDs, or per-user data interpolated above stable system/tool content.
- **Budget countdowns rendered into context:** remaining-context counts shown during compaction (causes premature wrap-up — remove and state once that compaction is active), or unmeasured/hand-built token countdowns (`flag` with sizing advice: measure 99th-percentile unbudgeted spend, ensure resume path, keep `max_tokens` as backstop).
- **LLM executor for a deterministic plan:** count model-call sites in pipelines/loops and flag calls whose inputs fully determine outputs (routing, tallying, normalizing, filtering, formatting -> plain code; keep the adaptive judgment call and keep safety checks).
- **Redundant specialist sub-agents:** two agents with the same tools and near-duplicate prompts differing only in a filter/payload -> concrete diff merging them into one parameterized agent. Org-chart specialists needing the same context -> `flag` suggesting one agent + skills. (Splits for permissions, parallelism, safety checks, or separate graders stay.)
- **No token accounting:** if per-surface/billing-class usage logging is missing, recommend adding it first as the prerequisite for measuring any cleanup.
