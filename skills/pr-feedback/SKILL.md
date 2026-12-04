---
name: pr-feedback
description: Use when a pull request has review comments to answer - from a person or a review bot such as Greptile, CodeRabbit, Copilot or cubic - or the user asks to address feedback, handle PR comments or resolve threads.
---

# pr-feedback: answer every comment

Every comment gets an answer: a pushed fix, or a reply with the reason you won't.
**Resolve only the threads a pushed commit fixed.** A declined one stays open, with
your reason, for the reviewer to close.

The project's rules (`AGENTS.md`, `CONTRIBUTING.md`) win where they say how review
works here.

## Steps

1. **Fetch the open threads** with `scripts/threads.sh` in this skill's folder:

   ```sh
   sh <this skill>/scripts/threads.sh [<pr>]   # unresolved: thread id, file:line, each comment and its id
   gh pr view <pr> --comments                  # review summaries and top-level comments
   ```

   Bots often put a severity or confidence score in their summary; read it. Done
   when you have every unresolved thread and every summary.

2. **Judge each comment** on the code, not on who wrote it. Read the lines and what
   calls them.
   - Real problem → fix.
   - Wrong → decline with a reason a reviewer can check: "`size` is never 0 here:
     `new` rejects it at line 40."
   - Real but out of scope → decline, open an issue for it, and link it in the reply.
   - A style preference the project's rules don't back → your call; say which.
   If the user told you a comment is wrong, check it anyway; if the reviewer is
   right, tell the user before you decline. Done when each thread has a verdict.

3. **Fix**, one commit per comment or per related group. Run the checks (`lfg`'s
   `scripts/checks.sh --run`) and the `anti-slop` pass, then push. Replies are short
   and specific too. Never `--no-verify`.

4. **Right after the push**, resolve the fixed threads and reply on the declined ones:

   ```sh
   sh <this skill>/scripts/threads.sh resolve <thread id>
   sh <this skill>/scripts/threads.sh reply <pr> <comment id> "<reason>"
   ```

   On a fixed thread, a one-line reply with the commit ("Fixed in abc1234") helps a
   person reviewing later. Done when no thread is unanswered.

5. **Update the description** where it describes the change, so it matches the pull
   request as it now is. Replace text; never append a log of rounds.

6. **Next round.** Many bots review again on each push; others need a request (a
   comment such as `@greptileai`, `@coderabbitai review`, or a re-request in the
   reviewers list: read the bot's own summary comment for how). Repeat from step 1
   for new comments. Done when every thread is resolved by a fix or answered with a
   reason, and the required checks pass (`ci-red` if not).

## Notes

- A red check and open comments at once: fix the check first, then the comments,
  and push them together when you can.
- A 👍 or 👎 on a bot's comment teaches some bots; use them on comments that were
  notably useful or wrong.
- A bot comment that keeps coming back and is wrong for this repository may need a
  rule in the bot's config: suggest it to the user, don't change it on your own.
- Never resolve a thread someone else opened without a fix, never approve, never
  dismiss a review.
