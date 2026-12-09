---
name: proofread
description: Use when checking text before it is published or sent - a social post, thread, blog post, newsletter, launch post, docs page, release notes or site copy - or when the user says "proofread", "check this", "typos", "fact-check" or "is this ready to post". Runs mechanical, fact, consistency, platform and safety checks, then fixes or reports.
---

# proofread: catch it before the reader does

A typo in a post gets screenshotted. A wrong number in a benchmark gets quoted
back for years. This pass reads a draft the way a careful stranger would, and
checks what that stranger can't: whether the facts are true.

The project's voice guide, glossary and style rules win over this skill. The
`anti-slop` skill covers filler and AI-sounding prose; this skill calls it.

## What to do with findings

- **Your own draft, or the user asked you to fix it:** fix it, then list what you
  changed and anything you could not check.
- **Someone else's text, or the user asked for a review:** don't edit. Quote the
  line, name the problem, give the rewrite. Most serious first.
- **Never invent a fix for a fact.** A number you can't confirm becomes a
  question for the author, not a different number.

## The passes

1. **Mechanics.** Run `scripts/proof-check.sh` in this skill's folder:

   ```sh
   sh <this skill>/scripts/proof-check.sh draft.md          # one or more files, - for stdin
   sh <this skill>/scripts/proof-check.sh --links draft.md  # also requests every URL
   ```

   It lists repeated words, dashes, `...`, double spaces, space before
   punctuation, exclamation marks and unbalanced brackets. It finds leftover
   placeholders (`TODO`, `[insert link]`, `{{name}}`), sentences over 30 words,
   Title Case headings and mixed straight and curly quotes. When `aspell` or
   `hunspell` is installed, it lists words it can't spell. Project names and terms it should accept go
   in `.proof-words` at the repository root, one per line. Each hit is a
   question: fix it, or keep it on purpose. Done when every hit is handled.

2. **Filler.** Run the `anti-slop` pass on the text
   (`slop-check.sh --text <file>`). Done when every hit is rewritten or kept on
   purpose.

3. **Facts.** List every checkable claim: numbers, versions, dates and weekdays,
   prices, names and titles of people, product names, quotes, comparisons,
   "first" and "only" claims. Trace each to its source (changelog, release, docs,
   benchmark data, the person quoted). Check that the date's weekday is right and
   that "today" or "this week" will still be true when it goes out. Done when each
   claim has a source, or is marked for the author.

4. **Links and commands.** Every link opens the page it promises (the `--links`
   run, then open the ones that redirect or block bots by hand). Every command
   and code sample runs as shown on the version the text is about. Done when each
   link and command was tried, or is listed as not tried.

5. **Consistency.** One word per thing, matching the glossary. Names in their
   official case (see [checklist.md](checklist.md)). The same number written the
   same way everywhere. US or UK spelling, not both. The same headline style
   throughout. Done when a search for each variant finds only the chosen one.

6. **Platform fit.** For posts: run `scripts/post-length.sh` from the
   `social-post` skill against each platform. Check what shows before "more",
   hashtags in CamelCase, alt text on every image, captions on video, and that
   tagged accounts exist. For email: subject length and the plain-text version.
   For the blog: title, description and front matter like older posts. Done when
   each draft fits its channel.

7. **Safety.** Screenshots and code show no tokens, keys, emails, private repos,
   customer names or other people's messages. Nothing announces an unreleased
   feature or a date the user didn't approve. Claims about other products are
   current and sourced. Images and quotes are the project's own or have
   permission. Done when the user would be comfortable seeing it quoted out of
   context.

8. **Read it aloud,** start to finish, as the reader. Listen for sentences you
   stumble on, words that can be read two ways, a first line that doesn't make
   the point, and an ending that trails off. Done when it reads cleanly in one go.

## Report shape

When you report instead of fix, group by pass, most serious first:

```text
Facts
- "2.5× faster than X" - the benchmark table says 2.46×; write "about 2.5×".
Links
- [the docs](https://example.com/docs/worktree) returns 404; the page is /docs/worktrees.
Mechanics
- line 12: "the the review pane" - repeated word.
```

End with what you could not check and why.

## Done when

`proof-check.sh` and the anti-slop pass are clean, or every remaining hit is kept
on purpose. Every fact has a source or is marked for the author. Every link and
command was tried. The text fits its channel, nothing private shows, and the
user has the list of changes or findings.
