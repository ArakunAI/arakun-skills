---
name: spike
description: Use when the user wants a quick throwaway experiment or prototype to learn whether something works ("spike", "prototype", "try it quickly", "is it possible to"), not code to keep.
---

# spike: learn fast, keep nothing

A spike answers one question ("does this library stream?", "how slow is a cold start?").
Its code is thrown away; what it taught is kept.

## Rules

- **Say the question first**, in one line, and what result would answer it. A spike
  with no question turns into a feature nobody planned.
- **Its own branch** from the base branch, so nothing leaks into real work:

  ```sh
  git fetch origin
  git switch -c spike/<topic> origin/HEAD
  ```

  No issue, no pull request, no tests unless a test is the fastest way to answer.
- **Time-box it.** Agree on the box with the user (an hour, ten tool calls). If the
  answer doesn't come, stop and say what you learned so far.
- **Shortcuts are fine** here: hard-coded values, prints, unwrapped errors, a copied
  example. The rules that protect other people still hold: no secrets in commits, no
  shared-state commands (`git stash`, `pkill -f`, `killall`), nothing pushed to a
  shared branch, and the project's license rules for copied code.
- **Measure, don't guess.** Run it: a script, a test, the app, a benchmark. Write down
  the numbers and the machine they came from.

## End

Report, in this order:

1. **The question.**
2. **The answer:** yes, no, or "it depends on X".
3. **The evidence:** numbers, output, a screenshot, the command that produced them.
4. **What a real version needs:** the parts the spike skipped (errors, tests,
   platforms, cleanup) and the risks it found.

Ask whether to keep the branch. Building it for real is new work, started with `plan`
or `lfg` from the base branch, not on the spike branch. Delete the spike branch when
the user is done with it (`git branch -D spike/<topic>`, and the remote one if you
pushed it).
