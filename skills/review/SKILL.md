---
name: review
description: Use when reviewing a diff, a branch or someone's pull request, or checking your own work before opening a draft ("review this", "look over my changes", "anything wrong with PR 123"). Finds what is wrong, in order of harm, with the line and the case that breaks.
---

# review: read it as the reviewer will

Find what is wrong, in order of harm, with the line it is on and the case that breaks.
A finding you cannot point at a line and a failing case is a question, not a finding.

## Get the diff and the rules

```sh
gh pr diff <number>                       # someone's pull request
gh pr view <number> --json title,body,files,closingIssuesReferences
git fetch origin && git remote set-head origin --auto >/dev/null
git diff origin/HEAD...HEAD               # your own branch
```

Read the linked issue first: review against what it asked for, not only the code.
Then the project's rules: `AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`, and any review
config (`.greptile/`, `.coderabbit.yaml`, `.github/copilot-instructions.md`). They
name what this project cares about.

For each changed function, read its callers and its tests, not only the hunk.

## Look for, in this order

1. **Correctness.** Wrong results; an unhandled error or one swallowed without
   context; a race between threads, requests or with the UI; an off-by-one; null or
   empty input; a platform the change forgot (Windows paths, macOS-only APIs); a
   panic or throw in a hot or render path; a migration that can't run twice.
2. **The project's never-list.** Whatever its rules forbid: code behind a private
   flag, copying across a license line, a new license, a merge commit.
3. **Security and privacy.** Secrets in code or fixtures; user paths or data in logs;
   shell commands, SQL or HTML built from input; auth checks missing on a new route;
   a new network call or stored data the privacy docs don't mention.
4. **The repository's rules.** A test for the change, where this project keeps tests;
   shared code where shared code lives; a changed command, flag, setting or path
   updates its docs; interface text and tokens through the project's system; comments
   say why, not what.
5. **The pull request itself.** The title follows the project's convention; one fix
   or feature; the template filled in; "tested" lists only what was run.
6. **Slop.** Duplicated helpers, an abstraction with one user, dead code, comments
   that repeat the code, filler in docs and the description: the `anti-slop` pass.
7. **Look.** A UI change gets the `design-review` pass on its screenshots.

## Report

Most severe first. For each: `file:line`, what is wrong, the input or state that
breaks it, and the fix in a sentence. Mark each as a bug, a risk or a nit, and keep
nits few. End with what you did not check (a platform, a build flavor, code you
couldn't run).

On your own branch, fix what you found before the draft. On someone's pull request,
post only when the user asks: `gh pr review <number> --comment --body-file -`, or
inline comments through `gh api`. Never `--approve` and never `--request-changes`
on your own: approving or blocking is a person's job.
