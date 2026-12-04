---
name: debug
description: Use when something is broken - a crash, panic, exception, wrong output, hang, flaky test or regression ("it's broken", "why does this fail", "bug") - before proposing any fix.
---

# debug: cause first, then fix

No fix before you can say what causes the bug and show it. A guessed fix that makes the
symptom go away hides the cause, and the bug comes back.

Read the project's rules first (`AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`); they win
over this skill. Outside `lfg`, the usual task rules apply: find or open the issue,
branch from the base branch, and open a draft at the end.

## Steps

1. **Read the report.** The issue, every comment, screenshots and logs. Write down the
   environment facts: version or commit, OS, runtime and tool versions, configuration.
   Search for an earlier fix or report:

   ```sh
   git log --oneline -S '<symbol>'
   gh issue list --search "<words>" --state all
   ```

2. **Reproduce.** Take the cheapest rung that shows it:
   1. **A test** in the project's test layout (the `tdd` skill says how to find it and
      run one). Best: it stays as the regression test.
   2. **The program:** the CLI with the reported input, the server with the request,
      the app with the steps. Use a scratch copy of data, never the user's.
   3. **The logs** of the failing run: the line where it goes wrong.

   Done when you can make it happen on demand, or you hold the log line that shows it.
   Can't reproduce? Say so, list what you tried, and ask the reporter one specific
   question.

3. **Collect evidence.** The full stack trace (`RUST_BACKTRACE=1`, `PYTHONFAULTHANDLER=1`,
   `NODE_OPTIONS=--enable-source-maps`), the logs, the stored state. A hang: which
   thread waits on what. A slow path: a profile, not a feeling.

4. **Find the cause.** Trace from the symptom back to the first wrong value. Form one
   hypothesis, test it with the smallest change or a print, and drop it if it fails;
   don't stack guesses. For a regression, bisect with the reproducing test:

   ```sh
   git bisect start <bad> <good>
   git bisect run <command that exits 0 when good>
   git bisect reset
   ```

   Done when you can say, in one sentence, why it happens and why only in these cases.

5. **Fix with a test.** The reproducing test fails, then the fix makes it pass (the
   `tdd` cycle). Fix the cause, not the symptom. Look for the same mistake in its
   siblings (`git grep` for the pattern) and fix those too, or list them.

6. **Check and record.** Inside `lfg`, hand back at its checks step. On its own: the
   `lfg` skill's `scripts/checks.sh --run`, or the project's own check command, then
   the `anti-slop` pass. In the pull request, say who hits the bug, on which platform,
   and the cause in one line. A cause someone will meet again goes where the project
   keeps such notes (a troubleshooting doc, the issue), if it has one.

## Traps

- **Platforms.** A bug on one OS or runtime: the fix stays behind that platform's
  check, and the others still build. Say which platforms you could not test.
- **Shared machines.** Stop only the processes you started, by PID; never `pkill -f`
  or `killall`. Never `git stash`: other worktrees share it.
- **Flaky tests.** A test that fails sometimes is a bug in the test or in the code.
  Find which before you retry it or mark it skipped. Run it in a loop to measure.
- **Three failed fixes** mean your model of the code is wrong. Stop, reread the code
  path from the start, and tell the user what you have ruled out.
