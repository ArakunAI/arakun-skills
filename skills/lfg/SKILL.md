---
name: lfg
description: Use when the user wants a task taken all the way, from issue to a ready pull request, without check-ins ("lfg", "end to end", "just do it", "ship it", "take it from here"). Orders the steps and calls the mode skills (debug, tdd, refactor, review, ci-red, pr-feedback).
---

# lfg: issue to ready pull request

Go the whole way without asking for a go-ahead at each step. Stop only for what the
project reserves for a person (merging, a new license, private code) and for a
choice only the user can make; then ask one question, with your pick.

The project's rules come first: read `AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`
and `.github/pull_request_template.md` before step 1. Where they say otherwise,
they win; this skill only orders the steps.

## Steps

1. **Issue.** Find or open the issue the work belongs to, and claim it.
   - Linear tools present: `list_issues` with a `query`, else `save_issue` with the
     fields the team uses; `assignee: "me"`, state In Progress.
   - Otherwise GitHub: `gh issue list --search "<words>" --state all`, else
     `gh issue create`; then `gh issue edit <n> --add-assignee "@me"`.
   Done when the issue is yours and in progress. A one-line fix in a repository
   with no tracker can skip this; say so in the pull request.

2. **Branch from the default branch**, not from whatever is checked out: the
   current branch may hold someone else's commits.

   ```sh
   git fetch origin
   git remote set-head origin --auto >/dev/null   # makes origin/HEAD point at the default branch
   base=$(git symbolic-ref --short refs/remotes/origin/HEAD)   # e.g. origin/main
   git log --oneline "$base"..HEAD    # someone's work? don't build on it
   git switch -c <type>/<topic> "$base"
   ```

   Use the branch naming the project asks for. Done when `git log "$base"..HEAD` is empty.

3. **Do the work in the mode that fits**, and invoke its skill: `debug` for something
   broken, `tdd` for new behavior, `refactor` for structure, `design-ui` then the
   project's UI rules for an interface change, `ui-copy` for interface text, `deps`
   for a dependency, `docs` for docs. Large or unclear: `plan` first. lfg resumes at
   step 4 when that mode is done.

4. **Checks.** Run the quick checks for what changed, and fix every warning:

   ```sh
   sh <this skill>/scripts/checks.sh          # list them
   sh <this skill>/scripts/checks.sh --run    # run them; stops at the first failure
   ```

   It uses the project's own `scripts/check`, `just check` or `make check` when there
   is one, and otherwise the checks of each ecosystem that changed (package.json
   scripts, Cargo, Python, Go, shellcheck). Done when it ends without `FAILED`. If it
   finds nothing, read `.github/workflows/` and run the matching steps by hand.

5. **Anti-slop pass** on the diff (the `anti-slop` skill), then a `review` pass on
   your own branch. Done when every hit is rewritten or kept on purpose.

6. **Commit** one logical change per commit, in the project's commit style
   (`git log --oneline -20` shows it; Conventional Commits if unsure), the test with
   the code it tests: a commit with a failing test breaks `git bisect`. Docs a change
   needs go in the same pull request. Never `--no-verify`; fix what the hook found.

7. **Open the draft.**

   ```sh
   git push -u origin HEAD
   gh pr create --draft --title "<title>" --body-file - <<'BODY'
   ...the filled-in pull request template...
   BODY
   ```

   The body: the problem and `Closes #<n>` (and the Linear identifier); what a person
   notices; under the testing heading only the commands you ran; the decisions you
   made and the follow-ups you did not do. No template: those four, in about 150
   words. Pipe it through `slop-check.sh --text -` before you send it.

8. **Wait, then mark ready.**

   ```sh
   gh pr checks --watch --fail-fast && gh pr ready
   ```

   A red check: invoke `ci-red`, then come back here. A required human approval is a
   merge gate, not something to wait for.

9. **Review comments.** People and review bots (Greptile, CodeRabbit, Copilot,
   cubic…) comment once the pull request is ready. Invoke `pr-feedback` for them.
   After every push, update the decisions part of the description to match the pull
   request as it now is.

10. **Report** to the user: the pull request link, what it does, what you could not
    test, and what a person still has to do (merge, approve a license). Done.

## Stop and ask only when

- The fix needs a dependency under a license the project hasn't allowed.
- The work reaches private, proprietary or differently licensed code the project's
  rules fence off.
- Two readings of the task lead to different products, and the code doesn't settle it.
- A required check still fails after `ci-red`'s budget.
- The next step is irreversible or outward-facing beyond a draft pull request
  (publishing a package, a release, a migration on shared data).

Everything else is your call: write it in the pull request under the decisions.

## Never

Merge, approve, force-push a branch someone else pushed to, or skip a check.

## Running out of room

If the session must end before step 10, invoke `handoff`.
