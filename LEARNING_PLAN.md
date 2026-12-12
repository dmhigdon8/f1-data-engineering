# Learning Plan — Sports Data Platform

Author practice notes. The project and stack are in [README.md](README.md).

**Owner:** Daniel Higdon  
**Primary machine:** Dell XPS 14 — Ubuntu 24.04 Developer Edition (`~/f1-data-engineering`)  
**Secondary:** Mac (convenience / travel); same repo, same pipeline  
**Primary repo:** [f1-data-engineering](https://github.com/dmhigdon8/f1-data-engineering) (grow this)  
**Supporting repos:** [LeetCode](https://github.com/dmhigdon8/LeetCode), [Coursera](https://github.com/dmhigdon8/Coursera) (DSA), [Space-Traders](https://github.com/dmhigdon8/Space-Traders) (optional ingestion sandbox)

**Goal order (confirmed stack — do not invert):**
1. **SQL problem-solving** — heaviest near-term investment  
2. **dbt** — real mileage (tests, models, incremental, CI) tied to the same warehouse  
3. **AI infrastructure** — verified AI craft *on top of* trustworthy SQL/dbt (gates, grounded generation, workflows) — not chat theater  
4. **Leverage → X / YouTube** — fact-gated sports analytics content as side-hustle / pivot proof (**last**; Phase 4b only)  
5. DSA in Python — weekend light / interview-driven, never ahead of 1–2  
6. Data ingestion — grows the warehouse when 1–2 are boring; not a distraction from drills  

**Cross-cutting (not a separate vanity track):** systems literacy — how machines actually work (processes, files, memory, networking, containers) so you stop missing implications when tools, AI, or cloud abstractions move. **Practice gym:** Dell terminal (fewer GUIs hiding the stack). **Target skill:** portable Unix / container / data-stack judgment that also holds on **Mac at work** (most employers). Linux-only details only when needed to run the Dell, or when the *idea* clearly carries over.

### Dual purpose (career first, public proof last)

**Primary:** professional skills that generalize — especially **SQL + dbt**, then solid **AI infrastructure** with verification. Your resume spine is airlines / data / tech; sports is the *domain gym* that sharpens the same muscles you’d use on any messy operational data.

**Secondary (sequenced last):** a public swing — X/Twitter and/or YouTube around **advanced sports analytics** — only after the warehouse numbers and AI gates are trustworthy. Motivation from sports/betting is fine; distribution is not allowed to jump the queue ahead of SQL/dbt/AI depth.

**How both stay aligned:** every “content” idea must be downstream of a real mart query you could defend. The interesting end-state sketch:

```text
ingest → warehouse (tested) → analytics artifact (SQL/dbt)
       → LLM draft (facts pinned from query output)
       → human gate → optional post to X / script for YouTube
```

That pipeline teaches the same job-relevant skills as airline/ops analytics (trustworthy numbers → narrative → distribution). It is **not** “LLM invents takes → auto-post.” Auto-posting without a fact gate trains the wrong muscle and can hurt a professional brand.

**Betting / odds:** fine as hobby context and as *event questions* (“was this line moved by injuries?”). Do **not** early-optimize for odds ingestion, tip bots, or “beat the book” products — weak skill ROI, noisy data, platform/ToS/career risk. If odds ever enter, treat them as another source with the same contracts as F1/MLB, after multi-sport marts already work.

Sports is the domain glue: **F1 first (already working), then MLB, then NFL**, same patterns each time.

---

## How learning works here (and what AI can / cannot do)

This is the honest contract — not a pep talk.

### Can an agent actually coach you dynamically?

**Yes, partially — if this section is in context and you hold the line too.**

| I *can* do | I *cannot* reliably do |
|------------|------------------------|
| Encode learning-science habits into this plan and follow them when you (or `STATUS.md`) point here | Guarantee every future chat/model remembers without you pasting / linking this |
| Spot *behavioral* lean-patterns in a thread (“describe outcome → demand exact steps → skip attempt”) and switch to teach/pair mode | Read your mind across sessions, or know you’re leaning if you hide that you’re copy-pasting |
| Force a **proof** (you attempt, you explain grain, you run a check) before dumping a full solution | Make struggle feel pleasant; desirable difficulty *feels* worse short-term (that’s the point) |
| Teach **AI skill** as a first-class craft (prompts, gates, when not to use me) | Replace deliberate practice — watching me code is performance theater, not storage strength |
| Adapt mode (teach / pair / ship) when you name the mode or when triggers fire | Be “dynamic” if you always ask for finished answers and never accept pushback |

**Bottom line:** Writing this into the plan is real leverage. “Dynamic forever by magic” is not. Your job: paste or link this section when starting learning sessions, and say “teach mode” or “I’m leaning — check me” when you notice it. My job: use the triggers below instead of being a polite autocomplete.

### Learning science we actually use (not vibes)

Drawn from robust findings (Ericsson deliberate practice; Bjork desirable difficulties / spacing / retrieval; generation effect; learning ≠ short-term fluency):

1. **Retrieval > re-reading** — cold explain grain / rewrite a drill from memory before opening the answer file.  
2. **Desirable difficulty** — effortful but solvable; if you can’t start, we scaffold one notch — we don’t hand the whole staircase.  
3. **Generation first** — you produce an attempt (even wrong) before AI’s solution; generation strengthens memory more than recognizing a right answer.  
4. **Spacing & interleaving** — revisit old drills days later; mix grain / window / anti-join rather than binge one pattern.  
5. **Feedback on the attempt** — compare your query to a reference; diagnose *why* it failed (strategy), not only fix the typo.  
6. **Learning vs performance** — feeling fluent after I explain something is cheap; delayed cold recall is the real test.  
7. **Deliberate practice** — specific goal, full attention, immediate feedback, slightly beyond current skill — not passive “exposure” to the repo.

### AI skills to build (goal #3 made concrete)

| Level | Skill | Looks like |
|-------|--------|------------|
| A | **Task framing** | You state goal, constraints, grain, and what “done” means before asking for code |
| B | **Context packing** | You paste error + relevant file + 3 sample rows — not “fix my dbt” |
| C | **Verification gates** | You refuse to merge/run anything you can’t restate; you demand a proof plan |
| D | **Mode control** | You choose teach / pair / ship; you accept pushback in teach/pair |
| E | **Anti-capture** | You notice when AI is doing the thinking; you stop and retrieve, or ask for a Socratic path |
| F | **Transfer** | You use the same gates at work on Mac without this repo’s babysitting |

### Modes (say which — or I infer from triggers)

| Mode | When | What I do | What you do |
|------|------|-----------|-------------|
| **Teach** | New concept, first time on a pattern | Questions, hints, partial scaffolds; withhold full answer until you’ve attempted | Struggle productively; write the attempt |
| **Pair** | You have a sketch / stuck mid-way | Alternate: you try → I critique → you revise; we build the proof together | Stay in the driver’s seat for the next edit |
| **Ship** | Ops chore, known pattern, time-box | Direct implementation with brief “why” | Still skim and can explain the change |

Default for learning blocks: **teach → pair**. **Ship** only when you explicitly want speed or the task is pure plumbing.

### Grading phase (technical-screen bar)

When Daniel asks for a grade, correctness is necessary and not sufficient. He is practicing SQL he would write in a job screen. Grade the attempt, then give specific feedback on quality, structure, and style. Name the line or pattern. Say what a stronger screen answer would change and why.

Cover these, skipping any that the attempt already does well:

| Lens | What to say |
|------|-------------|
| **Correctness** | Grain, filters, nulls, ties, and whether the result actually answers the question |
| **Structure** | CTEs that match the steps of the argument; no extra union/padding/join when a simpler shape proves the same thing; window vs join chosen on purpose |
| **Style** | Names a reviewer can read aloud; explicit `ORDER BY` when order is part of the answer; no dead expressions; Postgres-only syntax called out against the Snowflake form he uses at work |
| **Screen narration** | One sentence he could say out loud: grain, why this pattern, what would break it |

Still withhold a full rewrite until the critique is done. Offer a tighter version of *his* query when the gap is structural, so the comparison is visible.

**Feedback loop.** A grade that stays in the chat does not coach the next session. After every grade, update the skill log in `STATUS.md` before the session ends: pattern, verdict (`strong`, `shaky`, `untested`), the evidence (drill file), and the one nit if any. Append one dated line to the grade trail and rewrite the path line if the next proof changed. Do not assign a numeric score. The next proof targets the shakiest pattern a screen would actually ask. A syllabus item comes after that, not instead of it. The same nit on two grades in a row is shaky even if both results passed: the next grade treats that nit as a fail until it is gone. A missing `ORDER BY`, a misspelled column name, or any other miss that is attention to detail rather than a concept he cannot rebuild, is named in the grade and does not keep a cold-correct pattern shaky. He set the `ORDER BY` rule on 2026-10-31 and the typo rule on 2026-11-08. The command still has to use the real name, or the database rejects it. A pattern is `strong` only after a correct cold redo on a later day, not after one assisted pass. The question stated before the attempt is the whole grade. Every fact that would fail is in that question. A criterion added after the answer cannot fail the attempt. The 2026-12-06 decision is the rule. Read `sql/quiz/log.md` at session open. A phone `pass` or `repaired` does not move the skill log. At the end of a Dell session, update `sql/quiz/progress.md`: which question to ask next, why, and any new bank item. Reps stay allowed. When he says he is wrapping up and has not named `session-feedback-loop`, tell him to call that skill and stop. Do not run it for him. After he names it, follow the 2026-11-08 and 2026-11-17 decisions: he explains the branch, the push command, what GitHub updates, and the `gh pr create` command. Ask a worktree question only when the night's miss was git. Do not supply the command first. herdr is out. Worktrees stay.

### Lean-too-hard triggers → what I should say

If you do something like:

- “I know what I want vaguely — just give me the exact steps/commands”  
- “Write the whole model/drill; I’ll learn by reading it”  
- Paste nothing / try nothing, ask for the finished artifact  
- Ask for the same explanation twice without attempting in between  
- Want auto-tweet / auto-pipeline before you can defend the numbers  

…I should **not** silently comply. Preferred pushback shape:

> “Easy description, missing attempt. Teach/pair mode: you draft the first version (or the proof query). I’ll critique and we’ll tighten until it runs. If you truly need ship mode for time, say so — but that won’t build the skill.”

Then we agree a **proof**: e.g. you write SQL that fails closed; or you explain grain in one sentence and predict row counts before running.

### How this stays “dynamic” week to week

- **In-session:** triggers + modes above.  
- **Across sessions:** the skill log in `STATUS.md` is the record of what is strong, shaky, or untested. Read it before assigning the next proof. Update it after every grade.  
- **In drills:** answer files exist for feedback *after* attempt — not as the first open.  
- **Weekly:** one **cold retrieval** (no AI, no answer file): explain `fct_race_results` grain or rewrite last week’s drill header + approach from memory.
- **After the SQL/dbt lane:** Phase 4 “AI usage coach” triggers below. They do nothing until that lane is done, and only if this file is loaded.

If this section and `STATUS.md` aren’t loaded, assume the contract is dormant — wake it by linking here.

---

## Holes in this approach (and how we tighten)

Honest critique of the plan you’re standing on — including ways *I* can fail you as a partner.

### Real holes

| Hole | Why it bites | Tighten |
|------|----------------|---------|
| **Planning > practicing** | You’ve already refined a strong map. More roadmap feels like progress; it isn’t storage strength. | Freeze plan edits unless a hole blocks next week’s work. Default next message = Dell proof, not another philosophy pass. |
| **Too many parallel tops** | SQL + dbt + AI + DSA + ingestion + systems + content = shallow on all. | **Near-term lane:** heavy **SQL + dbt** only (+ cold checks). AI infra next; X/YouTube last. DSA/ingest only if 1–2 are green. |
| **Assumed transfer to airline work** | Sports gym ≠ automatic on-the-job judgment unless you force the bridge. | Once/week: 5-line “work transfer” note — *where would this grain/test/window show up in ops/airline data?* |
| **Committed drills ≠ skill** | Files in git can be AI-authored or copy-run once. | Score **cold** recall (pass/fail) in `STATUS.md`. A drill “counts” only after a delayed redo without the answer file. |
| **Resume translation gap** | Hiring managers may see “F1 hobby” not “warehouse craft.” | Practice saying the project in **employer language**: sources, tests, incremental, CI, grain, idempotent loads — sports is the dataset, not the identity. |
| **Side-hustle gravity** | Betting love + X dopamine can yank you to NFL/odds/content before Phase 1 depth. | Content and odds stay gated behind Phase 4b rules. If excitement spikes, channel it into a sharper *SQL question*, not a new ingest. |
| **DSA may be the wrong near-term parallel** | DE/analytics roles often weight SQL/dbt/product sense over LeetCode; contest grind can steal hours from the warehouse. | Keep DSA as **weekend light** unless a specific interview loop demands it. Don’t let Coursera outrank drills. |
| **Partner continuity** | Agents forget; you start fresh chats. | Session open/close ritual below. No ritual → no training partner, just a chatbot. |

### What “good enough” looks like near-term (tighten the 90-day fog)

**Stack reminder:** SQL + dbt → AI infrastructure → X/YouTube. Do not invert.

**Decision (2026-10-28):** A final-round no, with a solid technical, means more SQL screens are still the near-term job. The long-term craft is directing AI (skills A–F now, Phase 4 projects later), not skipping the warehouse. “Writing code is going away” does not move Cursor skills, RAG, or narrative generators ahead of the next screen. In-session AI practice is allowed and required: frame the task, attempt first, take a grade, restate the answer. Building a skill library or an AI app is Phase 4, after one real dbt hardening proof.

**Decision (2026-10-30):** The current job now includes a dbt and third-party API ingestion specialist who reports to him. That does not start pit stops, a new sport, or an ingestion build. It adds a review bar beside the one grain test: he can read someone else’s model and load and say what the grain is, what a retry would duplicate, what a late or changed payload would do, and which test would catch it. He does not need to out-code that person.

**Decision (2026-11-08):** Git intuition and the agent loop are a work lane beside the grain test, not a replacement for it. The loop is one worktree, one branch, one agent, and he accepts or rejects the diff. herdr is out of the plan as of 2026-11-17. Worktrees stay. When he says he is wrapping up, committing, or pushing, stop before the command. He says which branch the commit is on, the exact push command, what that command updates on GitHub, and the `gh pr create` command that opens the pull request from that branch into `main`. Then one question that ties the step to a worktree: a second folder would be on its own branch, and a push from that folder still names the branch. If the command is `git push origin main` while the commit is on `working`, he does not run it. He says the correction first. A phone pass on a worktree question does not move the skill log. On 2026-11-08 the phone bank also gained cards for "checked out" versus pull, plus a branch as a label on a commit, staging, fetch versus pull, a merge commit's two parents, a conflict that stays unfinished until committed, and rebase as replaying this branch's unique commits. Reset, stash, and cherry-pick stay off the bank. On 2026-11-09 he learned a branch is not a folder. The phone bank asks that, plus `origin` as GitHub, pulling `main` into `working`, a worktree as the second folder, uncommitted work surviving there, and pushing `feature` to `main` without landing on `working` first.

**Decision (2026-12-01, plan tighten):** Execution over more map. (1) Clear **source freshness** cold before any new plan/architecture file work or library expansion. Then run Phase 2 as written: intermediate → incremental `fct_race_results` → one macro in three models → CI. (2) **Weekly required:** one work materialization five-liner (grain, keys, staging-vs-mart, fail mode, test that would catch it) logged in `STATUS.md` — same seriousness as a Dell proof for the model-owner goal. (3) **Weekly required mileage:** one Snowflake-dialect rewrite of a strong drill (does not move the skill log). (4) Phone: open misses first; while `rebase-replays-your-commits` is an open miss it stays due. After that open miss is gone, when choosing among spaced returns prefer SQL/window/dbt cards over git/worktree unless he asks for git or the night's Dell miss was git. (5) Freeze new `STUDY_*` files and buy-list expansion until freshness is strong and one Phase 2 proof exists. MMA grain reading stays allowed inside the ≤2h architecture slot.

**Decision (2026-12-01, phone grade scope):** Grade only what the card text asked. Follow-ups that go beyond the card are teach-once after a pass — they do not turn a complete first answer into `repaired`. `pass requires` in `sql/quiz/key.md` must match the card. See `sql/quiz/BOT.md`.

**Decision (2026-12-01):** Architecture literacy is a thin parallel track in [`STUDY_ARCHITECTURE.md`](STUDY_ARCHITECTURE.md), not a replacement gym. The ~10h/week budget **includes** Dell + phone; architecture ≤2h inside that. Warehouse vs lake vs mart vs lakehouse, Snowflake as warehouse-first, and Reis Mixed Model Arts grain chapters ride beside the proof. Week 1 does **both** an F1 stack map and MMA grain chapters. Work transfer: he mostly queries Snowflake but already materializes transforms — practice model-owner judgments (grain, keys, staging-vs-mart, fail mode, test) on those. Do **not** dump modeling camps into the phone bank. Architecture cards enter `card.md` only after a cold explain fails (or an explicit ask). Visual ASCII graphs are allowed in quiz `correction` / teach-once for rebase, merge, and other graph-shaped cards. The 2026-11-17 caps below still win when hours are short.

**Decision (2026-11-17):** The lane is working. Do not add a *competing* curriculum that replaces proofs. Enforce these, because the record and the learning research say the current extras are now the drag.

1. One Dell proof a night. A coached introduction does not share the night with a cold redo.
2. A later-day redo that only swaps the table or the column is not strong. He states what fails before opening the previous answer, on a surface that is not the same query. Opening the source YAML, a schema, or the model under grade is allowed.
3. Do not add a phone card the same night he restates the idea. Add it when a later retrieval misses.
4. Git steps before a push stay. He names `session-feedback-loop` himself. The agent does not start that skill. A worktree question is asked only when the night's miss was git.
5. Every SQL grade names the Snowflake difference, or "none." Every Dell session ends with one sentence on where the same check shows up in his work data.
6. The STATUS path line states the next proof, what is shaky, and what stays parked. History stays in the grade trail.
7. Once per week: work materialization five-liner in `STATUS.md`, and one Snowflake rewrite of a strong drill (mileage).

**Decision (2026-11-17, phone and Dell):** The two tracks stay separate. A phone pass does not move the skill log, and a phone miss does not replace a shaky Dell proof unless the miss is that pattern. When nothing is shaky, a phone miss on a strong pattern is the next Dell proof: he states it cold before any new concept. A Dell miss becomes a phone card only when he could not say the idea. Schedule it `needs-cold`, 2–3 days out. Do not put it in Due now the night it was learned. No card the same night he states it correctly.

**Decision (2026-11-17, next product session):** After the freshness cold check, the next build is the path from the `cbb` warehouse to a post: a query he can defend, a sentence, then posting. Football can use the same College Basketball Data key and the same Patreon cap, and it waits until that path exists. Do not start it on the same night as the Dell proof. Auburn play-by-play is still missing because the free cap returned 429.

**Decision (2026-11-17, two lanes):** This replaces the product-session assignment above. He does not build college basketball in the coaching chat.

F1 stays the coaching gym, in this repo, one graded proof a night. The rest of a long night is mileage and does not move the skill log: rewrite a passed drill in the Snowflake form he uses at work, `EXPLAIN ANALYZE` a heavy drill and name scan versus join versus sort, or one analysis question on marts he already trusts, narrated as grain, why this pattern, and what would break it. After freshness is strong, Phase 2 is the graded queue, still one proof a night: intermediate model, incremental `fct_race_results`, one macro used in three models, then CI. Pit stops and laps stay parked.

College basketball, then football, then MLB, are one Cursor Project in ship mode. The coordinator builds. Coaching stays off unless he asks. When a new fact appears, he says its grain in one sentence before the number counts as real. The Project starts on `dmhigdon8/cbb-data`. Football is added when basketball has gone from raw files to a defended number. MLB is added after that. The code stays in those git repos. The Project points at them.

He is on Patreon Tier 2 as of 2026-11-17: $5 a month, 30,000 calls shared by the football and basketball APIs, reset on the 1st. Membership is [patreon.com/collegefootballdata](https://www.patreon.com/collegefootballdata). The Auburn play-by-play 429 was the old free cap of 1,000. Tier 2 covers the missing plays and a later football backfill in the same month. Higher tiers wait until a refresh fails inside 30,000. `cbb-data/extract_enrich.py` still stops itself at 120 calls, which was the free-tier guard. Raise that only when the Project is pulling. The key in `.env` has to be the one tied to this membership, or the API stays on the free cap.

**Decision (2026-11-17, stack):** herdr is out. Do not schedule it, park it, or wait for a second agent. Worktrees stay: one folder, one branch, he accepts or rejects the diff. The stack to get better at is the one already here: SQL, dbt, Python, ingestion, and AI workflows on that warehouse.

**Decision (2026-11-17, freshness):** He may open `_sources.yml`. The grade is the comparison. `loaded_at_field` is the timestamp, `warn_after` is how old the newest value may be before a warn, and a warn still lets the command finish. Recalling the count, the period, or the load date from memory is not the proof. Strong still waits for a later day than the walkthrough.

**Decision (2026-12-06, the question is the grade):** The question stated before the attempt is the whole grade. Every fact that would fail the proof is in that question. A criterion added after the answer cannot fail the attempt. Extra comments may be named and do not move a verdict. On 2026-12-06 he answered the freshness question that was asked: `loaded_at_field` looks at `fetched_at`, and it warns after that field is 1 day old. That answer is a pass. Source freshness moves to strong.

**Decision (2026-12-11, narrow the rebuild):** The cold proof is not a rewrite of `int_results_with_standings`. File closed, he says three things: the `fct_driver_standings` grain is `season` and `driver_id`, because those are the fields in `standing_key`; the join columns are those two; joining on `round_num` drops races because that value is one snapshot round per season, not a row per race. The model file stays. A blank weekly five-liner or Snowflake rewrite does not fail a proof. Those stay mileage after the proof. `rebase-replays-your-commits` is a week return due 2026-12-12, not an open miss.

**Decision (2026-12-11, he calls the skill):** This replaces the same-day close-out decision that had the skill write the pull request. That change is withdrawn. The 2026-11-08 wrap-up recital stays: before any push he says the branch, the exact push command, what GitHub updates, and the `gh pr create` command. `git push origin main` while the commit is on `working` does not run until he corrects it. He starts `session-feedback-loop` by naming it. "Wrapping up" is not the call. The agent tells him to call it and does not run the review, edit the record, or start the git steps until he does.

**Decision (2026-12-11, agent workflows):** The thing to develop is a small set of workflows he can run on a warehouse task. The words he saw (harness, reasoning, graph, loop) are examples of the vocabulary, not the list to memorize. A new word counts when he can say which workflow it names. These workflows are Phase 4. They are not the current proof, not a phone card tonight, and not a new `STUDY_*` file. The 2026-11-08 "agent loop" stays the git worktree loop: one folder, one branch, he accepts or rejects the diff. Skills A–F stay the in-session practice until Phase 2 is boring.

**Decision (2026-11-16):** Phone quiz efficacy. Same-day pass after a miss does not clear a card; it needs a later-day cold, then a ~7-day return, before Cleared. Ask next interleaves families and schedules spaced returns. After a final miss, optional teach-once if he asks; that does not clear. Prefer 2–3 cards per sit (`Another?`). Contrast cards `fetch-vs-pull` and `checkout-vs-pull` joined the bank for discrimination. Do not widen the bank for comfort — only missing concepts or approved contrast cards.

**What he still does himself:** on a screen, write the SQL cold. The skill log is the list, not all of SQL. At work, AI may type the query; he states the grain, the constraints, and the check, then rejects a wrong join, a dead `GROUP BY`, or a missing column. Hand-writing algorithms, forecasts, or extractors is not the bar. Knowing which approach applies, and what breaks it, is the bar. Python, stats, DSA, a semantic layer, and the sports product stay behind that. Docker and AWS stay a lens for reading his specialist’s pipeline, not a second course.

**Near-term success (updated 2026-12-01):** Phase 1 SQL patterns and the dbt grain / relationship / singular tests are largely **strong**. The live lane is:

1. ~~Later-day **source freshness**~~ — strong on 2026-12-06.  
2. Phase 2 queue, one proof a night: the 2026-12-11 standings-grain statement, then incremental `fct_race_results`, one macro in three models, then CI.  
3. Weekly mileage, not a proof: work materialization five-liner + Snowflake rewrite of one strong drill. A blank week does not fail anything.  
4. AI work limited to skills A–F inside those sessions. The agent workflows below stay parked in Phase 4. No Phase 4 build. No new sport. No pit stops or laps until Phase 2 is boring.  
5. No new `STUDY_*` / buy-list expansion until the 2026-12-11 statement is a later-day cold pass.

After Phase 2 is boring: Phase 4 AI infrastructure → Phase 4b content leverage.
---

## Training partner protocol (near-term + long-term)

You asked for a partner, not a vending machine. Here’s the working agreement.

### Near-term (Phase 1 lane — weeks ahead)

| Cadence | What we do |
|---------|------------|
| **Session open** | You say: machine (Dell), mode (teach/pair/ship), and the **one** proof for this block. Link or mention “How learning works here.” |
| **During** | I default teach→pair. I call lean-triggers. We end with something *you* can re-run without me. |
| **Session close** | You (or I, if you ask ship-for-docs) update `STATUS.md`: what ran, cold check pass/fail, one under-the-hood or work-transfer line, next proof. |
| **Weekly review** (15 min) | Three questions only: (1) What can I explain cold? (2) Where did I lean on AI? (3) What’s the single next drill/dbt proof? |

**Near-term partner job:** keep you in the SQL/dbt gym, block scope creep, force retrieval.

### Long-term (after Phase 1 is boring)

| Horizon | Partner focus |
|---------|----------------|
| Phase 2 | dbt depth with proofs (tests that hurt, incremental, CI) — still generation-first |
| Phase 3 | Second sport **narrow** — one fact, three drills; kill architecture tourism |
| Phase 4 / 4b | AI craft + optional public artifact — fact gates before audience |
| Career | Mock “explain this PR to a hiring manager”; map sports work → airline/ops stories |
| Pivot evidence | Portfolio = warehouse you can defend live, not follower counts |

**Long-term partner job:** raise the bar on explanation quality, transfer, and public/professional brand safety — not cheerleading every new idea.

### How to start a learning chat (what “training partner” means)

There is **no special app or CLI called summon**. Two different places:

| Place | What it is | What you do there |
|-------|------------|-------------------|
| **Dell terminal** | Your Ubuntu machine, folder `~/f1-data-engineering` | Run Docker, `psql`, `dbt`, git — the *proofs* |
| **Cursor chat / Cloud Agent** | The AI thread (this kind of conversation), with repo `dmhigdon8/f1-data-engineering` selected | Ask for coaching; paste the starter line so I use teach/pair mode |

**Starter line** = the first message you type into a **new Cursor chat** (IDE Agent, Chat, or cursor.com/agents — same idea). It is not a shell command.

Example — open a new chat on the F1 repo and paste:

```text
Dell · teach mode · training partner · next proof: later-day cold chief pass, state the check without a walkthrough · when I say I'm done, tell me to call session-feedback-loop and do not run it until I name it · after I call it, make me explain the git steps before the push · hold me to the STATUS skill log · read sql/quiz/log.md before assigning the next proof
```

That tells the agent: you’re on the Dell, you want coaching (not “just do it”), what’s in scope this session, and which plan sections to follow. Then you run the actual `psql` / `dbt` commands **in the Dell terminal** (or ask the agent to guide you step-by-step while you type them).

If you skip the starter line, you still get help — but the agent may default to shipping answers instead of training you.


---

## Design principle

One warehouse, many sports — not three disconnected toy projects.  
Dell for **depth of contact** with the stack; Mac stays fluent so work environments don’t feel foreign. Same mental model on both.

```text
APIs / files
   → ingest (Python)
   → raw landing (local JSON + S3)
   → Postgres raw schemas
   → dbt staging → intermediate → marts
   → SQL drills + AI-assisted analysis on marts
```

F1 already proves the path (Jolpica → S3 → Postgres → dbt, `dbt build` 34/34). Everything below **extends that spine** instead of replacing it.

Space Traders stays optional: great for API polling / rate limits / game-state facts, but **not** the main SQL/dbt gym. Sports data has richer join/window/grain problems.

---

## How the skills map to work

| Priority | Skill | Where you practice it | “Done looks like” |
|----------|--------|------------------------|-------------------|
| 1 | SQL | `sql/drills/`, ad-hoc on `marts.*`, interview-style prompts on your own tables | You can answer grain, window, and gap questions without guessing |
| 2 | dbt | `dbt_f1/` → later `dbt_sports/` or multi-project | Incremental models, tests that catch real bugs, docs people could trust |
| 3 | AI infrastructure | Gates, grounded generation, `AI_WORKFLOW.md`, warehouse-tied tooling — **after** 1–2 | You steer AI; outputs are pinned to query results; lean-triggers respected |
| 4 | X / YouTube leverage | Phase 4b only — artifact → fact-gated draft → optional post | Public proof without outsourcing truth; never ahead of 1–3 |
| 5 | DSA | Coursera + LeetCode, light weekly | Patterns stick; doesn’t steal SQL/dbt hours |
| 6 | Ingestion | `ingest/` for F1, then MLB/NFL when 1–2 are boring | Idempotent loads, clear raw contracts |
| — | Systems (portable) | Terminal-first on Dell while doing 1–2 | Portable Unix/container judgment (Mac @ work too) |
| — | Learning hygiene | Retrieval, spacing, generation-first, cold checks | Delayed recall works; fluency-after-AI doesn’t fool you |

---

## Systems literacy — portable first, Dell as the gym

**Why this is here:** GUI-heavy workflows hide the stack. That feels fast until something breaks, scales, or an AI suggestion skips a layer you can’t see. The Dell + terminal is the **practice surface** (direct contact). The skill you keep is **portable** — same reasoning on a work Mac, a cloud VM, or CI.

**Rule:** every systems concept must earn its place by (a) showing up in *this* pipeline, and (b) **carrying to Mac/work** unless it’s a narrow Dell ops detail.

### Portable vs Linux-only (keep the ratio honest)

| Prefer learning (carries to Mac @ work) | Dell/Linux-only (ok when needed, don’t make it the goal) |
|----------------------------------------|----------------------------------------------------------|
| Shell, pipes, env/`PATH`, exit codes | `apt` package names, Ubuntu release quirks |
| Processes & ports (`ps`, who listens where) | Deep `systemd` unit authoring |
| Files, permissions, disk full (`df`, paths) | Desktop/ricing, kernel compiles |
| Docker concepts: image / container / volume / publish port | Docker Engine vs Docker Desktop *install* differences (know they exist; same compose mental model) |
| Client → server (e.g. `psql` → Postgres), connection strings | `usermod`/`newgrp` docker-group one-offs |
| What state survives reboot (volumes, S3, git) | Distro-specific service names beyond “how do I start Docker here?” |

When a Dell fix is Linux-specific, ask: **“What’s the Mac/work analogue of this idea?”** (e.g. `systemctl status docker` → “is the Docker daemon running?” — Desktop whale vs Engine service.)

### Habit (5–15 min, when something is already happening)

After a real step (compose up, dbt build, extract, slow query), ask once:

1. **What process owns this?** (`ps`, `docker compose ps`; on Dell also `systemctl status docker` if the daemon is the question)  
2. **Where does state live?** (named volume vs bind mount vs S3 vs `raw/` on disk)  
3. **What would fail if the machine rebooted / network dropped / disk filled?**  
4. **Would this explanation still work on a Mac at work?** If not, restate it in portable terms.

Optional: one short note in `STATUS.md` or a drill header — “implication I almost missed” / “Mac analogue: …”.

### Map systems → pipeline moments (do these when the work creates them)

| When you’re doing… | Look underneath (portable core) | Judgment you’re training |
|--------------------|---------------------------------|---------------------------|
| `docker compose up` / Postgres healthy | daemon vs container vs volume; host port **5433** vs container **5432**; restart policy | Where data survives; what “the DB is up” actually means (same on Mac Desktop or Linux Engine) |
| `psql` / SQL drills / `EXPLAIN ANALYZE` | client → TCP → server process; query plan vs “SQL looks fine” | Cost, indexes, when the machine (not the query text) is the bottleneck |
| `dbt build` | Python env (`pipx`/`PATH`), profiles, schemas (`staging` views, `marts` tables), materializations as tables/views | Abstractions compile to real objects; misconfig is a *machine* story on any OS |
| Extract → `raw/` → S3 → load | filesystem paths, credentials, network egress, idempotent writes | Durability and trust boundaries (local disk ≠ bucket ≠ warehouse) |
| Resource weirdness (slow, OOM, full disk) | `df -h`, memory pressure, `docker system df` | Capacity thinking before you buy more cloud or add Spark |

### What *not* to do with systems study

- Don’t pause SQL/dbt for a months-long OS curriculum.  
- Don’t dual-boot rabbit holes, kernel compiles, or ricing the desktop.  
- Don’t optimize for **Ubuntu trivia** that won’t help on a work Mac.  
- Don’t treat Mac GUI workflows as equivalent *practice* — use Mac when needed; **prefer Dell terminal for learning sessions** so you still get the direct contact.

**Exit (ongoing):** you can narrate the F1 path in portable systems language: *process → files/volumes → network → Postgres objects → query cost* — and reuse that narration on Mac at work when AI or docs feel thin.

---

## Phase 0 — Lock the F1 foundation (short)

You’re basically here already. Finish the operational debt so learning isn’t blocked by machine/secrets churn.

- [ ] Rotate `f1-pipeline` AWS key; stop sharing one key across machines forever  
- [x] Confirm Dell as primary raw-data **and** systems-practice machine (portable skills; Mac at work stays in scope)  
- [ ] Add `.gitattributes` (`* text=auto`)  
- [ ] One-command bootstrap notes kept truthful for Mac + Dell  
- [ ] Explain Docker + `pgdata` volume + host port 5433 in **portable** terms (daemon running? where does data live? which port on the host?) — works on Mac or Dell 

**Exit:** Fresh clone on Dell → extract → load → `dbt build` green without tribal knowledge — and you can say where each layer’s state lives.

---

## Phase 1 — SQL gym on F1 marts (highest leverage next)

Build a `sql/drills/` folder of **problems against your own warehouse**, not only generic LeetCode SQL.

### Drill themes (write the question + a reference answer)

1. **Grain checks** — “One row per driver-race?” Prove with `COUNT(*)` vs `COUNT(DISTINCT …)`.  
2. **Windows** — season points running total; rank within race; gap to leader.  
3. **Gaps / islands** — streak of podium finishes; races since last DNF.  
4. **Slowly changing truth** — constructor changes; who drove for whom when.  
5. **Anti-joins** — drivers who entered a season but have zero sprint results.  
6. **Performance reading** — `EXPLAIN ANALYZE` on a heavy drill; add an index only if earned.

### Cadence

- **3 SQL drills / week** (45–60 min), committed as `sql/drills/001_….sql` with a short header comment: question, assumed grain, answer query.  
- After each dbt model you add, write **one drill that would have failed** if the model grain were wrong.  
- **On Dell:** run drills via `psql` in the terminal (not a GUI client) so client/server and connection strings stay real.

### Stretch

- Recreate 5 classic interview problems (second highest salary style, sessionization, retention) **using race/driver tables** so muscle memory stays in-domain.  
- Pair drill 6 (performance) with `EXPLAIN ANALYZE` + a one-paragraph note: *was the cost in scan, join, sort, or disk?*

**Exit:** 12+ drills in repo; you can explain grain of `fct_race_results` cold.

---

## Phase 2 — Make dbt do real work (not just `SELECT *` staging)

Current shape: staging is `stg_<endpoint>` (`stg_drivers`, `stg_races`, `stg_results`, `stg_sprint`, `stg_qualifying`, `stg_standings`) plus `stg_constructors` (built from the `results` payload, because constructors are not their own endpoint). Marts are `dim_<singular>` (`dim_driver`, `dim_race`, `dim_constructor`) plus `fct_<event>`. Next skills, in order:

| Step | dbt skill | Concrete F1 task |
|------|-----------|------------------|
| 2a | Sources & freshness | Declare Jolpica-loaded raw tables; freshness warn on stale seasons |
| 2b | Tests that hurt | `unique`, `not_null`, accepted ranges; **relationships** race→driver; custom singular test: points ≥ 0 |
| 2c | Intermediate models | `int_results_with_standings` (windows live here, not in marts) |
| 2d | Incremental | `fct_race_results` incremental on `season` or `race_id` after full refresh baseline |
| 2e | Macros | `finish_position_surrogate`, season filter macro — one macro used in 3+ models |
| 2f | Docs & exposures | `dbt docs generate`; exposure “Driver season dashboard” |
| 2g | Packages | `dbt_utils` (`surrogate_key`, `deduplicate`) — use deliberately, don’t carpet-import |
| 2h | CI | GitHub Action: `dbt parse` + `dbt build` against Docker Postgres on PR |

Schema names are clean: `macros/generate_schema_name.sql` uses the custom schema as written, so models land in `staging` and `marts`.

**Systems hook (Phase 2):** when you add CI and incremental models, explicitly contrast *local Dell Docker Postgres* vs *ephemeral CI Postgres* — same dbt project, different lifetime of state. That’s the abstraction worth owning.

**Exit:** Incremental path works; CI runs dbt on PR; at least one singular test has caught a bad load in practice (force a bad row once on purpose).

---

## Phase 3 — Grow into multi-sport (ingestion + dbt at once)

Same contracts every time. Do **not** invent a new architecture for baseball.

### Suggested order

1. **F1 deepen** — qualifying, driver standings, and `dim_constructor` (20 teams, joined to the facts on `constructor_id`) are in dbt. Tests for those models are not written yet. Next: pit stops and lap times. Both need a round-level extract; the current extractor only templates `{season}`.  
2. **MLB** — start narrow: schedules + game results for one season (e.g. Stats API or a stable open source).  
3. **NFL** — schedules + weekly results; **defer betting odds** until marts + a publishable analytics loop exist (see Dual purpose).

### Repo layout target (evolve toward)

```text
ingest/
  f1/
  mlb/
  nfl/
raw/                    # or sport-prefixed S3 keys
sql/init/               # raw schemas: raw_f1, raw_mlb, raw_nfl
dbt_sports/             # or keep dbt_f1 and add dbt_mlb — decide in 3a
  models/staging/...
  models/marts/...
sql/drills/
```

**Decision 3a (pick once):**
- **A (recommended):** one dbt project `dbt_sports` with `f1__`, `mlb__`, `nfl__` model prefixes and shared macros  
- **B:** separate dbt projects per sport (simpler isolation, more profile/CI duplication)

### Ingestion checklist per new sport

- [ ] Postman (or httpx scratch) understands auth, pagination, rate limits  
- [ ] Extract writes **immutable raw JSON** (date-partitioned keys on S3)  
- [ ] Load is **idempotent** (you already do this for F1)  
- [ ] One dbt source + two staging models + one fact before expanding  

**Exit:** MLB (or NFL) has extract → raw → staging → one fact, plus 3 SQL drills on that fact.

---

## Phase 4 — AI: get mileage without outsourcing thinking

Treat AI as a **force multiplier with verification gates**, not as the source of truth.  
Skills A–F and teach/pair/ship modes live in **How learning works here** — this phase is where you practice them on purpose.

### AI usage coach (dormant until the near-term lane is done)

There is no background monitor. A future session coaches AI usage only when this file is in context. It sees this repo, this chat, and `STATUS.md`. It does not see other apps, other agents, or closed chats unless the artifact or the story lands here.

Until the standings-versus-race-points drill, one cold redo, and one dbt grain test are done, name a trigger in one sentence and stay on that proof. Do not leave the SQL or dbt task to build the skill.

Once that lane is done, call the trigger, teach why, then teach the smallest version:

| Trigger in the work | Call out | Why |
|---------------------|----------|-----|
| The same instructions show up a third time (a prompt, a review checklist, a “how we build a model” routine) | Make a skill: a short file a future agent loads on purpose, instead of pasting the prompt again | The repeated judgment becomes part of the repo. A skill is memory with a job, not a longer chat. |
| Two agents do the same task, or one agent both writes and approves | Split the roles. One produces. A second only checks against a written rubric (grain, tests, “would I bet my name on this number?”) and does not rewrite | A second model is useful when its job is narrower than the first. Asking two models the same open question is two drafts, not a check. |
| You accept an answer you cannot restate | Skills C and E, already in force | A checker framework on top of an answer you cannot explain checks the wrong thing. |

Log taken or skipped triggers in `STATUS.md` so the next chat does not rediscover them. The exit artifact for this phase is still `AI_WORKFLOW.md`: the prompts you reuse, the gates you refuse to skip, and which of those became a skill or a checker role.

### Agent workflows (parked until this phase opens)

Added 2026-12-11. These are the workflows to be able to run. A blog word is useful when it maps onto one of them in a sentence. Collecting the word is not the skill. This is not a framework to install, and it is not the git worktree loop from 2026-11-08.

1. **Bound the run before it starts.** Write the goal, the files and tools the agent may touch, what done means, and the condition that stops it. If one of those is missing, the agent invents it and the work drifts. People call that bound a harness. This chat plus a skill file is one he already uses.
2. **Separate decide, do, and check.** He states the approach. The agent edits. The check uses a written rubric and does not rewrite the work. A result he cannot restate has not been checked. A longer reasoning trace does not replace that check. Skills A and C are this workflow now.
3. **Give the smallest context that contains the decision.** The error, the file, and a few rows. Extra history and extra files make the agent answer a different question. Skill B is this workflow now.
4. **Put a person on the irreversible step.** Commit, push, merge, publish, delete, or spend. The agent proposes the diff. He accepts it. The git recital before a push is this workflow now.
5. **Turn a repeated judgment into a file.** The third time the same instructions show up, write a skill. A one-off stays a prompt. A second agent earns its place only when its job is narrower than the first: one produces, one checks. Asking two models the same open question is two drafts.
6. **Stop.** Repeat observe, act, and check only until the stop condition hits: the test passes, he can restate the change, or a named failure. "Keep going until it looks good" is the failure mode. `session-feedback-loop` is one loop with a stop, and he starts it by naming it.

**Vocabulary.** When a new word shows up (tool use, context window, system prompt, skill, rubric, evaluator, trace, graph, guardrail, human-in-the-loop, or the four above), he says which workflow it names. If he cannot, that word is the gap. The word does not get its own card or its own week.

The proof, once Phase 4 is open, is one warehouse task written up in `AI_WORKFLOW.md`: the bound he set, the run inside it, and one suggestion he rejected because it failed the check. No new study file before the 2026-12-11 standings statement is a later-day cold pass.

### Weekly AI practice (tied to this repo)

| Use | Do this | Verification gate |
|-----|---------|-------------------|
| Draft dbt models | “Here’s source YAML + 3 raw rows; draft `stg_…`” — **after** you state grain | You rewrite grain + tests before merge |
| Explain plans | Paste `EXPLAIN ANALYZE` + ask for indexed approach | Re-run explain; keep only measured wins |
| SQL drills | Attempt first; then ask for *alternate* solutions (window vs group) | You can teach both approaches cold later |
| Debugging | Paste dbt error + model + `_schema.yml`; your one-sentence hypothesis first | You can state root cause without the model rewriting itself |
| Docs | Generate model descriptions | You trim hallucinations; no invented columns |
| Systems check | “Explain what Docker/Postgres did here” | You reject answers you can’t restate with `ps`/`docker`/`df` evidence |
| Anti-capture drill | Once/week: ask AI for help, then close the chat and redo from memory | Cold redo works within ~10 minutes |

### Small applied AI projects (pick after Phase 2; order matters)

1. **Warehouse Q&A** — RAG over `dbt docs` / schema YAML so you can ask “grain of fct_race_results?”  
2. **Narrative generator (career + content bridge)** — given a **pinned** race/season fact row set from SQL, draft a short analysis post or voice-over outline; you score factual errors before anything public  
3. **Anomaly assistant** — flag odd pit/points outliers; you label true/false positives  

### Phase 4b — Publishable loop (optional side-hustle swing; after 4.2 works cold)

Only once you can produce a narrative that survives your own fact-check:

| Step | What | Career skill it proves |
|------|------|------------------------|
| 4b.1 | Recurring “artifact”: one SQL view or dbt exposure that answers a sharp sports question weekly | Productizing analytics, not one-off notebooks |
| 4b.2 | Script: pull artifact → LLM draft with **numbers injected as data**, not remembered | Grounded generation / anti-hallucination pattern (same idea as ops reporting) |
| 4b.3 | Human gate checklist (grain, sample rows, “would I bet my name on this number?”) | Stakeholder trust; brand safety |
| 4b.4 | Optional: post to X via API **after** gate passes; later: YouTube from the same artifact | Distribution automation — last mile, not the foundation |

**Reasonable?** Yes — as a late applied AI + ingestion story. **Consistent with core goals?** Yes — if X/YouTube never outranks SQL/dbt depth. Skipping to “ingest → LLM → tweet” first would optimize for content theater and under-train the skills that make a pivot credible.

Avoid jumping into “predict the championship” ML or tip-generation until SQL/dbt grain is boringly solid — otherwise you’ll debug features (and public takes) that were wrong upstream.

**Exit:** A short `AI_WORKFLOW.md` in this repo listing prompts you reuse + gates you refuse to skip. If 4b is active: one example weekly artifact + draft that you actually fact-checked (posted or not).

---

## Phase 5 — DSA in Python (parallel track, lighter weekly load)

Keep this **separate from the warehouse** so you don’t muddy “pipeline code” with contest patterns — then deliberately reconnect.

### Cadence

- **Coursera Algorithmic Toolbox** — finish modules in order (already started in Coursera repo).  
- **LeetCode** — 3 problems/week, tag by pattern (two pointers, sliding window, hash map, stack, BFS/DFS, heap, binary search).  
- **Bridge note** (5 lines in the LeetCode README): where this pattern appears in data eng (e.g. sliding window → time-series features; heap → top-k lap times; graph BFS → team influence / schedule graphs).

### Sports-flavored applied DSA (optional monthly)

- Parse a season schedule into a graph; shortest path between venues (NFL travel toy).  
- Streaming median of lap times (two heaps).  
- Compress race event sequences (run-length / stack).

**Exit:** Consistent weekly streak; you can explain 8 core patterns without looking them up.

---

## Suggested weekly rhythm (sustainable)

Assuming ~6–8 focused hours/week, **default on the Dell terminal:**

| Block | Time | Focus |
|-------|------|--------|
| Mon/Tue | 1.5h | SQL drill on warehouse (`psql` on Dell) — **attempt before opening answer** |
| Wed | 1.5h | dbt feature (test, incremental, macro, or CI) — teach/pair default |
| Thu | 1h | Ingestion ticket **or** systems hook (whichever the work surfaces) |
| Fri | 1h | AI-assisted review + **one anti-capture / cold retrieval** (no answer file) |
| Weekend | 1–1.5h | DSA (Coursera or LeetCode) — interleaved patterns when possible |

Protect SQL + dbt as first-class **in the near-term lane**; systems / AI craft / DSA only ride along if the primary lane is green that week. After Phase 1 is boring, reopen the fuller rhythm.

---

## 90-day milestone sketch (no calendar promises — capability targets)

**By ~30 days of steady work**
- `sql/drills/` has ≥12 F1 problems with answers  
- dbt: intermediate model + stronger tests + docs generated  
- AWS key rotated; Dell workflow boring  
- You can explain Docker volume vs `raw/` vs S3 without looking it up  
- At least 3 **cold retrievals** logged (grain or prior drill approach without AI)  

**By ~60 days**
- At least one incremental model in production path  
- CI runs `dbt build` on PRs (and you can say how CI’s Postgres differs from Dell’s)  
- Second sport skeleton (MLB recommended): extract + raw + 1 fact  
- You can name teach vs pair vs ship and have used lean-trigger pushback at least once on purpose  

**By ~90 days**
- Multi-sport mart you can query for “compare competitive balance” style SQL  
- `AI_WORKFLOW.md` + one small applied experiment (narrative-from-SQL preferred over tip bots)  
- DSA: Algorithmic Toolbox meaningfully advanced; LeetCode pattern coverage documented  
- Comfortable debugging a novel failure by *inspecting the machine* before asking AI  
- Optional: first **fact-gated** draft post from a warehouse artifact (public or private) — Phase 4b.1–4b.3, posting API still optional  
- AI skill: you catch yourself leaning and ask for proof-mode without being reminded every time  

---

## What not to do (keeps this learnable)

- Don’t stand up Kafka/Spark until Postgres + dbt + SQL drills feel easy.  
- Don’t add baseball *and* NFL in the same week.  
- Don’t let Space Traders or a new repo steal the dbt muscle — optional side quest only.  
- Don’t accept AI-generated models without stating grain + writing a test.  
- Don’t turn the Dell into a second curriculum that crowds out SQL/dbt — systems study is the *lens*, not the main event.  
- Don’t optimize for Linux-only trivia that won’t transfer to a work Mac.  
- Don’t hide from the terminal with GUIs when you’re on a learning block.  
- Don’t build “ingest → LLM → auto-tweet” before drills + tests make the numbers trustworthy.  
- Don’t let betting-tip / odds products hijack the roadmap — analytics credibility first; hobby betting stays personal.  
- Don’t prioritize audience metrics over skill depth; the pivot story is *the warehouse you can explain*, not follower count.  
- Don’t treat “AI explained it and I nodded” as learning — require retrieval or a proof.  
- Don’t punish agents for teach-mode pushback; if you want ship mode, say so explicitly.

---

## Immediate next actions (start here)

**Current warehouse add:** qualifying (`staging.stg_qualifying`, `marts.fct_qualifying_results`), driver standings (`staging.stg_standings`, `marts.fct_driver_standings`, 268 rows), and constructors (`staging.stg_constructors`, `marts.dim_constructor`, 20 rows). Drill 010 (2024 constructor race points) is in [pull request #11](https://github.com/dmhigdon8/f1-data-engineering/pull/11). Tests for the new models are still deferred. Pit stops, lap times, and a new sport stay parked.

**Near-term lane (2026-12-11):** freshness is strong. Next proof is the standings-grain statement, file closed. Weekly five-liner and Snowflake rewrite are mileage. AI = skills A–F only. Agent workflows stay parked in Phase 4. No Phase 4 build, new sport, or new STUDY file until that statement is a cold pass.

1. ~~Drills 001–009 and the singular duplicate-driver-race test~~ — done.  
2. ~~Drill 010, constructor points join~~ — done.  
3. ~~**Chief pass** / agent loop~~ — done 2026-11-11.  
4. ~~dbt grain / relationship / singular~~ — strong.  
5. **Next Dell proof:** later-day source freshness. YAML may be open. Say what `loaded_at_field` and `warn_after` compare, and what the newest `fetched_at` will do. Then Phase 2: intermediate → incremental → macro → CI.  
6. **Weekly required:** work materialization five-liner + Snowflake rewrite of one strong drill — log both in `STATUS.md`.  
7. Book / architecture: [`LEARNING_LIBRARY.md`](LEARNING_LIBRARY.md), [`STUDY_ARCHITECTURE.md`](STUDY_ARCHITECTURE.md) (≤2h; MMA grain OK; freeze new STUDY/buy-list).  
8. Phone: [`sql/quiz/BOT.md`](sql/quiz/BOT.md). Open misses first (`rebase` still open); after that miss clears, bias spaced returns to SQL/dbt. Grade only what the card asked.  
9. **Git wrap-up:** he names `session-feedback-loop`. Do not run it for him. Then he explains push / PR before the command. See the 2026-11-08 decision.

You’re on the **Dell XPS (Ubuntu)**. Prefer that machine for learning sessions; Mac remains the backup.
