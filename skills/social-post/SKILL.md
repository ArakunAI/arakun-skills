---
name: social-post
description: Use when writing a post for X, Bluesky, Mastodon, Threads, LinkedIn, Instagram, Reddit, YouTube, TikTok or Discord - a single post, a thread, a carousel, a poll, a reply, a short video script - or when the user says "tweet this", "post about the release", "write a LinkedIn post" or "make a thread".
---

# social-post: one point, in the platform's shape

A post is read in a feed, next to a hundred others, by someone who did not ask for
it. The first line decides whether the rest is read. This skill writes posts that
make one point, with facts from the project, in the shape each platform expects.

The project's voice guide (`VOICE.md`, `STYLE.md`, `docs/brand*`) and its past posts
win over this skill. No guide yet? Draft anyway, then suggest the `voice-guide` skill.

**Never publish.** You write drafts. A person posts them, unless the user asked you
to post and gave you a tool that does it.

## Steps

1. **Read the voice and the facts.** Read the voice guide and the last five posts
   on the platform, if the user can share them. Then find the facts at their source:
   the changelog, the release, the pull request, the benchmark, the docs page. Done
   when every fact you plan to use has a source you can name.

2. **Say the point in one sentence.** Who is this for, and what should they know
   or do after reading? If you need two sentences, you have two posts. Done when
   the sentence is written down.

3. **Pick the format** from [formats.md](formats.md): announcement, tip, number,
   behind the scenes, fix, milestone, thread, poll, carousel, short video, reply.
   Done when the format fits the point, not the other way round.

4. **Draft per platform** with [platforms.md](platforms.md). Write each one fresh:
   a LinkedIn post pasted into X gets cut off, and an X post pasted into LinkedIn
   reads like a fragment. Done when each platform has its own draft.

5. **Add the media.** A screenshot or short clip of the real product beats a stock
   image. Every image gets alt text that says what it shows ("The review pane with
   3 changed files and a passing check"). Video gets captions; most feeds autoplay
   without sound. Crop out tokens, emails, private repos and other people's names.
   Done when each image has alt text and nothing private shows.

6. **Check it.** Count each draft against its limit:

   ```sh
   sh scripts/post-length.sh x drafts.md         # in this skill's folder; posts split by ---
   sh scripts/post-length.sh --list              # platforms and limits
   ```

   Then run the `proofread` skill on the drafts. Done when every post fits and
   proofread reports nothing you did not keep on purpose.

7. **Hand over** the drafts in one file or message, one section per platform, in
   the order they go out, with the media and alt text next to each. Say what you
   could not verify. Done when a person can post them without asking you a question.

## Rules for every post

- **The first line carries it.** It names the thing and the change, or the number.
  No warm-up ("Big news!", "So...", "We've been working hard on").
- **One post, one point, one link.** A second link splits the click.
- **Facts from the source.** Every number, version, date and name is in the
  changelog, the docs, the release or the user's message. A fact you don't have
  becomes a `[bracketed gap]` that you list at hand-over.
- **Show, then tell.** A screenshot, a command, a before-and-after or a number
  says more than an adjective.
- **Write for the reader's day.** "Your agents no longer overwrite each other's
  files" beats "We shipped worktree isolation."
- **No bait.** No "Thoughts?", "Agree?", "RT if", "Comment YES", fake urgency or
  engagement pods. Ask a real question only when you will read the answers.
- **Tag only real accounts** you checked, and only when they are part of the
  story. Never tag someone for reach.
- **Hashtags** as the platform expects (see [platforms.md](platforms.md)), in
  CamelCase so screen readers say them right: `#OpenSource`, not `#opensource`.
- **Emoji** only when the voice guide uses them, never as bullet points, never
  more than one per post.
- **Same facts everywhere.** When one release goes to four platforms, the version,
  numbers and dates match across all four.

## Threads

A thread is for a story with steps, or a list of things that each stand alone.

- Post 1 works alone: the point and why the reader should care. Many people
  read only that one.
- One idea per post. Each post makes sense when quoted on its own.
- Number the posts (`1/6`) only when the order matters.
- The last post holds the link and, if there is one, the call to action.
- Five to eight posts. Past ten, write a blog post and link it.

## Before and after

> 🚀 Exciting news! We've been working super hard and we're thrilled to finally
> announce our brand-new, game-changing review experience!! Check it out 👇
> #AI #coding #devtools #startup #productivity

> Review every change before it goes in.
>
> The diff pane now shows each agent's changes per file, with the checks that
> ran on them. 0.42 is out today.
>
> [screenshot: review pane, 3 files changed, checks passed]

The second names the change, shows it, and gives the version. It needs no emoji
to be noticed.

## Done when

Each platform has its own draft that fits its limit. Every fact has a source or a
bracketed gap, and every image has alt text. `proofread` is clean, and nothing
was posted unless the user asked.
