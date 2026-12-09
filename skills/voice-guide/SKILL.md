---
name: voice-guide
description: Use when a project has no written voice or style guide for its posts, blog and site copy, when drafts keep sounding different from each other, or when the user says "write down our voice", "brand voice", "tone of voice" or "style guide". Builds VOICE.md from the project's own writing.
---

# voice-guide: write down how the project already sounds

Every writing skill in this pack (`social-post`, `blog-post`, `launch-post`,
`newsletter`, `repurpose`, `proofread`) reads the project's voice guide first. A
voice guide is a short list of rules with real examples, taken from writing the
project already likes. It is not a list of adjectives ("friendly, bold, human").
Those describe a feeling; nobody can check a draft against them.

If the project already has a guide (`VOICE.md`, `STYLE.md`, `docs/brand*`,
`docs/style*`, a "writing" section in `CONTRIBUTING.md`), extend that file instead
of starting a second one.

## Steps

1. **Collect samples.** Take at least ten pieces from at least three places: the
   site's home page, the README, the changelog or release notes, past blog posts,
   past social posts the user points to, interface text. Ask the user which ones
   they are proud of and which ones they would never write again. Done when you
   have the samples in hand, with the bad ones marked.

2. **Read for patterns you can check.** For each item below, write what the good
   samples do and quote one line that shows it:

   | Look at | Questions |
   | --- | --- |
   | Person | "we" or the product's name? "you" for the reader? |
   | Sentences | Average length. One idea each, or long and winding? |
   | Headlines | Sentence case or Title Case? Do they end with a period? |
   | Punctuation | Em dashes, exclamation marks, semicolons, `…` or `...`, the Oxford comma |
   | Emoji and hashtags | Never, in some places, or everywhere? |
   | Numbers | Digits or words? Units? Are claims backed by a number and a method? |
   | Humor | None, dry, or playful? Where is it allowed? |
   | Claims | Do they compare with competitors? Do they admit limits and bugs? |
   | Words | Product terms (one word per thing) and words the project never uses |
   | Spelling | US or UK English? Other languages the site ships in? |

   Done when each row has a rule and a quoted line, or "no pattern yet".

3. **Write the guide** in the shape below, in the project's own voice. Keep it
   under two pages; nobody reads a long one. Done when every rule has an example.

4. **Test it.** Take one of the bad samples and rewrite it using only the guide.
   If you needed a rule the guide lacks, add it. Done when the rewrite passes the
   guide and the user agrees it sounds like them.

5. **Ship it** in a pull request with the `docs` skill, and add one line to
   `AGENTS.md` or `CLAUDE.md` if the project has one: "Writing for people outside
   the repo follows VOICE.md." Run the `anti-slop` pass on the guide.

## The shape of VOICE.md

```markdown
# Voice

One sentence on who we write for and what they want from us.

## Rules
1. <Rule>. Example: "<quoted line from the project>"
2. ...

## Words
| We say | We don't say |
| --- | --- |
| worktree | workspace, sandbox |

## Never
- <things the project never does: emoji in headlines, "we're thrilled", ...>

## Per channel
- Blog: ...
- X / Bluesky / Mastodon: ...
- LinkedIn: ...
- Newsletter: ...

## Before and after
> <a bad line>
> <the same line in our voice>
```

## A worked example

From a developer tool whose site reads plain and calm:

- **Headlines are short, sentence case, and end with a period.** "Side by side,
  never in each other's way."
- **Say what it does, then stop.** "It tells you what happened. Nothing more."
- **Contrast instead of adjectives.** "A Rust app, not a web page."
- **Numbers carry the claim, and the method sits next to them.** "309 ms to open
  a project. Lower is better. How we measured."
- **Admit what went wrong.** A benchmark post lists the bug it found in its own
  app, and the fix.
- **No emoji, no em dashes.** Separators are commas, periods and ` · `.
- **One word per thing.** The app says "worktree" everywhere, never "sandbox".

## Done when

The guide exists in the project's docs, every rule has a real example, one bad
sample was rewritten with it, and the agent rules point to it.
