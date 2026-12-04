---
name: refactor
description: Use when changing the structure of code without changing what it does ("refactor", "clean up", "extract", "move", "rename", "split this module", "remove duplication").
---

# refactor: same behavior, better shape

A refactor changes no behavior, so the tests that pass before pass after, untouched.
Its commits use the `refactor` type (or the project's equivalent), and its pull request
has nothing a user notices.

Read the project's rules first (`AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`); they win
over this skill. Outside `lfg`, the usual task rules apply: find or open the issue,
branch from the base branch, and open a draft at the end.

## Steps

1. **Pin the behavior.** Run the tests of the code you will touch, and read them. Where
   the code you move has no test, write one first, against what it does now, and commit
   it on its own (`test(<scope>): …`). It passes, so `git bisect` stays clean.

2. **Pick the moves.** Name each one: extract, inline, move, rename, split, merge
   duplicates. One kind of move per commit, so each diff reads at a glance. A refactor
   that needs a behavior change is two pull requests: the refactor, then the change on
   top (the `stack` skill when the second needs the first unmerged).

3. **Move in small steps**, with the tests green after each:
   - **Moving code:** put shared code where every caller can reach it, following the
     project's package boundaries. Don't create a cycle between packages.
   - **Renames:** to the project's glossary or domain words, if it has one. A renamed
     public API, CLI flag, config key, environment variable, URL or stored file is a
     **breaking change, not a refactor**: keep the old name working (an alias, a
     fallback read) or treat it as its own change with the user's yes.
   - **Splitting a module:** keep its public items reachable from the old place
     (re-export), so callers don't change in the same commit.
   - **Conditional code:** code behind a feature flag, build tag or platform check
     stays behind it. Build the configurations it affects.
   - **Removing duplication:** only when the copies change for the same reason. Two
     similar functions with different owners can stay two.

4. **Check.** The `lfg` skill's `scripts/checks.sh --run`, or the project's own check
   command, and the tests from step 1, which still pass without edits. A test you had
   to change means behavior changed: find out why.

5. **Format** with the project's formatter, the way its hooks or CI run it, and only
   the files you touched.

## Don't

- Mix a refactor with a fix or a feature in one pull request.
- Reformat or reorder code you are not moving: it hides the real diff.
- Add an abstraction with one user "for later".
- Touch code the project marks as off-limits for agents, or copy code across a license
  boundary.
