# Phone quiz log

Author practice notes. The project and stack are in [README.md](../../README.md).

The bot appends one block per answer. A `pass` here does not change the skill log in `STATUS.md`. The Dell session decides that.

## 2026-11-01 dead-group-by
- question_id: dead-group-by
- rep: no
- verdict: pass
- answer: "Nothing"
- reason: "Group by collapses the rows for aggregation, but the rows are already at a collapsed grain"
- gap: "none"
- correction: "none"
## 2026-11-02 dead-group-by
- question_id: dead-group-by
- rep: no
- verdict: pass
- answer: "Nothing"
- reason: "it's already at the grain you're grouping by"
- gap: "none"
- correction: "none"
## 2026-11-03 leader-max-needs-over
- question_id: leader-max-needs-over
- rep: no
- verdict: pass
- answer: "It just sees that driver_id sum points"
- reason: "the max is for only one number, the sum of points but grouped by that driver. You need the over () so that the window it's calculating the max from is all the drivers"
- gap: "none"
- correction: "none"
## 2026-11-04 rank-takes-no-argument
- question_id: rank-takes-no-argument
- rep: no
- verdict: pass
- answer: "The call should be rank() over (order by sum(points) desc)"
- reason: "rank() with the ordering inside over"
- gap: "none"
- correction: "none"
## 2026-11-04 island-filter
- question_id: island-filter
- rep: no
- verdict: pass
- answer: "The first and last round will both show the round the streak started"
- reason: "in the where you've filtered for only that row"
- gap: "none"
- correction: "none"
## 2026-11-05 missing-column
- question_id: missing-column
- rep: no
- verdict: pass
- answer: "No"
- reason: "you're not providing what was asked for in the results (qualifying_position)"
- gap: "none"
- correction: "none"
## 2026-11-06 push-names-the-branch
- question_id: push-names-the-branch
- rep: no
- verdict: miss
- answer: "Nowhere, it's on the working branch"
- reason: "git push origin main moves this to origin/main (production)"
- gap: "thought the push sent the current branch's commit; it sends laptop main"
- correction: "The push names the branch it updates. The commit was on working, so only a push of working publishes it."
## 2026-11-07 push-names-the-branch
- question_id: push-names-the-branch
- rep: yes
- verdict: pass
- answer: "Nowhere"
- reason: "you pushed the main branch on your local"
- gap: "none"
- correction: "none"
## 2026-11-08 open-pr-follows-the-branch
- question_id: open-pr-follows-the-branch
- rep: no
- verdict: pass
- answer: "Nothing happens to main until the pull request is merged"
- reason: "The pull request from working is updated with the new commit changes"
- gap: "none"
- correction: "none"
## 2026-11-10 branch-is-not-a-folder
- question_id: branch-is-not-a-folder
- rep: no
- verdict: pass
- answer: "No, a new directory doesn't appear"
- reason: "same directory but the files are repointed to the versions with the label working2"
- gap: "none"
- correction: "none"
## 2026-11-10 origin-is-the-github-remote
- question_id: origin-is-the-github-remote
- rep: no
- verdict: repaired
- answer: "GitHub is origin, local machine is remote"
- reason: "Origin is the source, local copy is what changes"
- gap: "called the laptop the remote"
- correction: "none"
## 2026-11-10 pull-main-merges-into-working
- question_id: pull-main-merges-into-working
- rep: no
- verdict: pass
- answer: "GitHub main does not change"
- reason: "dimensions.py updates from origin main; features.py stays his local working version"
- gap: "none"
- correction: "none"
## 2026-11-10 worktree-is-a-second-folder
- question_id: worktree-is-a-second-folder
- rep: no
- verdict: repaired
- answer: "It is a branch of working, with its own file directory"
- reason: "No, it has its own label, feature"
- gap: "called feature a branch of working"
- correction: "none"
## 2026-11-10 worktree-keeps-uncommitted-work
- question_id: worktree-keeps-uncommitted-work
- rep: no
- verdict: pass
- answer: "In one folder commit or stash before switch"
- reason: "A worktree is its own folder so you don't have to"
- gap: "none"
- correction: "none"
## 2026-11-10 feature-reaches-main-without-working
- question_id: feature-reaches-main-without-working
- rep: no
- verdict: repaired
- answer: "No working stop; git push origin main from f1-feature"
- reason: "has to be origin feature, then PR to main"
- gap: "named push origin main from the feature folder"
- correction: "none"
## 2026-11-11 accept-merges-the-worktree-branch
- question_id: accept-merges-the-worktree-branch
- rep: no
- verdict: repaired
- answer: "git merge agent-check working"
- reason: "Copying by hand skips the commit; it stays on agent-check"
- gap: "unsure what a hand copy skips"
- correction: "none"
## 2026-11-11 checkout-is-the-branch-this-folder-shows
- question_id: checkout-is-the-branch-this-folder-shows
- rep: no
- verdict: miss
- answer: "Working has the commit"
- reason: "checked out means files from when the branch was created"
- gap: "checked out is the branch the folder is showing now, not the create-time snapshot"
- correction: "Checked out is the branch this folder is showing. A commit in the folder lands on that branch on the laptop."
## 2026-11-12 checkout-is-the-branch-this-folder-shows
- question_id: checkout-is-the-branch-this-folder-shows
- rep: yes
- verdict: pass
- answer: "Working has the commit"
- reason: "checked out means the directory's files match the current branch"
- gap: "none"
- correction: "none"
## 2026-11-12 branch-is-a-label-on-a-commit
- question_id: branch-is-a-label-on-a-commit
- rep: no
- verdict: pass
- answer: "Working points at the new commit"
- reason: "feature doesn't change"
- gap: "none"
- correction: "none"
## 2026-11-13 commit-records-what-was-staged
- question_id: commit-records-what-was-staged
- rep: no
- verdict: pass
- answer: "That commit records nothing"
- reason: "git add -A stages all untracked; git add STATUS.md only that file"
- gap: "none"
- correction: "none"
## 2026-11-14 pull-follows-the-checked-out-branch
- question_id: pull-follows-the-checked-out-branch
- rep: no
- verdict: pass
- answer: "It looks at working"
- reason: "that's what's checked out; it does not switch to main"
- gap: "none"
- correction: "none"
## 2026-11-16 fetch-updates-the-remote-bookmark
- question_id: fetch-updates-the-remote-bookmark
- rep: no
- verdict: miss
- answer: "files show proposed pull changes but aren't changed; origin/working is latest pushed"
- reason: "diff is remote versus local; did not know if origin/working survives offline"
- gap: "origin/working treated as GitHub itself, not a laptop bookmark from the last fetch"
- correction: "Fetch downloads new commits and moves the laptop's origin/* bookmarks. The folder keeps showing the branch that is checked out."
## 2026-11-16 fetch-updates-the-remote-bookmark
- question_id: fetch-updates-the-remote-bookmark
- rep: yes
- verdict: pass
- answer: "files don't change; bookmarks update to latest from origin/working"
- reason: "not a live GitHub connection; it's a snapshot"
- gap: "none"
- correction: "none"
## 2026-11-16 pull-brings-commits-not-untouched-files
- question_id: pull-brings-commits-not-untouched-files
- rep: no
- verdict: miss
- answer: "pull brings latest origin files; conflict means pick a version"
- reason: "same-line differences need a declared version; repair guessed only unedited origin files"
- gap: "pull framed as a file-by-file copy of untouched origin files, not commits for the branch"
- correction: "A pull brings commits for the checked-out branch. Same lines, and Git refuses instead of overwriting."
## 2026-11-16 pull-brings-commits-not-untouched-files
- question_id: pull-brings-commits-not-untouched-files
- rep: yes
- verdict: pass
- answer: "pull downloads latest commits of the branch on origin and merges; same lines and Git stops"
- reason: "a commit is a snapshot; uncommitted changes sit on top of the local commit"
- gap: "none"
- correction: "none"
## 2026-11-16 fetch-vs-pull
- question_id: fetch-vs-pull
- rep: no
- verdict: repaired
- answer: "fetch updates local snapshot of origin; pull merges origin commits into local; origin/* bookmarks update"
- reason: "fetch is a snapshot not live; pull updates files to latest commits; repair: fetch alone does not rewrite folder files"
- gap: "first answer omitted that fetch leaves folder files alone"
- correction: "none"
## 2026-11-16 checkout-vs-pull
- question_id: checkout-vs-pull
- rep: no
- verdict: pass
- answer: "pull on working fetches/merges origin/working; checkout main switches to local main"
- reason: "checkout retargets which local versions the folder shows, not GitHub; pull updates that branch from origin's latest commits"
- gap: "none"
- correction: "none"
## 2026-11-17 singular-test-select-is-the-failure-report
- question_id: singular-test-select-is-the-failure-report
- rep: no
- verdict: repaired
- answer: "prints result_key and points; hash not readable; season, round, driver name where it failed"
- reason: "a row coming back decides fail; select list is the failure report"
- gap: "first answer omitted that pass/fail is whether any row comes back"
- correction: "none"
## 2026-11-17 yaml-indent-is-the-tree
- question_id: yaml-indent-is-the-tree
- rep: no
- verdict: repaired
- answer: "freshness belongs to columns from indent; same indent as loaded_at_field makes it a table property"
- reason: "indent is the tree; same level as loaded_at_field is a sibling on the table"
- gap: "first answer did not say same indent as loaded_at_field"
- correction: "none"
## 2026-11-17 push-names-the-branch
- question_id: push-names-the-branch
- rep: no
- verdict: pass
- answer: "Nowhere"
- reason: "commit is on local working; push origin main sends laptop main, not working"
- gap: "none"
- correction: "none"
## 2026-11-17 singular-test-returns-bad-rows
- question_id: singular-test-returns-bad-rows
- rep: no
- verdict: pass
- answer: "test does not fail; it's testing duplicates not negatives; should return points < 0"
- reason: ">= 1 would include the -1 row but still tests group counts, not negatives; he overrode the miss — concept held, detail bar was too picky"
- gap: "none"
- correction: "none"
## 2026-11-18 origin-is-the-github-remote
- question_id: origin-is-the-github-remote
- rep: no
- verdict: pass
- answer: "Origin is the remote (GitHub); laptop is local. Pull brings origin working commits and merges with local."
- reason: "origin is GitHub; git pull origin working updates laptop working from GitHub working"
- gap: "none"
- correction: "none"
## 2026-11-18 merge-joins-with-two-parents
- question_id: merge-joins-with-two-parents
- rep: no
- verdict: miss
- answer: "combine origin/main with local working; then I don't know on parents / GitHub main"
- reason: "on working so the merge lands on working; could not say two parents or that GitHub main stays put"
- gap: "missed two-parent join and that GitHub main does not move"
- correction: "A merge commit joins two lines and sits on the branch that was checked out. git merge origin/main while on working updates working. GitHub main moves when the pull request is merged."
## 2026-11-18 dead-group-by
- question_id: dead-group-by
- rep: no
- verdict: pass
- answer: "Nothing"
- reason: "grain is already at the group-by level so no change to results"
- gap: "none"
- correction: "none"
## 2026-11-18 checkout-does-not-fetch
- question_id: checkout-does-not-fetch
- rep: no
- verdict: pass
- answer: "Your local main, not origin main"
- reason: "checkout changes which files you see; it does not pull new commits"
- gap: "none"
- correction: "none"
## 2026-11-18 merge-joins-with-two-parents
- question_id: merge-joins-with-two-parents
- rep: yes
- verdict: pass
- answer: "GitHub main doesn't move; merge combines local working with origin/main commits; two parents: previous working commit and origin/main"
- reason: "two parents join the working line and origin/main; GitHub main stays put"
- gap: "none"
- correction: "none"
## 2026-11-18 fetch-vs-pull
- question_id: fetch-vs-pull
- rep: no
- verdict: repaired
- answer: "fetch updates local bookmarks for working; pull merges origin/working into local working"
- reason: "fetch updates bookmarks of changes; pull brings new file state and merges on top of local; after fetch alone files do not rewrite"
- gap: "first answer did not say fetch leaves folder files alone"
- correction: "none"
## 2026-11-19 leader-max-needs-over
- question_id: leader-max-needs-over
- rep: no
- verdict: repaired
- answer: "max at driver grain equals sum so gap is 0; need max of whole result; over attaches to max"
- reason: "without over, max only sees that driver; sum stays at driver grain, max needs the whole window"
- gap: "first answer put over on the sum: max(sum(points) over ())"
- correction: "none"
## 2026-11-19 pull-brings-commits-not-untouched-files
- question_id: pull-brings-commits-not-untouched-files
- rep: no
- verdict: pass
- answer: "pull brings latest origin commit for the checked-out branch; same-line edits and Git stops"
- reason: "commits for the branch you have checked out; Git will not pick a version for you on the same lines"
- gap: "none"
- correction: "none"
## 2026-11-19 singular-test-select-is-the-failure-report
- question_id: singular-test-select-is-the-failure-report
- rep: no
- verdict: pass
- answer: "prints result_key and -1; season/round/driver are human-readable; result_key is a hash"
- reason: "season round driver name where to look; he overrode repaired — card asked the printout, not what decides fail"
- gap: "none"
- correction: "none"
## 2026-11-20 fetch-updates-the-remote-bookmark
- question_id: fetch-updates-the-remote-bookmark
- rep: no
- verdict: pass
- answer: "bookmarks update to latest on origin; files unchanged"
- reason: "fetch moves bookmarks; folder files stay put"
- gap: "none"
- correction: "none"
## 2026-11-20 yaml-indent-is-the-tree
- question_id: yaml-indent-is-the-tree
- rep: no
- verdict: miss
- answer: "property of columns because nested under it"
- reason: "table property = indented more than the table name"
- gap: "more-than-table-name also fits under columns; need same indent as loaded_at_field"
- correction: "Further indent belongs to the key above. Same indent is a sibling. freshness beside loaded_at_field is a table property."
## 2026-11-20 rank-takes-no-argument
- question_id: rank-takes-no-argument
- rep: no
- verdict: pass
- answer: "rank() over (order by sum(points) desc)"
- reason: "window fn; rank takes no arg; order in over ranks the whole result when no partition"
- gap: "none"
- correction: "none"
## 2026-11-20 yaml-indent-is-the-tree
- question_id: yaml-indent-is-the-tree
- rep: yes
- verdict: repaired
- answer: "table property: child of table, sibling of loaded_at_field"
- reason: "repair: more indent than columns = child of columns"
- gap: "first answer skipped what under-columns means"
- correction: "none"
## 2026-11-21 merge-joins-with-two-parents
- question_id: merge-joins-with-two-parents
- rep: no
- verdict: pass
- answer: "GitHub main does not move; merge on working combines local with origin/main"
- reason: "combines the working line with origin/main while on working; he overrode repaired — first answer already held the join"
- gap: "none"
- correction: "none"
## 2026-11-21 leader-max-needs-over
- question_id: leader-max-needs-over
- rep: no
- verdict: repaired
- answer: "plain max sees driver grain; needs max(sum(points) over()) - sum(points)"
- reason: "repair: max needs the over to look at the whole window"
- gap: "first answer put over on the sum"
- correction: "none"
## 2026-11-21 checkout-is-the-branch-this-folder-shows
- question_id: checkout-is-the-branch-this-folder-shows
- rep: no
- verdict: pass
- answer: "working has the new commit; checked out = files/branch you are looking at in the directory"
- reason: "folder on working; no push, so commit is local"
- gap: "none"
- correction: "none"
## 2026-11-22 island-filter
- question_id: island-filter
- rep: no
- verdict: pass
- answer: "first and last round are always the round the streak started"
- reason: "where streak_start = 1 collapses the set, so min and max round are that start round"
- gap: "none"
- correction: "none"
## 2026-11-22 missing-column
- question_id: missing-column
- rep: no
- verdict: pass
- answer: "No"
- reason: "not returning qualifying_position means you are not providing what was asked, even if the rest of the shape is correct"
- gap: "none"
- correction: "none"
## 2026-11-22 branch-is-a-label-on-a-commit
- question_id: branch-is-a-label-on-a-commit
- rep: no
- verdict: pass
- answer: "working points at the new commit; feature stays on the old one"
- reason: "committed on working, so that bookmark moves; feature's label does not"
- gap: "none"
- correction: "none"
## 2026-11-22 yaml-indent-is-the-tree
- question_id: yaml-indent-is-the-tree
- rep: no
- verdict: pass
- answer: "beside = table property; under columns = column property"
- reason: "indent sets the parent; under = child of that key; beside = same parent as its siblings"
- gap: "none"
- correction: "none"
## 2026-11-22 commit-records-what-was-staged
- question_id: commit-records-what-was-staged
- rep: no
- verdict: pass
- answer: "commit records nothing staged, so STATUS.md stays out; -A stages untracked paths, add STATUS.md does not"
- reason: "without git add the edit is not staged; -A picks up untracked like f1-feature/, named add leaves that folder out"
- gap: "none"
- correction: "none"
## 2026-11-22 pull-follows-the-checked-out-branch
- question_id: pull-follows-the-checked-out-branch
- rep: no
- verdict: pass
- answer: "looks at working; folder stays on working, does not switch to main"
- reason: "pull follows the checked-out branch"
- gap: "none"
- correction: "none"
## 2026-11-22 open-pr-follows-the-branch
- question_id: open-pr-follows-the-branch
- rep: no
- verdict: pass
- answer: "PR updates with latest working commits; main unchanged until merge"
- reason: "PR tracks working; main only moves when the PR is merged"
- gap: "none"
- correction: "none"
## 2026-11-22 branch-is-not-a-folder
- question_id: branch-is-not-a-folder
- rep: no
- verdict: pass
- answer: "no new directory; branch is a bookmark/pointer; same project dir"
- reason: "branch labels a commit snapshot, not a folder"
- gap: "none"
- correction: "none"
## 2026-11-22 pull-main-merges-into-working
- question_id: pull-main-merges-into-working
- rep: no
- verdict: pass
- answer: "GitHub main unchanged; dimensions.py from remote main; features.py stays"
- reason: "pull brings main into working; features.py unchanged so nothing to say; override from repaired"
- gap: "none"
- correction: "none"
## 2026-11-22 conflict-stops-until-you-commit
- question_id: conflict-stops-until-you-commit
- rep: no
- verdict: miss
- answer: "same-line conflict; you pick the version"
- reason: "repair: file edits, rebase and merge"
- gap: "thought finishing was rebase/merge again; needed resolve then commit"
- correction: "Conflict means both sides touched the same lines so Git stopped; the next commit on the checked-out branch is the resolution."
## 2026-11-22 leader-max-needs-over
- question_id: leader-max-needs-over
- rep: no
- verdict: pass
- answer: "plain max sees that driver only; need max(sum(points)) over() - sum(points)"
- reason: "after group by, max without over is driver grain; empty over is the whole window"
- gap: "none"
- correction: "none"
## 2026-11-22 checkout-vs-pull
- question_id: checkout-vs-pull
- rep: no
- verdict: miss
- answer: "checkout switches to local main, no origin download; pull updates bookmarks for current branch"
- reason: "repair: pull only updates origin/* bookmarks"
- gap: "treated pull like fetch; pull also merges into the checked-out branch so files can change"
- correction: "Checkout switches which local branch the folder shows. Pull updates the already checked-out branch from its remote. Neither does the other's job."
## 2026-11-23 checkout-vs-pull
- question_id: checkout-vs-pull
- rep: no
- verdict: pass
- answer: "checkout switches working→main; pull brings latest for working and merges"
- reason: "checkout just switches; pull stays on working, bookmarks + merge; override from repaired"
- gap: "none"
- correction: "none"
## 2026-11-23 conflict-stops-until-you-commit
- question_id: conflict-stops-until-you-commit
- rep: no
- verdict: pass
- answer: "same-line conflict origin/main vs working; resolve the file and commit"
- reason: "Git will not choose the version; you decide and commit"
- gap: "none"
- correction: "none"
## 2026-11-23 worktree-is-a-second-folder
- question_id: worktree-is-a-second-folder
- rep: no
- verdict: miss
- answer: "not exactly a branch; worktree gets its own directory"
- reason: "branch shares one directory; worktree is independent directory; repair: new tree and parent"
- gap: "denied feature is a branch; feature is a new label on the start commit, plus a second folder"
- correction: "A worktree is the second folder. The new branch is a new label on the commit you started from."
## 2026-11-23 worktree-keeps-uncommitted-work
- question_id: worktree-keeps-uncommitted-work
- rep: no
- verdict: pass
- answer: "stash or commit on branch 1; worktree leaves those edits alone"
- reason: "one folder would lose them on switch; worktree is its own folder so branch 1 edits stay"
- gap: "none"
- correction: "none"
## 2026-11-23 rebase-replays-your-commits
- question_id: rebase-replays-your-commits
- rep: no
- verdict: miss
- answer: "merge combines two parents; rebase uses one version of the file"
- reason: "said that's what the commands do; asked for coach on repair"
- gap: "rebase replays working's unique commits as new commits on top of main; not file-version pick"
- correction: "Rebase copies this branch's unique commits onto the tip of the other as new commits, then points this branch at them. Merge adds one two-parent commit and leaves the old commits."
## 2026-11-24 worktree-is-a-second-folder
- question_id: worktree-is-a-second-folder
- rep: no
- verdict: pass
- answer: "yes a branch; own directory"
- reason: "feature is a branch; worktree creates its own folder; override from repaired"
- gap: "none"
- correction: "none"
## 2026-11-24 rebase-replays-your-commits
- question_id: rebase-replays-your-commits
- rep: no
- verdict: miss
- answer: "no idea"
- reason: "repair: commits get copied onto main"
- gap: "had the copy onto main; missed new commits + working label move, and merge keeps old commits with a two-parent commit"
- correction: "Rebase copies this branch's unique commits onto the tip of the other as new commits, then points this branch at them. Merge adds one two-parent commit and leaves the old commits."
## 2026-11-24 singular-test-returns-bad-rows
- question_id: singular-test-returns-bad-rows
- rep: no
- verdict: pass
- answer: "should fail but doesn't; having count > 1 skips the lone -1 row; use where points < 0"
- reason: "one row is not greater than 1 so the having returns nothing; singular test should return bad rows"
- gap: "none"
- correction: "none"
## 2026-11-24 push-names-the-branch
- question_id: push-names-the-branch
- rep: no
- verdict: pass
- answer: "To working, no change to origin main"
- reason: "push origin main sends laptop main; commit stays on working; override from repaired"
- gap: "none"
- correction: "none"

## 2026-12-01 rebase-replays-your-commits
- question_id: rebase-replays-your-commits
- rep: no
- verdict: miss
- answer: "replaces working with main; lose commits main did not have"
- reason: "merge combines working commits with latest from main; repair: guess they get replayed on top of main"
- gap: "had replay on repair; still needs new commits + working label moves, and merge keeps old commits with one two-parent commit"
- correction: "Rebase copies this branch's unique commits onto the tip of the other as new commits, then points this branch at them. Merge adds one two-parent commit and leaves the old commits."

## 2026-12-01 feature-reaches-main-without-working
- question_id: feature-reaches-main-without-working
- rep: no
- verdict: miss
- answer: "not to working first; git push f1-feature origin main"
- reason: "can go straight to main; repair: F1afeature"
- gap: "push names main, not feature; publish with git push origin feature, then PR merge into main"
- correction: "Commit in the feature folder, then git push origin feature. PR from feature into main; merge updates GitHub main. working is not a stop."

## 2026-12-01 worktree-commit-stays-in-its-folder
- question_id: worktree-commit-stays-in-its-folder
- rep: no
- verdict: pass
- answer: "nothing in the original folder; feature has the new commit"
- reason: "committed to feature"
- gap: "none"
- correction: "none"

## 2026-12-01 origin-is-the-github-remote
- question_id: origin-is-the-github-remote
- rep: no
- verdict: repaired
- answer: "origin is GitHub; laptop is remote"
- reason: "pull changes local working from origin working; repair: laptop is local, GitHub is remote/origin"
- gap: "called laptop the remote at first"
- correction: "none"

## 2026-12-01 dead-group-by
- question_id: dead-group-by
- rep: no
- verdict: pass
- answer: "Nothing"
- reason: "already at the grain of the group by, so group by has no impact"
- gap: "none"
- correction: "none"

## 2026-12-01 checkout-does-not-fetch
- question_id: checkout-does-not-fetch
- rep: no
- verdict: miss
- answer: "main bookmarks updated to reflect origin main latest"
- reason: "checkout updates bookmarks but not files; repair: local bookmarks; after checkout reflects GitHub main"
- gap: "files match laptop main (can be behind GitHub); checkout does not fetch or move bookmarks"
- correction: "Checkout switches the folder to the laptop's main. git pull brings in GitHub commits the laptop does not have yet."

## 2026-12-01 fetch-vs-pull
- question_id: fetch-vs-pull
- rep: no
- verdict: pass
- answer: "fetch updates bookmarks; pull updates bookmarks and merges so local reflects origin working"
- reason: "different commands; override from repaired — first answer already held fetch=bookmarks, pull=bookmarks+merge"
- gap: "none"
- correction: "none"

## 2026-12-01 checkout-does-not-fetch
- question_id: checkout-does-not-fetch
- rep: yes
- verdict: pass
- answer: "They now reflect your local main"
- reason: "checkout repoints files to the branch in the command, but you're not pulling from origin"
- gap: "none"
- correction: "none"

## 2026-12-01 rebase-replays-your-commits
- question_id: rebase-replays-your-commits
- rep: yes
- verdict: miss
- answer: "Rebasing onto main adds the working commits to main; rebase sets history to reflect main, merge keeps two histories"
- reason: "repair: Working moved to main"
- gap: "replay as new commits on top of main; working label moves to those copies; merge keeps old commits with one two-parent commit"
- correction: "Rebase copies this branch's unique commits onto the tip of the other branch as new commits, then points this branch at them. Merge adds one commit with two parents and leaves the old commits in place."

## 2026-12-01 feature-reaches-main-without-working
- question_id: feature-reaches-main-without-working
- rep: yes
- verdict: pass
- answer: "Don't go to working first; git push origin feature"
- reason: "feature is its own branch; can push to origin directly from that branch"
- gap: "none"
- correction: "none"
- note: "override from repaired — card asked working-first and which push; first answer held both"

## 2026-12-01 worktree-is-a-second-folder
- question_id: worktree-is-a-second-folder
- rep: no
- verdict: pass
- answer: "Yes, branched off of working; also its own file directory"
- reason: "branched off working; own file directory"
- gap: "none"
- correction: "none"
- note: "override from repaired — card asked branch-of-working and what is on disk; first answer held both; follow-up was beyond the card"

## 2026-12-02 rebase-replays-your-commits
- question_id: rebase-replays-your-commits
- rep: no
- verdict: repaired
- answer: "moves the label to main and puts the commits on top of main; one history rather than two"
- reason: "repair: at new copies on top of main"
- gap: "first said label moves to main"
- correction: "none"
- note: "override from miss — repair hit new copies; one history vs two was his merge contrast; repair did not ask old commits / two parents"

## 2026-12-02 singular-test-select-is-the-failure-report
- question_id: singular-test-select-is-the-failure-report
- rep: no
- verdict: pass
- answer: "prints the record where points < 0; result_key is a hash, not human readable"
- reason: "season, round, and driver tell you exactly where the unexpected result is"
- gap: "none"
- correction: "none"

## 2026-12-02 rank-takes-no-argument
- question_id: rank-takes-no-argument
- rep: no
- verdict: pass
- answer: "rank doesn’t take an argument; rank() over (order by sum(points) desc)"
- reason: "ordering lives in the window"
- gap: "none"
- correction: "none"

## 2026-12-03 island-filter
- question_id: island-filter
- rep: no
- verdict: pass
- answer: "first and last always the same round"
- reason: "filter left only the streak-start round before min/max"
- gap: "none"
- correction: "none"

## 2026-12-03 missing-column
- question_id: missing-column
- rep: no
- verdict: pass
- answer: "No"
- reason: "return what was asked for, not just the right shape"
- gap: "none"
- correction: "none"

## 2026-12-03 leader-max-needs-over
- question_id: leader-max-needs-over
- rep: no
- verdict: repaired
- answer: "max only sees that driver's points; fix with window — first wrote max(sum(points) over ())"
- reason: "repair: max(sum(points)) over ()"
- gap: "put over () on the sum, not the max"
- correction: "none"

## 2026-12-03 yaml-indent-is-the-tree
- question_id: yaml-indent-is-the-tree
- rep: no
- verdict: pass
- answer: "property of columns (child of indent); table property = beside columns, not under"
- reason: "indent sets the parent"
- gap: "none"
- correction: "none"

## 2026-12-03 accept-merges-the-worktree-branch
- question_id: accept-merges-the-worktree-branch
- rep: no
- verdict: miss
- answer: "don't know / how to commit to another branch"
- reason: "repair: git pull agent-check while on working"
- gap: "said pull; need merge agent-check onto working; hand copy skips the branch"
- correction: "Accepting keeps the commit on agent-check; git merge agent-check in the working folder brings it onto working. A hand copy never puts the commit on a branch."

## 2026-12-03 accept-merges-the-worktree-branch
- question_id: accept-merges-the-worktree-branch
- rep: yes
- verdict: repaired
- answer: "git merge agent-check"
- reason: "that's the command; repair: hand copy skips the history"
- gap: "first answer omitted hand-copy skip"
- correction: "none"

## 2026-12-03 pull-brings-commits-not-untouched-files
- question_id: pull-brings-commits-not-untouched-files
- rep: no
- verdict: pass
- answer: "pull brings latest commit from origin; same lines → Git stops, won't choose"
- reason: "not a silent overwrite of your edits"
- gap: "none"
- correction: "none"

## 2026-12-03 fetch-updates-the-remote-bookmark
- question_id: fetch-updates-the-remote-bookmark
- rep: no
- verdict: miss
- answer: "fetch updates files from origin; no change to origin/working"
- reason: "repair: pull merges into the checked-out branch"
- gap: "thought fetch rewrites files; missed that fetch moves the origin/working bookmark"
- correction: "Fetch downloads commits and moves the laptop's origin/* bookmarks. Folder files stay on the checked-out branch. Pull is fetch plus that merge."

## 2026-12-04 fetch-updates-the-remote-bookmark
- question_id: fetch-updates-the-remote-bookmark
- rep: no
- verdict: pass
- answer: "origin/working bookmarks updated; commit not merged into local files"
- reason: "fetch doesn't merge or pull"
- gap: "none"
- correction: "none"

## 2026-12-04 feature-reaches-main-without-working
- question_id: feature-reaches-main-without-working
- rep: no
- verdict: pass
- answer: "Don't commit to working first. git push origin feature"
- reason: "feature is its own branch with its own directory; can go straight to origin"
- gap: "none"
- correction: "none"

## 2026-12-04 checkout-does-not-fetch
- question_id: checkout-does-not-fetch
- rep: no
- verdict: pass
- answer: "local main"
- reason: "not fetching or pulling from origin; switching files to local main"
- gap: "none"
- correction: "none"

## 2026-12-04 origin-is-the-github-remote
- question_id: origin-is-the-github-remote
- rep: no
- verdict: pass
- answer: "origin is GitHub; pull updates local working"
- reason: "pull from GitHub updates local files to that latest commit"
- gap: "none"
- correction: "none"

## 2026-12-04 merge-joins-with-two-parents
- question_id: merge-joins-with-two-parents
- rep: no
- verdict: pass
- answer: "combines local working with origin/main; GitHub main doesn't move"
- reason: "merging locally; GitHub main moves when you merge on GitHub"
- gap: "none"
- correction: "none"

## 2026-12-04 checkout-is-the-branch-this-folder-shows
- question_id: checkout-is-the-branch-this-folder-shows
- rep: no
- verdict: pass
- answer: "working has the commit locally only; checked out = which branch this folder shows"
- reason: "not pushed or merged on GitHub; checked out is the version/branch you're working in"
- gap: "none"
- correction: "none"

## 2026-12-04 branch-is-a-label-on-a-commit
- question_id: branch-is-a-label-on-a-commit
- rep: no
- verdict: pass
- answer: "working points at the new commit; feature stays on the old one"
- reason: "they are separate branches"
- gap: "none"
- correction: "none"

## 2026-12-04 commit-records-what-was-staged
- question_id: commit-records-what-was-staged
- rep: no
- verdict: pass
- answer: "commit with nothing staged records nothing; -A stages all updates, add STATUS.md only that file"
- reason: "I explained it; override from repaired"
- gap: "none"
- correction: "none"

## 2026-12-04 pull-follows-the-checked-out-branch
- question_id: pull-follows-the-checked-out-branch
- rep: no
- verdict: pass
- answer: "looks at working (checked out); folder does not switch to main"
- reason: "I explained it"
- gap: "none"
- correction: "none"

## 2026-12-04 open-pr-follows-the-branch
- question_id: open-pr-follows-the-branch
- rep: no
- verdict: pass
- answer: "PR updates with new commit; main unchanged until merge"
- reason: "I explained it"
- gap: "none"
- correction: "none"

## 2026-12-04 branch-is-not-a-folder
- question_id: branch-is-not-a-folder
- rep: no
- verdict: pass
- answer: "no new directory; files stay in f1-data-engineering"
- reason: "I explained it; override from repaired"
- gap: "none"
- correction: "none"

## 2026-12-04 pull-main-merges-into-working
- question_id: pull-main-merges-into-working
- rep: no
- verdict: pass
- answer: "local features.py stays; local dimensions.py updates from main; GitHub main unchanged"
- reason: "I explained it"
- gap: "none"
- correction: "none"

## 2026-12-04 checkout-vs-pull
- question_id: checkout-vs-pull
- rep: no
- verdict: pass
- answer: "checkout main switches local files to local main; pull stays on current branch"
- reason: "I explained it; override from repaired"
- gap: "none"
- correction: "none"

## 2026-12-04 conflict-stops-until-you-commit
- question_id: conflict-stops-until-you-commit
- rep: no
- verdict: pass
- answer: "same-line conflict between local and origin file; resolve before merge can finish"
- reason: "I explained it"
- gap: "none"
- correction: "none"

## 2026-12-04 worktree-keeps-uncommitted-work
- question_id: worktree-keeps-uncommitted-work
- rep: no
- verdict: pass
- answer: "in one folder you commit/stash/abandon before switch; with worktree edits stay in branch1 folder while branch2 has its own folder"
- reason: "I explained it"
- gap: "none"
- correction: "none"

## 2026-12-04 worktree-push-names-its-branch
- question_id: worktree-push-names-its-branch
- rep: no
- verdict: pass
- answer: "push origin main does not publish feature commit; push origin feature publishes it"
- reason: "I explained it"
- gap: "none"
- correction: "none"

## 2026-12-04 worktree-one-branch-one-checkout
- question_id: worktree-one-branch-one-checkout
- rep: no
- verdict: pass
- answer: "cannot check out working twice; needs a new branch for the new worktree folder"
- reason: "I explained it; override from repaired"
- gap: "none"
- correction: "none"

## 2026-12-05 leader-max-needs-over
- question_id: leader-max-needs-over
- rep: no
- verdict: pass
- answer: "max only sees that driver's sum; need max(sum(points)) over ()"
- reason: "plain max after group by is per driver; empty window sees every grouped row"
- gap: "none"
- correction: "none"

## 2026-12-05 accept-merges-the-worktree-branch
- question_id: accept-merges-the-worktree-branch
- rep: no
- verdict: miss
- answer: "git pull remote agent-check; hand copy skips history"
- reason: "did not know merge; asked for coach"
- gap: "said pull remote instead of git merge agent-check"
- correction: "git merge agent-check in the working folder; hand copy never puts the commit on a branch"

## 2026-12-05 accept-merges-the-worktree-branch
- question_id: accept-merges-the-worktree-branch
- rep: yes
- verdict: pass
- answer: "git merge agent-check; hand copy does not move the commit"
- reason: "merge brings agent-check onto working; hand copy leaves commit off the branch"
- gap: "none"
- correction: "none"

## 2026-12-05 rebase-replays-your-commits
- question_id: rebase-replays-your-commits
- rep: no
- verdict: pass
- answer: "rebase moves commits, one history; merge moves commits, two histories; new commits on top"
- reason: "I explained it; override from repaired"
- gap: "none"
- correction: "none"

## 2026-12-05 worktree-commit-stays-in-its-folder
- question_id: worktree-commit-stays-in-its-folder
- rep: no
- verdict: pass
- answer: "original folder unchanged on its branch; feature has the new commit and its own directory"
- reason: "each worktree folder has its own branch; commit lands on feature"
- gap: "none"
- correction: "none"

## 2026-12-08 accept-merges-the-worktree-branch
- question_id: accept-merges-the-worktree-branch
- rep: no
- verdict: pass
- answer: "git merge agent-check; hand copy loses history"
- reason: "override from repaired; wrong folder context, not the merge idea"
- gap: "none"
- correction: "none"

## 2026-12-08 origin-is-the-github-remote
- question_id: origin-is-the-github-remote
- rep: no
- verdict: pass
- answer: "GitHub is origin/remote; laptop local; pull brings working down from GitHub"
- reason: "origin is GitHub; git pull origin working updates laptop from GitHub working"
- gap: "none"
- correction: "none"

## 2026-12-08 checkout-does-not-fetch
- question_id: checkout-does-not-fetch
- rep: no
- verdict: pass
- answer: "Local main"
- reason: "checkout switches local branch files reflect; does not pull or merge from GitHub"
- gap: "none"
- correction: "none"

## 2026-12-08 feature-reaches-main-without-working
- question_id: feature-reaches-main-without-working
- rep: no
- verdict: pass
- answer: "no working first; git push origin feature"
- reason: "commit already on feature; push publishes feature; PR merge can update GitHub main"
- gap: "none"
- correction: "none"

## 2026-12-08 fetch-updates-the-remote-bookmark
- question_id: fetch-updates-the-remote-bookmark
- rep: no
- verdict: pass
- answer: "bookmarks updated, files unchanged; origin/working reflects latest at fetch"
- reason: "override from repaired; fetch moves bookmark, folder stays put"
- gap: "none"
- correction: "none"

## 2026-12-08 worktree-push-names-its-branch
- question_id: worktree-push-names-its-branch
- rep: no
- verdict: pass
- answer: "push origin main sends laptop main, not feature; push origin feature publishes feature"
- reason: "command names the branch; feature needs push origin feature"
- gap: "none"
- correction: "none"

## 2026-12-11 worktree-one-branch-one-checkout
- question_id: worktree-one-branch-one-checkout
- rep: no
- verdict: pass
- answer: "A new worktree is created from the working branch; repair: it doesn't because you didn't give it a new name"
- reason: "override from miss; command fails without a new branch name — working already checked out"
- gap: "none"
- correction: "none"

## 2026-12-11 leader-max-needs-over
- question_id: leader-max-needs-over
- rep: no
- verdict: pass
- answer: "Max only sees the grain by driver_id; needs max(sum(points)) over() - sum(points)"
- reason: "plain max sees that driver's grain; window over() sees every driver"
- gap: "none"
- correction: "none"
