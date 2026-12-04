---
name: stack
description: Use when new work needs a pull request that is not merged yet ("stack on", "build on top of PR 123"), or when changing, syncing or untangling a chain of stacked pull requests.
---

# stack: pull requests that build on each other

A stack is a chain of pull requests, each based on the branch below it. It keeps
reviews small while work continues. It also multiplies rebases, so stack only when
you must. If the project documents stacking (`CONTRIBUTING.md`), its rules win.

## Before you stack

- **Does it depend on it?** If the new work doesn't need the unmerged change, branch
  from the base branch instead, so each can merge alone.
- **Is the lower pull request settled?** If its approach is still under discussion,
  wait: a change there rewrites everything above.
- **Depth:** about four at most. Get the bottom ones merged first.
- **Read the lower one:**

  ```sh
  gh pr view <number> --json headRefName,baseRefName,state,isCrossRepository
  ```

  A pull request from a fork (`isCrossRepository: true`) can't be a base on this
  repository: wait for it, or ask its author.

## Build on it

With Git:

```sh
git fetch origin
git switch -c <type>/<topic> origin/<lower branch>
git push -u origin HEAD
gh pr create --draft --base <lower branch> --title "<full title>" --body-file -
```

End the description with `Stacked on #<number>.` so reviewers read the lower one first.

With the `gh stack` extension (optional; `gh extension list` shows it), only when the
lower branch is yours: its state may be shared with other worktrees on this machine,
so don't adopt someone else's branch. Create the pull requests yourself with
`gh pr create` and the full template, then link them with the extension; don't let a
tool open them with generated titles.

## Before any rebase

On a shared machine, branches belong to more than one worktree or agent. Check what a
rebase would move:

```sh
git for-each-ref --contains <base> --format='%(refname:short)' refs/heads
git worktree list
```

`git rebase --update-refs` moves **every** branch in the range, including someone
else's. If the list holds a branch that is not yours, rebase without `--update-refs`
and move your branches one at a time. A branch checked out in another worktree is
skipped without a warning. Push a rebased branch with `--force-with-lease`, never
`--force`.

## When the bottom one merges

1. Fetch, and take the merged head from GitHub, not your local branch.
2. Move the next branch onto the base branch, dropping the merged commits:

   ```sh
   git fetch origin
   git rebase --onto origin/HEAD <old lower branch head> <next branch>
   git push --force-with-lease
   ```

3. Point the next pull request at the base branch if GitHub didn't:
   `gh pr edit <next number> --base <base branch>`.

## Never

- Merge a pull request; that is a person's job.
- Merge a pull request into the branch below it: its title never reaches the base
  branch, and the changelog loses it.
