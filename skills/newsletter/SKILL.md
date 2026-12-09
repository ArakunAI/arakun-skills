---
name: newsletter
description: Use when writing an email newsletter, a product update email, a release email or a community digest, or when the user says "write the newsletter", "monthly update", "email our users" or "subject line". Writes the subject, preview text, body and plain-text version.
---

# newsletter: worth opening, quick to read

An email competes with every other email in the inbox. The subject line decides
whether it is opened, the first lines decide whether it is read. A reader who
signed up gave you their attention once; each email either earns the next one or
spends it.

The project's voice guide (`VOICE.md`, `STYLE.md`, `docs/brand*`) and past issues
win over this skill.

**Never send.** You write the draft. A person sends it from the email tool, to the
list they choose.

## Steps

1. **Read past issues and the facts.** Read the last two issues: length, sections,
   greeting, sign-off, who it is from. Collect what happened since the last issue
   from the changelog, releases, blog posts and community. Done when you have the
   list of candidate items, each with its source and link.

2. **Pick one main story.** The thing most readers care about most. Everything
   else is a short item or waits for the next issue. Done when the main story is
   one sentence.

3. **Draft the parts:**
   - **Subject line:** says what is inside, under about 50 characters so phones
     don't cut it. Specific beats clever: "0.42: review every change before it
     lands", not "Big things are happening!". No ALL CAPS, no `RE:` or `FWD:`
     tricks, no clickbait.
   - **Preview text:** the line inboxes show after the subject, 40 to 90
     characters. It adds a fact; it does not repeat the subject.
   - **Opening:** the main story in two or three sentences, then the link. No
     "Hope you're well" warm-up.
   - **Short items:** two to five, each one or two sentences and a link, most
     important first.
   - **Close:** one thing to do (update, reply, join), and who it is from. Invite
     replies only if someone reads them.

   Done when someone who reads only the subject and the first paragraph knows the
   news.

4. **Format for email.**
   - Short paragraphs. Headings only if there are three or more sections.
   - Links on words that say where they go ("the changelog"), never "click here".
   - Images with alt text, and the email still makes sense with images off.
   - A plain-text version with the full URLs, for clients that don't show HTML.
   - Light and dark mode both readable if the template has colors.

   Done when the HTML and plain-text versions say the same thing.

5. **Check it.** Run the `proofread` skill with its link check. Count the subject
   with `scripts/post-length.sh email-subject` from the `social-post` skill. Send a
   test to yourself if the user's email tool allows it, and read it on a phone.
   Done when proofread is clean and every link opens the right page.

6. **Hand over** the subject, preview text, HTML or Markdown body and plain-text
   body, plus who it goes to if the user said. List any facts to confirm.

## Rules

- **One email, one main story.** A digest with ten equal items gets none read.
- **Facts from the source,** same as the blog and changelog. A number in the email
  matches the number on the page it links to.
- **Respect the list.** Only people who signed up. The unsubscribe link and the
  sender's postal address stay in the footer; the email tool adds them, never
  remove them.
- **No spam tells:** no "FREE!!!", no "Act now", no red text, no long image-only
  emails.
- **Personalization** only with fields the tool has (`{{first_name}}`), with a
  fallback for empty ones, and never with data the reader didn't give.

## Before and after

> **Subject:** 🔥 Huge December Update Inside!!!
>
> Hi there! Hope you're having a wonderful holiday season! We've been super busy
> here and have so many exciting things to share with you...

> **Subject:** Cursor joins the agents, and a faster review pane
>
> **Preview:** 0.42 is out. Update from the app.
>
> Cursor now runs next to Claude Code and Codex, each in its own worktree. The
> review pane opens in 40 ms instead of 300. [Read the release notes]

## Done when

The subject, preview text, body and plain-text version are written. The subject
fits on a phone, every link works, `proofread` is clean, and nothing was sent.
