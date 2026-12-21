## Git workflow

- Default to a feature branch + PR for any change; do not commit directly to
  `main` unless explicitly re-authorized for a specific batch.
- When working through more than one independent fix/feature, commit **one
  logical change at a time**: make the change, verify it for real (render,
  lint, and test, not assumption), stage it, show the diff, propose a commit
  message, and wait for explicit approval before running `git commit`. Don't
  bundle unrelated fixes into one commit, even if it's faster. It's fine to
  bundle a fix with file(s) it's obviously coupled to (e.g. a new file plus
  the config change needed to lint it).
- When separate fixes will each be reviewed/merged independently (not as a
  stacked series), give each one its own branch off `main` rather than
  stacking multiple commits on one branch so they can land in any order
  without one PR depending on another. Before creating each new branch,
  `git checkout main && git pull` first.
- After each commit+push, wait until I've merged that commit to `main` before
  starting the next change: check `origin/main` for it, then pull `main` and
  branch (or rebase any in-progress branch) from there. Don't stack a branch
  on an unmerged one to get ahead.
- Proposing a commit message inside a longer summary is **not** approval to
  commit. Print the full proposed message as its own block (e.g. a code
  fence), then wait for a distinct yes, don't infer approval from the
  absence of an objection to a summary that already contains the message.
- Push the branch immediately after every `git commit`. No separate
  confirmation needed for the push itself. Opening the PR is still a separate
  step, done only when asked (usually I open and merge the PR myself).
- As the final step before opening a PR, or before telling me a branch is
  ready for one, bring the branch up to date with the default branch (`main`
  or `master`): run `git fetch origin`, rebase onto `origin/<default>`,
  re-verify if the rebase pulled in new commits, and push with
  `git push --force-with-lease`. If the rebase hits conflicts, stop and show
  them to me instead of resolving them on your own.
- After a commit+push, if there's no more queued work on that branch, switch
  back to `main` (and `git pull`) rather than leaving the session sitting on a
  finished feature branch.
- Never add a `Co-Authored-By` trailer (or any other AI-attribution line) to
  commit messages; author commits as mine alone.
- Default a new git repository's initial branch to `main`, never `master`.
- Commit messages should follow Conventional Commits
  (commitlint/config-conventional) by default. A project's own AGENTS.md/CLAUDE.md
  convention takes precedence when it specifies one.
- Never state a PR's or branch's status (open, merged, closed, pending) from memory or from
  earlier in the session. Check it with `gh pr view <number> --json state,mergedAt` in the same
  turn, right before you report it, and report what that returns. This includes any summary
  of what's still open at the end of a task.
