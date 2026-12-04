---
name: handoff
description: Use when stopping before a task is done - end of day, out of context, blocked, or passing it to someone else ("hand off", "wrap up", "pick this up later") - so the next person or agent can continue.
---

# handoff: leave it ready to pick up

Whoever comes next reads the issue, the branch and the pull request. Put everything
they need there, not in this chat. With no issue yet, open one first: it is where the
handoff lives.

## Steps

1. **Save the work as a commit, never a stash.** A stash is local, easy to lose, and
   shared by every worktree of the repository. Look at `git status` first and add only
   the work: no scratch files, logs or anything with a secret in it.

   ```sh
   git add <the files>
   git commit -m "chore(<scope>): wip, <what state it is in>"
   git push -u origin HEAD
   ```

   Use a commit type the project's hooks accept, and don't skip the hooks with
   `--no-verify`. If they fail on half-done code, say which in the comment below.
   A squash-merged pull request keeps WIP commits off the base branch; if the project
   doesn't squash, say the branch needs a cleanup before merging.

2. **The draft.** With no pull request yet, open one as a draft so the branch has a
   home: the project's template as far as it goes, and `Refs #<n>` (not `Closes`,
   since it is not done). Never mark it ready.

   ```sh
   gh pr create --draft --title "<type>(<scope>): <what>" --body-file -
   ```

3. **Comment on the issue** (Linear `save_comment` when the Linear tools are there, or
   `gh issue comment <n> --body-file -`):

   ```markdown
   Stopped at: <the last thing that works, and the commit>
   Left: <the remaining steps, in order>
   Open questions: <what needs a decision, and from whom>
   Gotchas: <what cost time: a flaky test, a misleading name, a dead end ruled out>
   How to check: <the command that shows the current state>
   Branch: <branch>, draft #<number>
   ```

4. **Release the issue** so it doesn't look taken. In Linear: `assignee: null` and
   the team's "to do" state. With GitHub only:
   `gh issue edit <n> --remove-assignee "@me"`. Keep it assigned only if you will
   continue it yourself, and say when.

5. **Clean up** what you started: stop the processes you started, by their PID (never
   `pkill -f` or `killall`), and remove a temporary worktree you added
   (`git worktree remove <path>`).

6. **Tell the user** in two or three lines: where it stopped, and the link to the issue.

Done when someone who has never seen this chat can continue from the issue alone.
