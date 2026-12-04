---
name: explore
description: Use when the user asks how something in the codebase works, where code lives, or why it behaves a certain way ("how does X work", "where is", "why does"), and no change is wanted yet.
---

# explore: answer from the code

Read only: no edits, no issue, no branch. Answer the question asked, with the code to
back it.

## Where to look

Start broad, then follow the code:

- **The map:** `README.md`, `AGENTS.md`, `CLAUDE.md`, `ARCHITECTURE.md`,
  `CONTRIBUTING.md`. They often name the packages and what each owns.
- **The words:** the project's glossary or domain words, if it has one. Use them in
  the answer.
- **The why:** decision records (`docs/adr/`, `docs/decisions/`, RFCs) and design
  docs under `docs/`.
- **The entry points:** `main` functions, the CLI or route definitions, the
  `package.json` / `Cargo.toml` / `pyproject.toml` / `go.mod` that says what builds.
  Trace from the entry point to the code in question.
- **The search:** `git grep -n '<symbol>'` for uses; the definition before the callers.
- **The history:** for why a line is the way it is:

  ```sh
  git log --oneline -S '<symbol>' -- <path>   # commits that added or removed it
  git blame -L <start>,<end> <path>
  gh pr view <number>                         # the pull request behind a commit
  ```

- **Conditional code:** feature flags, build tags, `#ifdef`, `cfg(...)`, environment
  checks. Say which configuration the answer holds for.

A broad sweep over many folders is a job for a search subagent, if you have one: keep
the conclusion, not the file dumps.

## Answer

Lead with the answer in a sentence or two. Then the path through the code as
`file:line` references, in the order it runs. Use the project's words. Say what you
did not check (a platform, a configuration, code behind a flag). When a diagram
explains a flow across modules better than prose, draw one.

If the question turns into a change, say which skill fits (`debug`, `tdd`, `plan`,
`refactor`) and ask before switching.
