---
name: launch-post
description: Use when launching a product, a major version or an open-source project on Hacker News (Show HN), Product Hunt, Reddit, Lobsters or several channels at once, or when the user says "launch post", "Show HN", "Product Hunt launch" or "launch kit". Writes each channel's post and the plan for launch day.
---

# launch-post: one launch, each channel in its own words

A launch puts the same news in front of communities with different rules. Hacker
News wants a builder showing something people can try. Product Hunt wants a
clear tagline and a maker who answers. Reddit wants a person, not a brand. A post
written for one fails on the others, and some communities remove it.

The project's voice guide and any past launch posts win over this skill. Read
each community's current rules before posting; they change.

**Never publish, and never ask anyone for votes.** Asking for upvotes breaks the
rules of Hacker News, Product Hunt and Reddit, and gets posts buried or removed.
You write drafts; a person posts them.

## Steps

1. **Check that it is ready to launch.** People must be able to try it the day
   they read the post: a working install or sign-up, a docs page that answers the
   first questions, a way to report problems. Done when you have run the install
   or sign-up yourself, or the user confirmed it works.

2. **Write the core facts once,** in a file every draft draws from. The name, the
   one-line description, who it is for, and what it does that others don't. The
   numbers with their source. The price, license, platforms and install command.
   What is rough or missing. Done when each fact has a source.

3. **Pick the channels** with the user. Draft only for those. Done when the list
   is agreed.

4. **Draft each channel** with the rules below. Done when each draft fits its
   channel's limits (`social-post` has `scripts/post-length.sh` with `hn-title`,
   `ph-tagline` and the others).

5. **Write the first comment** for each channel that expects one (Hacker News,
   Product Hunt, Reddit): who you are, why you built it, how it works, what is not
   done, and what feedback you want. Done when it reads like a person talking.

6. **Prepare for questions.** List the ten questions people will ask ("How is this
   different from X?", "Why not Electron?", "What data do you collect?",
   "Pricing later?") with honest, short answers from the facts file. Done when
   every answer is backed by a fact or marked as "we don't know yet".

7. **Plan the day.** A table: time (with time zone), channel, who posts, who
   answers comments, and the follow-up posts (`social-post`, `newsletter`). Done
   when every row has a person.

8. **Check and hand over.** Run the `proofread` skill on every draft and the
   facts file. Hand over the drafts, the first comments, the answers and the plan.

## Hacker News (Show HN)

- Show HN is for something you made that people can try now. No sign-up walls,
  waitlists or landing pages with only an email box. A blog post about the
  product goes as a normal submission, not Show HN.
- Title: `Show HN: <Name> - <what it is, plainly>`, under 80 characters. No
  adjectives, no "the best", no exclamation marks, no emoji. Example:
  `Show HN: Acme - A native app to run coding agents in parallel worktrees`.
- Link to the thing itself: the repository or the page with the download.
- The first comment is the maker's: the backstory in a few sentences, how it
  works technically, what is different, what is missing. Hacker News readers
  value technical detail and candor over polish.
- Answer every question in the thread, calmly, including the hostile ones. Agree
  where the critic is right. Never argue about votes or moderation in public.
- Don't ask friends to upvote or comment; the ranking detects it and penalizes it.

## Product Hunt

- Fields: name, a tagline of up to 60 characters, a description of up to 260,
  topics, a gallery (images and an optional video), the maker's first comment.
- Tagline: what it does for whom, no hype. `Run coding agents side by side, each
  in its own worktree`.
- Gallery: the first image is the product in use, readable as a thumbnail. Then
  one image per key feature, each with one short line on it.
- First comment: hello, who you are, the problem, how the product solves it, what
  is free, and one question you want answered.
- Launches run on a day that starts at 00:01 Pacific time. Have a maker online
  to answer comments through that day.
- Tell your own community that you launched and link the page. Don't ask for
  upvotes.

## Reddit

- Read each subreddit's rules and sidebar first. Many allow self-promotion only on
  certain days, in a weekly thread, or not at all. Post where it is allowed.
- Write as the person who built it: "I built X because Y." Say plainly that you
  made it.
- The post stands on its own: what it is, why you built it, how it works, what
  is rough, the link. Use Markdown.
- Pick one or two subreddits where the post fits, not ten. Cross-posting the same
  text everywhere looks like spam, and moderators share notes.
- Stay to answer comments for the first hours.

## Lobsters and other link sites

- Lobsters is invite-only and has a strict self-promotion norm. Post your own
  project only if you also take part in the community, and tag it `show`.
- For other sites (dev.to, Hashnode, a community forum), post the blog post in
  full, with a canonical link to the original if the site supports it.

## Your own channels

The blog post (`blog-post`, announcement format), the social posts and thread
(`social-post`), the newsletter (`newsletter`), and the announcement in your
Discord or Slack. The `repurpose` skill writes these from one source.

## Done when

Every chosen channel has a draft that follows its rules and fits its limits. The
first comments, the answers to likely questions and the plan for the day are
written. `proofread` is clean, and nothing was posted or asked to be upvoted.
