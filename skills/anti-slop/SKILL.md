---
name: anti-slop
description: Use when about to commit or opening a pull request, and when the user calls something slop, verbose, wordy or AI-sounding - code, comments, docs, commit messages, issue and pull request text. Lists suspect lines with a script, then rewrites them.
---

# anti-slop: every line earns its place

Slop is text or code that looks like work but tells the reader nothing: filler words,
comments that repeat the code, abstractions with one user, a pull request body that
replays the session. It costs every reader time, and reviewers learn to skim
everything you write.

Run this pass on your own diff before every commit that leaves your machine. `lfg`,
`review`, `debug`, `tdd` and the other modes call it at that point. The project's own
style rules (`AGENTS.md`, `CONTRIBUTING.md`, a style guide) win over this skill.

## The pass

1. **List the suspects** with `scripts/slop-check.sh` in this skill's folder:

   ```sh
   sh <this skill>/scripts/slop-check.sh            # lines this branch adds
   sh <this skill>/scripts/slop-check.sh --commits  # its commit messages
   gh pr view --json body --jq .body | sh <this skill>/scripts/slop-check.sh --text -
   ```

   It compares against `origin/HEAD` and skips lockfiles, `dist/` and `vendor/`. A
   project adds its own banned words in `.slop-words` at the repository root, one
   extended regex per line. Each hit is a question, not a verdict: rewrite it, or
   keep it when the word is the right one (a quoted label, a technical term).
   Done when every hit is rewritten or kept on purpose.

2. **Read the diff as a reviewer** (`git diff origin/HEAD...`) for what a script
   can't see, and rewrite each case into the shape below. Done when the diff reads
   like the code and docs around it.

## What it should look like

**Prose** (docs, commits, issues, pull requests, comments):
- One idea per sentence; the subject is the thing, not "this PR" or "I".
- Concrete names: the command, the file, the setting, the platform.
- Facts, then what the reader can do. Stop when that is said.
- A commit body says the why the diff can't show, nothing it can.
- Lists only for parallel items; a sentence for one thing.

**Comments** say why: the constraint, the bug it avoids, the platform quirk, the
issue number. A comment that restates the next line goes. A long explanation of an
obvious line means the code needs a better name instead.

**Code** is the smallest that does the job:
- No helper, interface or config option with one caller and no second one planned.
- No checks for states that can't happen. An error the caller can't act on is
  propagated with context, not logged and swallowed.
- No leftovers: debug prints, commented-out code, stubs outside tests, unused
  parameters, lint suppressions without a comment saying why.
- Names from the project's vocabulary, not `data`, `info`, `helper`, `manager`, `util`.
- Tests assert behavior, not that a mock was called.
- No duplicate of a helper the codebase already has: search before you write one.

**Pull request body** follows the project's template, in about 150 words: who is
affected and what was wrong; what a person now sees; the commands actually run. No
headings with nothing under them, no summary of the summary, no emoji the template
doesn't use.

**Facts you don't have** (rewriting someone else's text, a test nobody ran) are
never invented: ask, or leave a `[bracketed]` gap and say so.

## Before and after

> This PR introduces a robust and seamless mechanism to ensure the terminal tab name
> is properly preserved across window resize events, enhancing the user experience.

> The terminal tab kept its name until the window was resized, then showed the shell's
> default. Resizing now keeps the name. Linux and macOS.

```rust
// Check if the title is empty
if title.is_empty() {
```

```rust
// macOS sends a resize before the first title, so an empty one is not a reset.
if title.is_empty() {
```

## Done when

`slop-check.sh` exits 0, or every remaining hit is a word you kept on purpose, and
the diff reads like the code and docs around it.
