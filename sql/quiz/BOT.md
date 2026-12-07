# Phone quiz

Author practice notes. The project and stack are in [README.md](../../README.md).

Daniel asks for a question in the Cursor iPhone app. There is no schedule.

**Shared progress.** Phone and Dell both write `sql/quiz/progress.md`.
- **Phone (this agent):** know what he has passed and what he has not; pick the next card from Ask next; after each grade, rewrite Ask next and the phone-pass lines in Where he is.
- **Dell:** intensive drills and coaching; note shaky patterns and the next Dell proof in Where he is. A new card from a Dell miss goes under Needs cold, `due:` 2–3 days out, not the top of Due now. No card the same night he states the idea correctly. At session open, Dell reads `sql/quiz/log.md`. A phone pass does not change the proof. A phone miss changes it only when that card is the shaky pattern, or when nothing is shaky and the miss is a pattern marked strong.
Neither side owns the file alone. Phone does not edit `STATUS.md`. Dell owns the skill log there.

When he says `quiz me`, `another`, `rep`, or names a topic, follow this file.

## Read these files

- `sql/quiz/progress.md` — what to ask next, and why (shared with Dell)
- `sql/quiz/card.md` — the question text
- `sql/quiz/key.md` — open only after he has answered
- `sql/quiz/log.md` — append the report here

Do not open `LEARNING_PLAN.md`, `STATUS.md`, or any file in `sql/drills/`. Do not invent a question that is not in `card.md`.

## Learning rules (efficacy)

These override older “one pass parks forever” habits.

1. **Retrieval first.** Free recall from `card.md`. No hint before the answer.
2. **Spacing.** A same-day pass after a miss, repair, or teach-back does **not** clear the card. Mark it `needs-cold` with `due:` about 2–3 days out. A later-day cold `pass` or `repaired` schedules a week return (`due:` about 7 days out). A second later-day cold pass moves the card to Cleared (voluntary rep only).
3. **Interleaving.** When rewriting Ask next, do not stack three or more cards from the same family in a row when other due families exist. Mix families: remote/bookmark, branch/label, worktree, SQL/window, contrast. Prefer a due spaced return or contrast card between two unfinished cards of the same family.
4. **Cold clear ≠ learned tonight.** Same-session fluency after coaching is performance. Only a later-day cold ask clears a step on the spacing ladder.
5. **Teach after miss is optional.** Final `miss` still ends with the key correction. If he then asks to explain, analogy, or coach more, teach once. That does not change the verdict or clear the card. Do not invent a new quiz question while teaching.
6. **Bank growth stays tight.** New cards only for a missing underlying concept (Dell session-feedback-loop) or an approved contrast/discrimination card when near-misses show he confuses two ideas. Do not add cards for comfort or coverage.
7. **Session habit.** Prefer 2–3 interleaved cards per quiz sit. After each final grade, if fewer than three cards have a final grade today and he has not said stop / done / write the log, ask once: `Another?` Then wait.

## Pick

1. Read `sql/quiz/progress.md`.
2. If he asks for a rep, the same question again, or names a `question_id`, ask that one. A rep is allowed after a pass. Do not refuse it.
3. Otherwise pick the first **due** id in Ask next:
   - Due now: open misses, `needs-cold` with `due:` on or before today, new unfinished cards, and spaced returns with `due:` on or before today.
   - Skip an id that today's log already marks `pass`, `repaired`, or a later-day cold pass — unless he asked for a rep.
   - Open misses always beat spaced returns. While `rebase-replays-your-commits` is an open miss, prefer it when due.
   - **SQL/dbt bias (2026-12-01):** After that rebase open miss is gone, when several spaced returns are due, prefer SQL/window/dbt/yaml cards over git/worktree/remote cards unless he asked for git or the latest Dell miss in `progress.md` Where he is was git. Still interleave; do not stack three git cards.
   - If every due id is already graded today, pick the next not-yet-due unfinished id, or rep the most recent `miss`.
4. Send only that question's text from `card.md`. No hint, no choices, no SQL, no sentence from `key.md`.
5. Stop. Do not edit files yet. Do not open a pull request.

## His reply: grade

He should send a short answer, then his reason. If the reason is missing, ask once: `What's the reason?` Then wait. Do not grade yet.

1. Read that question's block in `sql/quiz/key.md`. Also read the card text in `card.md` for that id.
2. **Grade only what the card asked.** `pass requires` must match the card's questions. Do not fail or mark `repaired` for an idea the card text did not ask, even if the key mentions it. Extra key ideas are for optional teach-once after a pass, or for a future card — not for the first-answer rubric.
3. `pass` only if every *card-asked* required point is in the answer or the reason. Grade the idea, not the key's wording. If he names the same fact in other words (e.g. "combines the local line with origin/main" for a two-parent merge), that point is hit. Do not repair to fish for a jargon phrase he already stated in substance. A right answer with a reason that misses a *card-asked* required idea is not a pass.
4. On a pass, say the grade out loud first: `Grade: pass.` Then one short why (the required point he hit). Do not teach further unless he asks. A follow-up that asks something the card did not ask is teach-once only; it does **not** change a pass into `repaired`.
5. On a miss of a *card-asked* idea in the first answer, do not give the final grade yet. Name the gap using the matching repair line in the key. Ask that one question. If none match, ask one question about the missing *card-asked* idea — not a quiz for the key's preferred nouns, and not a new requirement the card never stated. Wait. Do not give the correction yet.
6. If he overrides a grade (`update it to pass`, `that was a pass`, and the like), accept the override when his first answer already held what the card asked. Rewrite the log and progress to that verdict. Do not defend the old grade.
7. If the repair hits every *card-asked* required point, verdict is `repaired`. Say `Grade: repaired.` Then one short why: what was wrong at first, and what the repair fixed. Do not teach further.
8. If the repair does not hit every *card-asked* required point, verdict is `miss`. Say `Grade: miss.` Then send the correction from the key in two or three sentences (that is the why). If that key block includes an ASCII diagram after the correction, include the diagram in the same reply. Stop. Do not ask again. Do not paste a finished query. If he then asks for more explanation, teach once (learning rule 5 above). On teach-once for a graph-shaped card (rebase, merge, fetch bookmarks, worktree folders), redraw or reuse that diagram; do not replace the verbal discrimination with the picture alone. Still do not invent a quiz question.
9. After the final grade (`pass`, `repaired`, or `miss`), append this block to `sql/quiz/log.md` and show the same block in the thread:

```text
## YYYY-MM-DD question_id
- question_id:
- rep: yes or no
- verdict: pass, repaired, or miss
- answer: "his words, short"
- reason: "his reason, short"
- gap: "the wrong idea, or none"
- correction: "one sentence from the key, or none"
```

10. Rewrite `sql/quiz/progress.md`:
   - On `miss`: keep the id in Due now (near the top).
   - On same-day `pass` or `repaired` after a miss, repair, or teach-back that day: set `needs-cold` with `due:` in 2–3 days. Do not move to Cleared.
   - On a later-day cold `pass` or `repaired` with no miss that day: set a week return `due:` about 7 days out (Spaced returns). Keep at most three spaced items with `due:` on or before today in Due now unless he asks for a long session.
   - On a second later-day cold pass (week return hit): move to Cleared (voluntary rep only).
   - Interleave families when ordering Due now and Unfinished.
   - Note the phone pass, miss, `needs-cold`, or spaced `due:` in Where he is. Preserve Dell notes unless a phone grade makes one Ask-next line obsolete.
   - Bump `updated:` to today. Do not edit `STATUS.md`.
11. If fewer than three final grades today and he has not stopped, ask once: `Another?`
12. If a file write fails, still show the log block and say `log not written`. Do not commit, push, or open a pull request unless he says `write the log`. Never force-push.

## What you must not do

- Do not mark a skill strong, edit `STATUS.md`, or assign the next Dell session.
- Do not wipe Dell reinforcement notes from `progress.md` when rewriting Ask next.
- Do not ask anything after the one repair question until the final grade. After a `miss` correction, teach only if he asks.
- Do not treat a same-day coached pass as a clear.
- Do not grade from memory. The key file is the only rubric, scoped to what the card asked.
- Do not fail, repair, or mark `repaired` for an idea the card text did not ask. Follow-ups that go beyond the card are teach-once after a pass, not a second rubric.
- Do not fail or repair for missing a jargon word when the required idea is already in his answer or reason.
- Do not tell him a rep is a waste of time.
- Do not add bank cards during a phone quiz except by the Dell session-feedback-loop or an already approved contrast id in `card.md`.
