# F1 Project — Session Status

Author practice notes. The project and stack are in [README.md](README.md).

**Last session:** November 1, 2026. The learning-plan section below is the current position. The September notes further down are history.
**Owner:** Daniel Higdon — now working across two machines:
  - **Mac:** macOS 26.6.2, Intel Mac (T2), path `~/Desktop/Projects/f1-data-engineering`
  - **Dell:** Dell XPS 14 (2026) Ubuntu Developer Edition, Core Ultra X7 358H, 64GB RAM, 1TB SSD, Ubuntu 24.04.5 LTS, path `~/f1-data-engineering`
**Repo:** https://github.com/dmhigdon8/f1-data-engineering (private)

---

## Learning plan

Sports-centered roadmap with confirmed stack **SQL + dbt → AI infrastructure → X/YouTube**, portable systems literacy on Dell, and a learn-with-AI / training-partner contract:

- Full plan: [`LEARNING_PLAN.md`](LEARNING_PLAN.md)
- Phase 1 SQL drills: [`sql/drills/`](sql/drills/)

**Primary machine for learning:** Dell XPS 14 Ubuntu (`~/f1-data-engineering`) — terminal-first. Portable skills for Mac at work.

**How to start a learning session:**
1. On the **Dell**, terminal → `cd ~/f1-data-engineering` (run commands here).
2. In **Cursor**, open a new chat/agent on repo `dmhigdon8/f1-data-engineering`.
3. Paste this as your **first message** (not a shell command):

```text
Dell · teach mode · training partner · next proof: intermediate model, state the full question before I answer · 2026-12-06 freshness passed the question that was asked · a fact that would fail has to be in the question before I answer · pit stops stay parked · when I wrap up, run the session-feedback-loop skill, then make me explain the git steps before the push · hold me to the STATUS skill log · read sql/quiz/log.md before assigning the next proof · a phone pass does not change it · a phone miss changes it only when that card is the shaky pattern, or when nothing is shaky
```

**AI / learning contract:** default **teach → pair**; ship only when named. Lean without an attempt → push for a proof.

**Plan status (2026-10-28):** stack stays SQL+dbt → AI infra → X/YouTube. More technical screens are the job, so SQL stays first. Next dbt proof is one grain test. AI practice now is skills A–F inside drill sessions, not a Phase 4 build.

**Qualifying fact (2026-10-06):** `stg_qualifying` and `fct_qualifying_results` (5,089 rows). No dbt tests yet. SQL drills can join it to `fct_race_results` on `result_key`.

**Driver standings (2026-10-07):** `stg_standings` and `fct_driver_standings` (268 rows, one championship snapshot per season). Staging models are named `stg_<endpoint>`; marts stay `dim_<singular>` and `fct_<event>`.

**Constructor dimension (2026-10-07):** `stg_constructors` and `dim_constructor` (20 rows). Built from the constructor object nested in the `results` payload, not a separate endpoint. Join facts on `constructor_id`. Next feed is pit stops and lap times, and both require the extractor to loop rounds.

**Schemas (2026-10-07):** `macros/generate_schema_name.sql` uses the folder schema as written, so views are in `staging` and tables are in `marts`.


**In progress (Phase 1):** The dbt grain test is strong. On 2026-11-08 he wrote `unique` and `not_null` on `dim_constructor.constructor_id` and `dbt build` was PASS=3, 20 rows. A missing `r` in the column name was named and is not a concept miss. The 2026-11-08 review of `dim_constructor` is a first pass and stays shaky until a later-day review of another model. He had the grain, the reload outcome, the name change on the next build, and `unique`. The raw reason for a clean reload is `ON CONFLICT (endpoint, season) DO UPDATE`. The 2026-11-11 agent loop was a cold pass and is strong. He stated the check, the agent wrote `024` on `agent-check`, and he merged that branch into `working`. The 2026-11-15 relationship test is a later-day cold pass and is strong. The 2026-11-16 singular test is a later-day cold pass and is strong. The 2026-12-06 source freshness answer passed the question that was asked: `loaded_at_field` looks at `fetched_at`, and it warns after that field is 1 day old. Source freshness is strong. Next proof is the intermediate model. The full question, including every fact that would fail, is stated before he answers. When he says he is wrapping up, committing, or pushing, run the `session-feedback-loop` skill first, then he explains the branch, the push command, what GitHub updates, and the `gh pr create` command that opens the pull request. Then ask one worktree question. Do not supply the command first. `git push origin main` while the commit is on `working` does not get run.

**Path:** Next proof is a later-day cold rebuild of `int_results_with_standings`. It was coached on 2026-12-06, so strong waits. The question is the whole grade. `fct_driver_standings` is one row per driver per season, 268 rows, one round number per season. `fct_race_results` is one row per driver per race, 5105 rows. The output stays one row per driver per race. Join on `season` and `driver_id`. A join that also requires `round_num` fails, because the standings round is the snapshot round and would drop the other races. Both tables have `points`, so race points and standings points keep different names. Standings points, wins, and championship position come across. A higher row count than `fct_race_results` fails. A lower count means he names the missing side before calling it done. Any window sits in this model. `fct_race_results` gains no window. `dbt build --select int_results_with_standings` finishes with no error. He names the Snowflake difference, or "none." Source freshness is strong. After this rebuild: incremental `fct_race_results`, then one macro in three models, then CI. Strong: grain, windows, anti-join, islands, season rank, fact-to-dimension, two facts, standings versus race points, agent loop, dbt grain test, review a model and its load, relationship test, singular test, source freshness. Parked: pit stops, laps, new sport. herdr is out. Worktrees stay. One Dell proof a night. Weekly required (log here): work materialization five-liner; Snowflake rewrite of one strong drill. Phone: open misses first (`rebase` still open); after that miss clears, bias spaced returns to SQL/dbt over git. Freeze new `STUDY_*` / buy-list until this intermediate rebuild is strong. Architecture ≤2h: F1 stack map + MMA grain only inside that slot. Sports build stays a separate ship-mode Project on `cbb-data`. Two-lanes rule holds. A fact that would fail has to be in the question before he answers. History is the grade trail.

**Weekly transfer (required):** _none logged yet for the week of 2026-12-01 — five lines: grain, keys, staging-vs-mart, fail mode, test._

**Weekly Snowflake rewrite (required mileage):** _none logged yet for the week of 2026-12-01._

**Skill log (update after every grade).** Verdicts: `strong` (correct cold redo on a later day), `shaky` (passed, nit repeated or not yet redone cold), `untested`. No numeric score. Next proof targets the shakiest screen pattern, then the syllabus. Rewrite the path line when the next proof changes. Append one line to the grade trail. Do not erase older lines. Phone quizzes in `sql/quiz/log.md` are retrieval notes. A bot `pass` does not move a row in this table.

| Pattern | Verdict | Evidence | Nit still open |
|---------|---------|----------|----------------|
| Grain | strong | 001 redo, 005 cold | — |
| Windows / gap to leader | strong | 017 cold 2026-10-31, 20 rows, gaps correct | — |
| Anti-join | strong | 014 cold 2026-10-30, 7 rows, `race_name` included | — |
| Islands | strong | 015 cold 2026-10-31, 4 rows. Round span matched `count(*)`. | — |
| Season rank | strong | 019 cold 2026-11-01, 22 rows. Leclerc and Perez share rank 2 | — |
| Join a fact to a dimension | strong | 020 cold 2026-11-01, 22 rows. Inner join, no `GROUP BY` | — |
| Join two facts | strong | 021 cold 2026-11-01, 120 rows. Season, round, and driver | — |
| Two totals that should disagree (standings vs race points) | strong | 022 cold 2026-11-10, 24 rows. Gap matches `fct_sprint_results` | `ORDER BY` is points only. Ties have no `driver_id` |
| Agent loop, one worktree | strong | 2026-11-11 cold. `024` written on `agent-check`, merged into `working` (`fa70085`). 6 rows. Round 5 is `max_verstappen` | — |
| dbt grain test | strong | 2026-11-08 cold. `dim_constructor.constructor_id` `unique` and `not_null`. PASS=3, 20 rows | — |
| Review a model and its load | strong | 2026-11-10 cold, `fct_sprint_results`. Retry replaces the raw row. View is live, table waits for `dbt build`. `unique` on `result_key` | — |
| Relationship test | strong | 2026-11-15 cold. `fct_qualifying_results.constructor_id` → `dim_constructor`. PASS=51. A missing key fails `relationships`. A null fails `not_null` | — |
| Singular test | strong | 2026-11-16 cold. `assert_sprint_points_not_negative` returns season, round, driver, and points where `points < 0`. PASS inside PASS=53 | — |
| Source freshness | strong | 2026-12-06 later day. The question asked was what `loaded_at_field` and `warn_after` compare, and what the newest `fetched_at` will do. He said `loaded_at_field` looks at `fetched_at` and it warns after that field is 1 day old | — |
| Intermediate model | shaky | 2026-12-06 coached. `int_results_with_standings` joins `fct_race_results` to `fct_driver_standings` on `season` and `driver_id`. 5,105 rows, equal to the race fact. Race points and standings points are named apart. The window stays in this model | Later-day cold rebuild, without the file open |

**Grade trail** (append only):

- 2026-10-30 — 013 islands, coached pass, 13 rows. Verdict stays shaky. He wrote the running sum and put the podium filter in the next CTE. Same-session coaching, so not cold.
- 2026-10-30 — 014 anti-join, cold pass, 7 rows, `race_name` included. Verdict moves to strong.
- 2026-10-31 — 015 fastest-lap islands, cold pass, 4 rows. Verdict moves to strong. Length was `max(round) - min(round) + 1`, which matched `count(*)` this season.
- 2026-10-31 — 016 standings versus race points, first pass, 24 rows. Sprint gap matches `fct_sprint_results`. Verdict stays shaky. `ORDER BY` omitted `driver_id`.
- 2026-10-31 — 017 Abu Dhabi gap to leader, 20 rows, gaps correct. Verdict moves to strong. He overrode the missing `ORDER BY`: that miss is not a SQL skill gap.
- 2026-10-31 — 018 season rank, cold pass, 22 rows. Race points only (Verstappen 530, standings 575). Ties at 6 points share rank 16. He overrode strong the same night: the result was right, and `rank()` plus `max(sum(points)) over ()` were not fluent. Verdict stays shaky.
- 2026-11-01 — 019 season rank, later-day cold pass, 22 rows. Verdict moves to strong. 2022 race points (Verstappen 433, standings 454). Leclerc and Perez both 291, share rank 2. `rank()` order is inside `OVER`. Gap is `max(sum(points)) over ()`.
- 2026-11-01 — He confirmed 019 is strong. First draft of the gap omitted `over ()`. That mechanic, and which window functions take an argument, go on the phone bank. They do not keep season rank shaky and they do not delay the two joins or the dbt test.
- 2026-11-01 — 020 winner names, cold pass, 22 rows. Verdict moves to strong. Inner join to `dim_driver`. `is_winner` already made one row per race, so there is no `GROUP BY`.
- 2026-11-01 — 021 sprint and race, cold pass, 120 rows. Verdict moves to strong. Matched on season, round, and driver. All six columns are present. No `GROUP BY`. A `race_key`-only paste was the wrong version and is not the grade.
- 2026-11-02 — qualifying grain test, coached pass. `unique` and `not_null` on `fct_qualifying_results.result_key`. `dbt build --select fct_qualifying_results`: PASS=3, 5089 rows. Verdict stays shaky. Same-session coaching, so not cold.
- 2026-11-08 — He set the typo rule. `dim_constructor` YAML has the right model, grain, and tests. `constuctor_id` is a missing letter, not a concept miss.
- 2026-11-08 — `dim_constructor` grain test, later-day cold pass. `unique` and `not_null` on `constructor_id`. `dbt build` PASS=3, 20 rows. Verdict moves to strong. The missing `r` was fixed before the run and is not a concept miss.
- 2026-11-08 — Review bar, `dim_constructor`, first pass. Grain, reload does not duplicate, renamed constructor lands on the next build, `unique` catches a second id. Verdict stays shaky. He cited `select distinct` for the reload. The raw load upserts on `(endpoint, season)`.
- 2026-11-09 — Review bar, `fct_race_results`, coached pass. Grain is one row per driver per race, season included. `unique` on `result_key`. A retry replaces the one raw row on `(endpoint, season)`. The fact table keeps the old finish until the next `dbt build`. Verdict stays shaky. The upsert was walked through in the same session.
- 2026-11-10 — Review bar, `fct_sprint_results`, later-day cold pass. Grain is one row per driver per sprint. Retry upserts on `(endpoint, season)`. The view shows the new finish immediately. The table shows it on the next `dbt build`. `unique` on `result_key`. Verdict moves to strong.
- 2026-11-10 — 022 standings versus race points, later-day cold pass, 24 rows. Verdict moves to strong. Championship points minus race points matches `fct_sprint_results` for every driver. `ORDER BY` is points only. That tiebreak is attention to detail.
- 2026-11-10 — Agent loop, coached pass. Grain was one row per driver. The filename-versus-table slip was attention to detail. The agent wrote `sql/drills/023_sprint_points.sql` only in `~/f1-agent` on `agent-check`. He merged that branch into `working` (`fccfd9f`). Verstappen's sprint total is 38, so the accept was right. Verdict stays shaky.
- 2026-11-11 — Agent loop, later-day cold pass. He stated the check: one row per 2024 sprint, `marts.fct_sprint_results` only, `finish_position = 1`, round 5 is `max_verstappen`. The agent wrote `sql/drills/024_sprint_winners.sql` on `agent-check` (`973eb1f`). He merged that branch into `working` (`fa70085`). 6 rows. Verdict moves to strong. `finish_position` in the select list is always 1. That column is attention to detail.
- 2026-11-12 — Relationship test, first pass. `fct_qualifying_results.driver_id` must exist in `dim_driver`, and `race_key` must exist in `dim_race`. Both tests passed inside `dbt build` PASS=49, 5,089 qualifying rows. Verdict stays shaky until a later-day cold redo. `constructor_id` has no relationship test.
- 2026-11-15 — Relationship test, later-day cold pass. `fct_qualifying_results.constructor_id` must exist in `dim_constructor`. `not_null` and `relationships` both PASS inside `dbt build` PASS=51. He said a key of `red_bull_racing` fails `relationships`, and a null fails `not_null`. Verdict moves to strong. The `constructor_id` list is indented less than the blocks above it. dbt still read it. That indent is attention to detail.
- 2026-11-15 — Singular test, coached pass. `dbt_f1/tests/assert_race_points_not_negative.sql` returns `fct_race_results` rows where `points < 0`. `dbt test` PASS=1. The first draft used `having count(*) > 1`, which does not return a lone row with `points` of `-1`. Verdict stays shaky until a later-day cold redo. The header still says "groups."
- 2026-11-16 — Singular test, later-day cold pass. `assert_sprint_points_not_negative` returns `fct_sprint_results` rows where `points < 0`. It passed inside `dbt build` PASS=53. Verdict moves to strong. The select list is `result_key` and `points`. `result_key` is `md5('sprint-' || season || '-' || round || '-' || driver_id)`, not the three values written out. A failure prints the hash. Season, round, and driver are what a failure should show. That select list is attention to detail.
- 2026-11-17 — Source freshness, coached pass. `raw.jolpica_payloads` warns when the newest `fetched_at` is older than 1 day. That timestamp is 2026-09-19. `dbt source freshness` returned WARN. He predicted the warn from that date. Verdict stays shaky until a later-day cold redo. The YAML was walked through in the same session.
- 2026-11-17 — Source freshness, same-evening restatement. The newest `fetched_at` warns because it is older than `warn_after`. Verdict stays shaky because this is the same day as the walkthrough. Opening `_sources.yml` is allowed. Recalling the window from memory is not the proof. Snowflake difference: none.
- 2026-12-06 — Source freshness, later-day attempt. He said `loaded_at_field` looks at `fetched_at` and it warns after that field is 1 day old. The column and the window are right. Verdict stays shaky. `warn_after` is the age allowed for the newest `fetched_at`, and a warn still lets the command finish. Snowflake difference: none.
- 2026-12-06 — Source freshness moves to strong. He answered the question that was asked. Criteria added after the answer cannot fail the attempt. The 2026-12-06 decision in LEARNING_PLAN.md is the rule. Snowflake difference: none.
- 2026-12-06 — Intermediate model, coached. `int_results_with_standings` is one row per driver per race. Join is `season` and `driver_id`. `round_num` is on the standings row and is not in `standing_key`. `dbt build` PASS=1. 5,105 rows on both sides. Verdict stays shaky until a later-day cold rebuild. Snowflake difference: none.

**Grading bar (job screens):** a pass on the result is not the whole grade. On every grade, also critique structure and style: grain, nulls, whether the shape of the SQL matches the argument, names, `ORDER BY`, dead code, and Postgres-only syntax versus the Snowflake form he uses at work. End with one sentence he could say out loud in a screen. See LEARNING_PLAN “Grading phase.”

---

## Where we left off

The project is now fully working, independently, on **both** the Mac and the new Dell — same pipeline, same repo, verified with matching clean `dbt build` results on each. This session's news is the Dell coming online; the Mac was already rebuilt and verified in the prior session (Sept 10).

### The Dell is primary for learning (confirmed)
Dell XPS 14 Ubuntu Developer Edition is the primary machine for **raw data** and for **learning sessions** — terminal-first so systems meaning (processes, volumes, ports, PATH, failure modes) stays attached to real pipeline work. Mac remains the backup / travel machine. Windows PC still planned later; not started.

### ✓ Done — Dell (this session, first full setup on this machine)
- apt-based toolchain: `git`, `gh` (browser-based auth via `gh auth login`, then `gh repo clone`), `python3.12`, `awscli`, `libpq-dev` **and** `postgresql-client` (the latter needed separately for the actual `psql` binary — `libpq-dev` alone only gives the client library)
- Docker Engine + `docker-compose-plugin` (native Linux Docker, not Docker Desktop) — `sudo systemctl enable --now docker` to get the daemon running and enabled at boot; `sudo usermod -aG docker $USER` + `newgrp docker` to pick up group membership in the current shell without a full logout
- Cloned the repo via `gh repo clone` to `~/f1-data-engineering` (note: **different path than the Mac** — no `Desktop/Projects` nesting)
- `dbt-core`/`dbt-postgres` installed via pipx, pinned to `"dbt-core==1.8.*"` / `"dbt-postgres==1.8.*"` (quoted, same reasoning as the Mac); `dbt` not found immediately after install — fixed with `pipx ensurepath` + a fresh terminal tab to pick up `~/.local/bin` on `PATH`
- `.env` and `~/.dbt/profiles.yml` set up the same way as the Mac (port `5433`); same AWS key reused from the password manager (still not rotated — see Still to do)
- Data extraction + load re-run for all seasons 2014–2025 — row counts matched the known-good baseline
- `dbt build`: **PASS=34, WARN=0, ERROR=0, SKIP=0, TOTAL=34** — identical clean result to the Mac

### ✓ Done — Mac (prior session, Sept 10 — unchanged, still the working state)
Homebrew, git, gh, python@3.12, awscli, libpq/psql, Docker Desktop, Postman all installed; repo cloned to `~/Desktop/Projects/f1-data-engineering`; dbt pinned to 1.8.x via pipx with `--python python3.12` explicit; full data reload verified; `dbt build` 34/34 passing. Full detail is in git history for this file (commit `72b27bd`) if needed.

### ⬜ Still to do
1. Rotate the `f1-pipeline` AWS IAM access key — still not done, now reused unchanged across **three** places (password manager, Mac `.env`, Dell `.env`), which raises the case for doing this soon rather than later
2. ~~Formally decide/confirm: Dell as primary machine for raw datasets~~ — **confirmed** (also primary for systems-learning / terminal-first sessions)
3. Windows PC — third and last machine in the cross-platform plan, not yet started: WSL2 + Docker Desktop (WSL2 backend), git/gh identity setup, confirm it can clone and run the pipeline
4. Broader cross-platform checklist, not yet started on any machine: `.gitattributes` (`* text=auto`) to normalize line endings across all three OSes; 1Password CLI (`op run`/`op inject`) for shared secrets instead of hand-copied `.env` files; a declarative env bootstrap (`requirements.txt`/`pyproject.toml` + a short setup script) so a new machine can get running with one command
5. Optional: scale further (more endpoints, incremental loads) now that AWS is in place on two machines
6. On Dell: run SQL drills 001–002 + singular dbt test live; add one under-the-hood note (see LEARNING_PLAN systems habit)

### Known quirks / gotchas
- **Dell/Linux-specific:** `libpq-dev` does **not** include the `psql` binary — install `postgresql-client` explicitly for that.
- **Dell/Linux-specific:** after a fresh Docker Engine install, the daemon isn't running/enabled by default — `sudo systemctl enable --now docker`. And `usermod -aG docker $USER` doesn't take effect in your *current* shell — either `newgrp docker` or fully log out/in.
- **Dell/Linux-specific:** if `dbt` isn't found right after a successful `pipx install`, it's almost always a stale `PATH` in that terminal tab — `pipx ensurepath` then open a new tab.
- **Both machines:** `check_tools.sh` reports `compose` (and, on Mac, `postman`) as missing even when everything works — it's checking for the old standalone `docker-compose` binary instead of the modern `docker compose` subcommand, and Postman has no CLI binary to detect. Confirmed false positive via `docker compose version` / `docker info` directly — not worth chasing.
- **Both machines:** dbt/pipx needs the version pin quoted and the Python interpreter explicit to avoid resolution problems — `pipx install "dbt-core==1.8.*" --python python3.12` (or `python3.12` however it's invoked on that OS), then `pipx inject dbt-core "dbt-postgres==1.8.*"`.
- **Clone paths differ by machine** — Mac: `~/Desktop/Projects/f1-data-engineering`; Dell: `~/f1-data-engineering`. Worth remembering when following any instructions written for "the other" machine.
- Host port is **5433** (not the default 5432) on every machine. Every host-side connection string uses `:5433`. Inside Docker, the extractor still uses `:5432`.
- `ingest/load.py` is idempotent — reloading doesn't duplicate rows. If the schema changes again, new files in `sql/init/` only auto-apply to a *fresh* Postgres volume; apply manually to an existing one with `psql ... -f sql/init/<file>.sql`.
- Docker occasionally pulls a newer `postgres:16` image and recreates the container on `docker compose up`. Harmless — data lives in the named `pgdata` volume, which persists across container recreation (only lost via `docker compose down -v` or explicit volume removal).
- dbt models land in `staging` (views) and `marts` (tables). Query `marts.fct_race_results`, `marts.dim_driver`, and `staging.stg_results`.
- Mac only: Finder silently drops dotfiles when copying folders — use `cp -a` or zip first. Finder also hides dotfiles like `.env` by default; toggle visibility with **Cmd+Shift+.**, and edit in a code editor or `nano`, not TextEdit (rich-text mangling).
- pipx + dbt: `dbt-postgres` alone is not a CLI app. Install `dbt-core` first, then `pipx inject dbt-core dbt-postgres` (both version-pinned and quoted, per above).
- The `extractor` Docker image already has `boto3`/`click`/etc. from `requirements.txt`, so ad hoc S3 commands run via `docker compose run --rm extractor python -m ingest.s3_client <cmd>` — no separate local Python env needed for AWS work.

---

## To resume next time

**On the Mac:**
1. Open Docker Desktop (wait for whale icon to settle).
2. Terminal → `cd ~/Desktop/Projects/f1-data-engineering`.
3. `docker compose up -d postgres` then `docker compose ps` (want `Up (healthy)`).

**On the Dell:**
1. Docker Engine should already be running (`systemctl enable --now docker` was used, so it starts on boot) — confirm with `docker info`.
2. Terminal → `cd ~/f1-data-engineering`.
3. `docker compose up -d postgres` then `docker compose ps` (want `Up (healthy)`).

Either way: paste this file's contents into a new chat with Claude, say which machine you're on, then say what you want to work on next.

**Learning track (Phase 1, Dell):** with Postgres up and `dbt build` green, run the SQL drills in the terminal:

```bash
cd ~/f1-data-engineering
psql "postgresql://f1:f1pass@localhost:5433/f1" -f sql/drills/001_grain_fct_race_results.sql
psql "postgresql://f1:f1pass@localhost:5433/f1" -f sql/drills/002_gap_to_leader.sql
cd dbt_f1 && dbt test --select assert_no_duplicate_driver_race
```

Then: one short under-the-hood note (what process / where state lives / what fails on reboot), then add drill `003_…` from [`LEARNING_PLAN.md`](LEARNING_PLAN.md) Phase 1 themes.

---

## Before logging off for the night

**Mac:**
```bash
cd ~/Desktop/Projects/f1-data-engineering
docker compose down
```
Then quit Docker Desktop to free RAM/CPU. Note: `postgres` has `restart: unless-stopped`, so if you quit Docker Desktop *without* running `docker compose down` first, it'll auto-restart the container next time Docker Desktop launches.

**Dell:**
```bash
cd ~/f1-data-engineering
docker compose down
```
Docker Engine itself can stay running in the background (it's a lightweight native daemon, not a full VM like Docker Desktop) — no need to stop the service, just the containers.

**Both:** nothing else in this project runs in the background — `extractor` only runs on-demand, dbt runs and exits, and the only cloud resource is the S3 bucket (`dmhigdon8-f1-data-raw`), which costs nothing to leave sitting idle at this file count/size.
