# Formats

Each format has a shape and an example. The examples use a made-up developer tool;
replace every fact with one from the project.

## Release announcement

What changed for the reader, the version, how to get it.

> Cursor is an agent now. Run it next to Claude Code and Codex, each in its own
> worktree.
>
> 0.42 is out. Update from the app, or:
> `curl -fsSL example.com/install | sh`

- Lead with the change the reader notices most, not the full list.
- More than three changes: pick one for the post and link the changelog.

## Tip

One thing the reader can do today, with the exact command or click path.

> Press ⌘K, type "worktree", and pick a branch. The agent starts there, and your
> main checkout stays clean.

- The tip works without the link. The link is for more.
- A short clip or one screenshot showing the result.

## Number

One measured number, what it is compared with, and how it was measured.

> 309 ms from click to an open project with 10 terminals. The same project takes
> 780 ms in the Electron build we replaced.
>
> Method and raw numbers: [link]

- Always say what was measured, on what, and link the method.
- Never round in your favor. Say "about 2.5×", not "3× faster", for 2.46.

## Behind the scenes

A decision, a mistake or a thing you learned while building. Honest and specific.

> The benchmark found a bug in our own app: an idle window used 13% CPU. A
> redraw loop ran with nothing to redraw. It's 0.6% now. Write-up: [link]

- The reader learns something even if they never use the product.
- Admitting a mistake earns more trust than a polished claim.

## Fix

What was broken, for whom, and that it is fixed.

> Pasting a long URL froze the editor on Windows. Fixed in 0.41.2.

- No "we apologize for any inconvenience". Say what was wrong and that it's fixed.

## Milestone

A number that matters to the community, and thanks with names when you can.

> 50 releases in 30 days. Thanks to the 14 people who sent their first pull
> request this month.

- Say why the number matters, or skip it. Star counts alone are noise.

## Thread

A story with steps, or a list where each item stands alone. See the threads
section in the skill. Shape:

1. The point and why the reader should care (works alone).
2. to n-1. One step, finding or item per post, each with an image or command.
3. Last: the link, and what to do next.

## Poll

A real question whose answer changes what you do. Two to four options, short.

> Which agent should we add next?
> Aider · Goose · Amp · Something else (reply)

- Say what you will do with the result, and later post what you did.

## Carousel (Instagram, LinkedIn document)

5 to 10 slides, one idea per slide, the same layout on each.

1. Hook: the problem or the result, in large type.
2. to n-1. One step or point per slide, a screenshot or a short line.
3. Last: what to do next, and where.

Alt text describes each slide in order.

## Short video script (Shorts, Reels, TikTok, X video)

Under 60 seconds. Write it as a table: time, on screen, voice, caption.

| Time | On screen | Voice | Caption |
| --- | --- | --- | --- |
| 0-2 s | Three agents typing at once | "Three agents, one repo, no conflicts." | 3 agents, 0 conflicts |
| 2-15 s | Opening a task, the worktree appears | "Each task gets its own worktree." | Own worktree per task |
| 15-40 s | Review pane, accept a change | "You read every change before it goes in." | Review, then merge |
| 40-50 s | Install command | "One line to install." | `curl ... \| sh` |

- The first 2 seconds show the result, not a logo.
- Record the real product at a readable size. Zoom in on what matters.

## Reply and quote post

Add a fact, a fix, or a pointer. Never only agree.

> That one's fixed in 0.41.2. If it still happens, the log is in Settings ›
> About › Logs, and we'd like to see it.

## Event or livestream

What, when (with time zone), where, and what people will see.

> Live on Thursday 12 December, 17:00 CET: building a plugin from scratch, 45
> minutes, questions at the end. [link]

## Hiring

The role, what the person will work on, where, and one fact about the team.

> We're hiring a Rust engineer to work on the GPU renderer. Remote in Europe.
> The team ships every day and reviews every change. [link]
