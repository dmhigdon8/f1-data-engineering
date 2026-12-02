# Architecture & modeling literacy

Author practice notes. Protects the SQL/dbt gym; this file is the thin parallel track for warehouse concepts, data modeling camps, Snowflake context, visuals, and a 10-hour study rhythm.

**Owner:** Daniel Higdon  
**Use with:** [`LEARNING_PLAN.md`](LEARNING_PLAN.md), [`LEARNING_LIBRARY.md`](LEARNING_LIBRARY.md), [`STATUS.md`](STATUS.md), [`sql/quiz/`](sql/quiz/)  
**Rule:** One Dell proof a night still wins. This track fills the other hours. It does not invent a second syllabus that replaces retrieval.

---

## Verdict (research summary)

**Yes, add some of this — but not as a phone-quiz dump.**

Joe Reis’s Mixed Model Arts (and the earlier *Fundamentals of Data Engineering* with Matt Housley) match what you already built: grain, facts/dims, raw JSON → staging → marts, then later AI consumers. The mistake would be surveying every camp (document, graph, feature, vectors, semantic) before freshness, incremental dbt, and cold SQL stay boring.

| Put in the gym / quiz soon | Read for literacy now | Park until Phase 4 / AI lane |
|----------------------------|------------------------|------------------------------|
| Grain, identity, time (you already practice) | Warehouse vs lake vs mart vs lakehouse | Feature stores as a product |
| Fact vs dimension vs staging | Relational vs dimensional *intent* | Graph modeling depth |
| Your F1 path mapped to those words | Snowflake as warehouse *plus* lakehouse features | Vector indexes / ANN recipes |
| Merge vs rebase **with a graph** on miss | Semantic layer as “shared meaning,” not a tool | Ontology / knowledge-graph builds |

**Foundational order (build upward):**

```text
1. Building blocks     entity · attribute · relationship · grain · identity · time · meaning
2. Data forms          tabular → semi-structured (JSON) → unstructured → embeddings (name only)
3. Analytics modeling  dimensional facts/dims (your current camp) ← primary specialty
4. Architecture boxes  warehouse · lake · mart · lakehouse · where Snowflake sits
5. Other camps lite    relational OLTP · document (access patterns) · semantic metrics
6. Machine consumers   features · vectors · graphs  (after trustworthy marts)
```

Reis’s point: camps stack; they do not replace each other. Go deep in **analytics / dimensional** (your gym). Get *competent literacy* in the rest so you can talk across teams and not confuse “where I query” with “what the data is.”

### Locked answers (2026-12-01)

| Question | Answer |
|----------|--------|
| 10h budget | **Includes** Dell proof + phone quiz. Architecture ≤2h inside that 10. |
| Work role | Mostly **queries** Snowflake, but many business transforms are already materializations he built — train the **model-owner** mindset even before formal ownership of the warehouse. |
| Architecture start | **Both:** 30-min F1 stack map *and* Mixed Model Arts grain chapters in the same week (not one or the other). |
| Architecture quiz cards | Write into `card.md` **only after a cold explain fails** — not after Week 1 by default. |

---

## Plain answers: warehouse, lake, mart, lakehouse, Snowflake

### Data warehouse

A **warehouse** is an analytics store: cleaned, integrated, structured for questions (reporting, SQL, BI). Goal historically: stop hammering production OLTP systems. Your Docker Postgres + dbt `staging` / `marts` *is* a small warehouse even though it is not Snowflake.

### Data lake

A **lake** is cheap object storage for raw and semi-structured/unstructured files (S3, GCS, ADLS) with schema often applied later. Your `raw/` JSON + S3 bucket is a **raw lake zone**. Lakes alone are easy to turn into swamps if nobody models grain or contracts.

### Data mart

A **mart** is a *narrower* analytics slice — usually one subject or team — often dimensional (facts + dims). In dbt language, `marts.fct_race_results` and friends *are* marts. “Warehouse” is the whole analytical platform; “mart” is the serving shape for a domain. People say both; the discrimination that matters: **enterprise breadth vs subject-focused serving**.

### Data lakehouse

A **lakehouse** keeps lake-style object storage (often open table formats like Iceberg/Delta/Hudi) *and* adds warehouse-like table semantics: ACID, governance, SQL performance. Marketing overlaps with “warehouse.” The useful idea: **one place for open files + governed tables**, not “lake vs warehouse forever.”

### Where Snowflake sits

At work you experience Snowflake as “the place I query.” Under the hood it is primarily a **cloud data warehouse** (storage separated from compute warehouses, micro-partitions, managed tables). It has also grown **lakehouse** capabilities (Iceberg tables on external object storage, catalogs, unstructured support). So:

| Phrase | Useful meaning for you |
|--------|-------------------------|
| “I query Snowflake” | You are in the **serving / analytics** layer |
| “Is Snowflake a warehouse?” | **Yes** as the default mental model |
| “Is it a lakehouse?” | **It can host lakehouse patterns**; Iceberg/external storage is the lake-facing path |
| “Is it a data lake?” | **Not by itself** — the lake is usually the object store; Snowflake may sit on or beside it |

Your home stack maps cleanly:

```text
Jolpica API
  → raw JSON + S3          ≈ lake / raw zone
  → raw.jolpica_payloads   ≈ landing table
  → staging.stg_*          ≈ cleaned, still source-shaped
  → marts.dim_* / fct_*    ≈ dimensional marts (analytics camp)
  → sql/drills             ≈ consumer queries (you)
```

At work, comparable layers live *inside* Snowflake. Same ideas; different host.

### Work transfer: query user → model owner

You already materialize transforms to answer business questions. That is modeling — often without calling it that. The upgrade is not “get permission to own Snowflake.” It is **owning the judgments** a model owner would make before and after the `CREATE TABLE AS`:

| Before you materialize | After it exists |
|------------------------|-----------------|
| What is the **grain** of one row? | Would `unique` / `not_null` on the grain key fail? |
| What **keys** join to trusted dims/facts? | Does a retry or a late reload **duplicate**? |
| Is this a **staging** cleanse or a **mart** answer? | Can you say the business question in one sentence the table answers? |
| What would make the number **wrong** tomorrow? | Snowflake dialect vs the Postgres drill — same idea, named difference |

Practice that on F1 first (Dell proofs already do). Once a week, pick one work materialization and write five lines: grain, keys, staging-vs-mart, failure mode, test that would catch it. That is the bridge from “I query Snowflake” to “I approach this like I own the model.”

---

## Modeling camps (Reis) — what each is for

| Camp | Optimizes for | Blind spot | Your contact |
|------|---------------|------------|--------------|
| **Relational** | Write integrity, keys, normal forms | Painful analytics joins; weak on JSON/vectors | Source systems; light literacy only |
| **Analytics / dimensional** | Fast analytical reads; grain; facts/dims | Streams, graphs, ML features | **Primary** — F1 marts + drills |
| **Application / document** | App read patterns; nested JSON | Downstream chaos | Jolpica payloads; ingest contracts |
| **ML / AI** | Features, embeddings, point-in-time training | Grain & entity resolution leaks | Phase 4 — after marts trusted |
| **Knowledge / semantic** | Shared meaning of terms | Ignoring messy physical data | Semantic layer later; metrics definitions |

**Vectors’ role (one paragraph):** An embedding is a list of numbers that places “similar” items near each other for search or models. Vectors do not replace grain or keys; they are another *representation* of an entity (driver, race note, document). Useful when the consumer is similarity search or an LLM/RAG path — not when the question is “points by constructor in 2024.”

---

## What belongs in the phone quiz

Bank growth stays tight (`sql/quiz/BOT.md`): missing concepts and contrast cards only — not syllabus coverage.

**Do not add now:** a card per modeling camp, vector math, graph traversals, feature-store APIs.

**Add only after a cold explain fails** (or he explicitly asks). Reading pass alone does not write cards. Proposed ids (not yet in `card.md`):

| Proposed id | Discrimination |
|-------------|----------------|
| `warehouse-vs-lake` | Structured analytics store vs object raw zone |
| `mart-is-a-subject-slice` | Mart = narrow serving; warehouse = broader platform |
| `lakehouse-adds-table-semantics` | Lake files + warehouse controls/SQL |
| `snowflake-is-warehouse-first` | Default mental model; lakehouse features are additive |
| `staging-vs-marts-intent` | Source-shaped clean vs analytics grain (ties to dbt) |
| `materialize-owns-grain` | A work CTAS/table answers one grain; name the key and the fail |

**Visual coaching (approved):** for graph-shaped misses (rebase vs merge, fetch bookmarks, worktree folders), the quiz key may include an ASCII commit graph in `correction`, and teach-after-miss may redraw it. Phone still grades from required ideas first; the picture is for solidifying after the grade.

---

## 10-hour week curriculum (template)

**Budget:** ~10 focused hours **including** Dell proof + phone quiz (confirmed 2026-12-01). Architecture is inside that envelope, not on top. Adjust days; keep the **caps**.

### Caps (non-negotiable)

1. **One Dell proof / night** when you have a Dell session — freshness (shaky) until strong, then Phase 2 queue. Clear freshness before new plan/architecture file work.  
2. **Phone quiz 2–3 cards** most days you study — open misses first (`rebase-replays-your-commits` while open). After that miss is gone, bias spaced returns to SQL/dbt over git.  
3. **No new sport / pit stops / semantic product build** in the coaching gym.  
4. **Architecture reading ≤ 2h/week** until freshness is strong (part of the 10, not extra). MMA grain OK inside this slot.  
5. Books do not jump the SQL/dbt queue; they ride beside it.  
6. Architecture phone cards only after a **cold explain fails**.  
7. **Weekly required:** work materialization five-liner logged in `STATUS.md`.  
8. **Weekly required mileage:** one Snowflake rewrite of a strong drill.  
9. **Freeze** new `STUDY_*` files and buy-list expansion until freshness is strong and one Phase 2 proof exists.

### Weekly blocks (~10h)

| Block | Hours | What |
|-------|------:|------|
| A · Dell proof + grade | 1.5–2 | STATUS path: later-day freshness, then Phase 2 |
| B · Phone retrieval | 1–1.5 | Open misses first; then SQL/dbt-biased spaced returns |
| C · SQL mileage | 2.5–3 | **Required weekly:** Snowflake rewrite of a strong drill; else new drill / EXPLAIN |
| D · dbt depth | 1.5–2 | After freshness strong: intermediate → incremental → macro → CI |
| E · Architecture literacy | 1.5–2 | Week 1: F1 stack map **and** MMA grain start; then warehouse/lake/mart (no new STUDY files) |
| F · Work transfer | 0.5–1 | **Required weekly:** five lines on one work materialization → `STATUS.md` |

### Example calendar (Mon start — swap freely)

| Day | ~Time | Focus |
|-----|------:|-------|
| Mon | 1.5h | **A** Dell proof (freshness cold). Close with git steps if pushing. |
| Tue | 1.5h | **B** phone (rebase + one other due) + **E** 30–45m **F1 path map** (label lake / landing / staging / mart) |
| Wed | 1.5h | **C** Snowflake-dialect rewrite of a strong drill |
| Thu | 1.5h | **D** dbt (or second freshness proof if still shaky) |
| Fri | 1h | **B** phone spaced returns + **F** five-line note on one work materialization |
| Sat | 2h | **E** Mixed Model Arts grain / identity / time on `fct_race_results` (same week as the F1 map) |
| Sun | 1h | **C** light SQL or cold grain narration without opening answers |

If a week is only 6–8h, cut **E** first, then Saturday depth — never cut **A**, **F**, the weekly Snowflake rewrite, or open phone misses.

### 4-week arc (capability, not calendar promises)

| Week | Architecture outcome | Gym outcome |
|------|----------------------|-------------|
| 1 | F1 stack map **and** MMA grain chapters started; say warehouse/lake/mart/lakehouse/Snowflake cold | Freshness later-day cold → strong |
| 2 | One MMA exercise on `fct_race_results`; one work materialization five-liner | Start Phase 2c intermediate *or* keep mileage if shaky |
| 3 | FDE-style storage: why separate compute/storage matters (Snowflake warehouses) | Incremental path or relationship/singular mileage |
| 4 | Add architecture phone cards **only if** a cold explain of week-1 ideas still fails | CI / macro proof when ready |

---

## Resources (owned first, then buy / free)

### Start with what you own

| Resource | Use |
|----------|-----|
| Joe Reis, *Mixed Model Arts* | **Grain / identity / time chapters now** (dbt grain test is already strong). Exercises against F1 marts. |
| Joe Reis Substack [*Practical Data Modeling*](https://practicaldatamodeling.substack.com/) | Five camps; Mixed Model Arts posts — literacy, not a course binge |
| *Modern Data Architectures with Python* (Lipp) | Later, Phase 3 ingestion — warehouses/lakes in Python context |
| This repo README + `dbt_f1/models` | Physical proof of staging vs marts |

### Buy when the timing matches (from `LEARNING_LIBRARY.md`)

| When | Book |
|------|------|
| After next coached islands/SQL gap you care about | *Practical SQL*, 2nd ed. (DeBarros) — ch. 7, 9, 13 |
| When Phase 2 deepens | *Analytics Engineering with SQL and dbt* (Machado & Russa) |
| After MMA grain chapters, if architecture still foggy | Reis & Housley, *Fundamentals of Data Engineering* — lifecycle + storage chapters (warehouse/lake/lakehouse) |
| Do **not** buy same month as Machado | Full Kimball *Toolkit* — MMA + your marts cover the near-term need |

### Free / low-cost supplements

| Type | Recommendation |
|------|----------------|
| Docs | [Snowflake key concepts](https://docs.snowflake.com/en/user-guide/intro-key-concepts) — storage vs compute; table types |
| Docs | dbt docs on sources, freshness, incremental — you already touch these |
| Substack | Practical Data Modeling (Reis); optionally [dbt Developer Blog](https://docs.getdbt.com/blog) for analytics engineering patterns |
| YouTube | Search: “Joe Reis data modeling”, “Fundamentals of Data Engineering book”, “Kimball dimensional modeling explained”, “Snowflake architecture storage compute” — prefer *one* clear architecture talk over bingeing |
| Practice | Narrate your F1 pipeline out loud as lake → warehouse → mart; write the Snowflake analogue in one paragraph |

### What not to start yet

- Deep Iceberg internals, Spark, Kafka, or “build a feature store”  
- Betting / tip ML  
- A second warehouse product for learning architecture  

---

## Prompt: share with a Grok (or other) bot to find more resources

Copy everything in the fence below into another bot when you want it to **search and recommend** supplements. It is framed so the bot does not invent a competing curriculum.

```text
You are a research assistant finding learning resources for Daniel, a working data professional.

Goals (priority order — do not invert):
1) Stronger SQL problem-solving and dbt on a dimensional warehouse
2) Clear mental model of data warehouse vs data lake vs data mart vs data lakehouse, and where Snowflake fits
3) Foundational data modeling literacy (Joe Reis Mixed Model Arts / analytics camp first), not a survey course
4) Later: AI infrastructure on trusted data (semantic meaning, then features/vectors) — do not front-load

Constraints:
- ~10 hours/week including Dell proof + phone quiz (architecture ≤2h inside that)
- He already has a practice gym: Postgres + dbt F1 marts, phone retrieval quiz, one graded proof per Dell session
- At work he mostly queries Snowflake but materializes many of his own transforms; resources should reinforce model-owner judgment (grain, keys, tests), not only “how to SELECT”
- Do NOT recommend replacing drills with a long video course
- Prefer: short chapters, Substack essays, official docs, one YouTube explainer per topic
- He already owns Mixed Model Arts (Reis). He does not yet own Fundamentals of Data Engineering or Kimball Toolkit
- Company uses Snowflake; home gym is Postgres + dbt
- Quiz cards for architecture only after a cold explain fails — do not build a flashcard curriculum

Task:
1) Suggest 8–12 concrete resources (title, link if public, why it fits, estimated minutes)
2) Group them into: (A) warehouse/lake/mart/lakehouse/Snowflake, (B) dimensional/grain modeling, (C) optional later semantic/vectors
3) Mark anything that would steal time from SQL/dbt as "park"
4) Do not invent book chapter text; cite publicly described scope only
5) End with a 2-week reading order that leaves ≥6h/week for hands-on SQL/dbt

Output as a markdown table plus a short reading order.
```

---

## Visuals when you miss (coaching contract)

Graph-shaped ideas (git history, pipeline layers, star schemas) stick better with a picture **after** retrieval fails — not instead of retrieval.

| Situation | What the coach should do |
|-----------|---------------------------|
| Phone miss on rebase/merge/worktree | Grade first; on teach-once or in `correction`, show ASCII commit graph |
| Dell miss on warehouse vs lake | Draw his F1 path with labels lake / landing / staging / mart |
| Fact vs dim confusion | One star: `fct_race_results` in the middle, dims around it |
| Snowflake “what is this?” | Three boxes: cloud storage · compute warehouse · catalog/governance |

ASCII is enough on phone. On Dell, mermaid or a quick sketch in chat is fine. Do not replace the required verbal discrimination with “look at the picture.”

Example already used for rebase vs merge (also in `sql/quiz/key.md`):

```text
merge (two parents, old commits stay):

  main:    A---B---C
                \
  working:       D---E---M
                         ^ merge commit, parents E and C

rebase (replay as new commits, working moves):

  main:    A---B---C
                    \
  working:           D'---E'
```

---

## Decision log

- **2026-12-01:** Architecture literacy approved as a thin parallel track. Phone bank does **not** get a modeling syllabus dump. Mixed Model Arts grain chapters unlock now (dbt grain test already strong). Visuals approved for graph-shaped quiz repairs. Full curriculum binge still rejected; this file is the map.
- **2026-12-01 (answers):** 10h includes Dell + phone. Work stance = model-owner judgments on materializations he already builds. Start with **both** F1 stack map and MMA grain in week 1. Architecture quiz cards only after a cold explain fails.
- **2026-12-01 (plan tighten):** Freshness cold before more map. Weekly required: work five-liner + Snowflake rewrite. Phone SQL/dbt bias after rebase open miss clears. Freeze new STUDY/buy-list until freshness strong + one Phase 2 proof.
