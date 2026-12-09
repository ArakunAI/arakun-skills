# Platforms

Limits change. When a draft is close to one, check the platform's own help page.
`scripts/post-length.sh` knows the limits in this table.

| Platform | Limit | Shows before "more" | Links | Hashtags |
| --- | --- | --- | --- | --- |
| X | 280 characters (longer for paid accounts) | all | count as 23 characters | 0 to 2 |
| Bluesky | 300 characters | all | become a card; count as typed | 0 to 2, they are feeds |
| Mastodon | 500 characters on most servers | all, unless behind a content warning | count as 23 characters | 1 to 4, the main way to be found |
| Threads | 500 characters | all | allowed | 1 topic tag |
| LinkedIn | 3,000 characters | about 210 characters, 2 to 3 lines | allowed | 0 to 3, at the end |
| Instagram | 2,200 characters per caption | about 125 characters | not clickable in captions | up to 30, 3 to 5 is plenty |
| Reddit | title 300 characters | title and first lines | allowed, Markdown | none |
| YouTube | title 100, description 5,000 | about 100 characters of the description | allowed | up to 3 above the title |
| TikTok | caption limit varies; keep it short | first line | not clickable | 2 to 4 |
| Discord | 2,000 characters per message | all | allowed, Markdown | none |

On X, an emoji or a CJK character counts as two. The script counts emoji as two
there; it counts CJK as one, so leave room.

## X

- Short and specific. One idea, one image or clip, one link.
- Many accounts see less reach on posts with a link in them. If the project
  does this, put the link in the first reply and say "Link below" only when it
  is not obvious.
- Threads: see the threads section in the skill.
- Replies and quote posts add a fact or a view. "This!" adds nothing.

## Bluesky

- Same shape as X, a bit more room. The audience leans developer and writer.
- Alt text on every image is expected; posts without it get called out.
- Links show as a card, so the text does not need to repeat the page title.

## Mastodon

- Hashtags are how posts are found (there is little algorithmic feed), so use the
  ones people follow: `#Rust`, `#OpenSource`, `#Linux`.
- Alt text on every image. People skip posts without it.
- Use a content warning (CW) for long posts, spoilers or sensitive topics, as the
  server's rules ask.
- Plain and factual reads best. Marketing tone is noticed and ignored.

## Threads

- Conversational, short. One topic tag per post.
- Cross-posts to the fediverse when the account has that on, so Mastodon habits
  (alt text, plain tone) help here too.

## LinkedIn

- The first two lines show before "see more". Put the point and the reason to
  click there.
- Short paragraphs, one or two sentences each, with blank lines between them.
  No Markdown: `**bold**` shows as asterisks.
- Write as a person, in the first person, when it is posted from a person's
  account. The company page speaks as the company.
- A PDF document post shows as a swipeable carousel: one idea per page, large
  type, 5 to 10 pages.
- Avoid the LinkedIn clichés: one-line paragraphs for drama, "Here's the thing:",
  "Let that sink in", "Agree?".

## Instagram

- The image or video is the post; the caption supports it.
- Carousel: up to 20 images or videos. The first one is the hook, the last one
  says what to do next.
- Links don't work in captions. Say "Link in bio" only if the bio has it.
- Text on images at least 24 pt equivalent, readable on a phone.

## Reddit

- Read the subreddit's rules and sidebar first. Many ban self-promotion or allow
  it only on one day of the week.
- Write as a person who builds the thing, not as a brand. Say that you made it.
- The post gives value without the click: what you built, why, what you learned,
  what is still rough. The link is a footnote.
- Answer comments for the first hours. Thank people for criticism and answer it.
- Never ask for upvotes; it breaks site rules and gets posts removed.

## YouTube

- Title: what the viewer gets, under 60 characters so it isn't cut on phones.
- Description: the first two lines repeat the point; then chapters with
  timestamps (`0:00 Install`), links, and the commands shown in the video.
- Shorts: vertical, under 60 seconds is safest, the point in the first 2 seconds.

## TikTok and short video

- Vertical 9:16. The point in the first 2 seconds, on screen as text and spoken.
- Captions burned in or turned on. Most people watch without sound.
- Show the product working. A screen recording with a voice-over beats a talking
  head explaining a feature.

## Discord and Slack communities

- Announcements: what changed, the version, how to update, one link. Use the
  server's announcement format if it has one.
- Use a role ping (`@here`, `@everyone`) only when the server rules allow it,
  and only for something every member needs.
- Answers in a support channel: the fix first, then why.
