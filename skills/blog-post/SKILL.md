---
name: blog-post
description: Use when writing or editing a blog post or article - a release announcement, tutorial, benchmark or comparison, postmortem, engineering deep dive, opinion piece, case study or guide - or when the user says "write a blog post", "draft an article", "turn this into a post" or "write up the benchmark".
---

# blog-post: the short answer first, then the proof

A blog post earns its length only if every section answers a question the reader
has. Most readers read the title, the first paragraph and the headings. Write so
those three alone tell the story, and the rest is proof for the ones who stay.

The project's voice guide (`VOICE.md`, `STYLE.md`, `docs/brand*`) and its past
posts win over this skill. No guide yet? Suggest the `voice-guide` skill.

**Never publish.** You write the draft, usually as a pull request to the site's
repository. A person merges or presses publish.

## Steps

1. **Find where posts live and their shape.** Look for the blog folder
   (`content/blog/`, `src/content/posts/`, `_posts/`, `blog/`) and its front
   matter (title, date, author, description, tags, image, draft flag). Note the
   slug pattern, where images go, and whether posts exist in more than one
   language. Read the
   last two posts end to end. Done when you can name the file path of the new post
   and copy the front matter of an old one.

2. **Write the brief.** Three lines: who reads this, what they know already, and
   the one sentence they should remember. Ask the user if any of the three is
   unclear. Done when the user agrees with the sentence.

3. **Pick the format** from [formats.md](formats.md) and copy its outline.
   Announcement, release roundup, tutorial, benchmark, postmortem, deep dive,
   opinion, case study, guide. Done when the outline has a heading for every
   section.

4. **Gather the facts** before writing prose. For each section, collect the
   numbers, commands, versions, quotes and screenshots, each with its source: the
   changelog, a pull request, a benchmark run, the docs, the person quoted. Run
   every command and code sample you will show, on the version the post is about.
   Done when nothing in the outline is a guess. What you can't get becomes a
   `[bracketed gap]`.

5. **Draft.**
   - **Title:** says what the reader gets, in the voice guide's case style. Under
     about 60 characters, so search results don't cut it.
   - **First paragraph:** the short answer. The news, the result or the fix, in
     two to four sentences. A benchmark post gives its headline numbers here.
   - **Headings say the point** of their section ("Idle CPU dropped to 0.6%"), not
     its topic ("Performance").
   - **Paragraphs** of two to four sentences. A list only for parallel items.
   - **Code** in fenced blocks with the language, copyable as shown, with output
     where it helps.
   - **Images** show the real product with alt text that says what it shows. A
     chart has a title, labelled axes, the unit, and says which way is better.
   - **Ending:** what to do next. Install, try, read the docs, reply. One call,
     not five.

   Done when the title, first paragraph and headings alone tell the story.

6. **Add the metadata.** Copy the front matter fields of the old posts. Write a
   description of 150 to 160 characters that says what the reader gets. Add a
   social image if the site uses them, and links to the docs pages and older
   posts the post builds on. Done when
   the front matter matches an older post field by field.

7. **Check it.** Run the `proofread` skill on the draft, with its link check.
   Build the site locally if the project has a command for it (find it in
   `package.json` or the `Makefile`) and look at the page. Done when proofread is
   clean and the page renders with its images.

8. **Hand over.** Open a draft pull request (or give the file) with the post and
   its images. In the description, list the gaps you left and the facts a person
   should confirm. Offer the `repurpose` skill for the social posts and newsletter.

## Rules for every post

- **The reader first.** Write what they can do or now know, not what the team
  feels. No "we're excited to announce".
- **Every claim has a source on the page.** A number links to its method. A
  comparison names the versions and the setup. A quote names the person.
- **Fair to others.** When comparing with another product, use its current
  version, its recommended setup, and say where it wins.
- **Say what is rough.** Known limits, open bugs and caveats go in the post. The
  reader finds them anyway; it is better that they read them from you.
- **Dated facts carry dates.** "As of 0.42 (December 2026)", not "currently".
- **No filler sections.** No "Introduction" that restates the title, no
  "Conclusion" that restates the post.

## Translations

When the site ships in more than one language, translate as a rewrite in the
target language's voice, not word by word. Keep numbers, commands and code as
they are. Use the site's pattern for paths (`/nl/blog/<slug>`) and its
language-switch links. Let a native speaker review before it ships.

## Before and after

> # Introducing Our Revolutionary New Review Experience
>
> In today's fast-paced world of AI-assisted development, developers face many
> challenges. That's why we're thrilled to announce...

> # Review every change before it goes in.
>
> Version 0.42 shows each agent's changes per file, with the checks that ran on
> them, before anything reaches your branch. This post shows how it works and
> what it doesn't do yet.

## Done when

The post sits where the site expects it, with front matter like the older posts.
Its title, first paragraph and headings tell the story. Every fact has a source
or a listed gap, `proofread` is clean, and a draft pull request or file is
handed to a person.
