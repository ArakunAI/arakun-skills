---
name: ci-red
description: Use when a check on a pull request or a workflow on the default branch has failed, or the user asks why CI is red, why a check fails, or to fix the build. Reads the log first, sorts the failure, and fixes within a fixed budget.
---

# ci-red: a failed check

Read the failure before you change anything. Budget: **one** rerun for a failure that
is not the change's fault, and **two** fix-and-push rounds for the red check. Past
that, stop and report.

With review comments open too (`pr-feedback`): fix the red check first, then the
comments, and push them together when you can. A bot re-reviewing a push does not
count against the budget.

## Steps

1. **Name the check.** Take the names from GitHub; never guess them.

   ```sh
   gh pr checks <number>                  # without a number: this branch's pull request
   gh run list --branch <default branch> -L 10
   ```

   A check from another service (Vercel, Netlify, a review bot) links to its own
   page; read it there.

2. **Read the log** of the failed job, from the first error, not the last line:

   ```sh
   gh run view <run id> --log-failed | grep -nE 'error|Error|FAILED|FAIL|panicked|exit code' | head -50
   ```

   Then the step that failed in `.github/workflows/<file>.yml`: its command is what
   you will run locally. Done when you can quote the first error.

3. **Sort it:**

   | Looks like | It is | Do |
   | --- | --- | --- |
   | lint or format on lines the pull request changed | the change | fix |
   | a test the pull request touches, or its module | the change | fix (`debug` if not obvious) |
   | a type check or build error | the change | fix |
   | pull request title or commit message lint | the title or a commit | read the rule in the workflow, then `gh pr edit --title "<new>"`; a commit needs a rebase only if the rule checks commits |
   | a changelog or release-notes check | a missing entry | add it as the project's docs say |
   | secret scanner (TruffleHog, Gitleaks) | a secret, or a fake one | a real one: remove it and tell the user to rotate it; a fake one: the scanner's ignore comment |
   | dependency audit or license check | a dependency, advisory or license | `deps`; a new license needs the user |
   | broken doc link | a moved file or heading | fix the link |
   | runner lost, network or registry timeout, rate limit, cancelled job | not the change | one rerun: `gh run rerun <run id> --failed` |
   | the same failure on the default branch | not the change | say so on the pull request with the run link; don't fix it here |

   A test that fails sometimes is a bug in the test or the code: find which with
   `debug` before you call it a flake.

4. **Reproduce locally** before you push a fix: the command from the workflow step,
   or `lfg`'s `scripts/checks.sh --run`. Build with the same flags, versions and
   environment variables the workflow sets. A job you can't run here (macOS, a GPU,
   a secret): read the log closely and say so in the pull request.

5. **Fix, commit, push**, then wait:

   ```sh
   gh pr checks --watch --fail-fast
   ```

   Done when every required check passes. A draft you were taking to ready then
   gets `gh pr ready`.

## Out of budget

Comment on the pull request: the check, the first error, what you tried, and what you
think is wrong. Tell the user. Don't mark the pull request ready, don't skip or
disable a failing test to get green, don't edit the workflow to make it pass, and
never rerun past the budget hoping for luck.

## On the default branch

A red workflow on the default branch after a merge: find the commit that broke it
(`gh run list --workflow <name> --branch <default branch>`, the first red run), open
a bug issue with the run link and that commit, and fix it in its own pull request.
