# Proofreading checklist

Reference for the `proofread` passes. The project's glossary and style guide win.

## Words people mix up

| Check | Means |
| --- | --- |
| its / it's | belonging to it / it is |
| your / you're | belonging to you / you are |
| their / there / they're | belonging to them / that place / they are |
| then / than | next / compared with |
| affect / effect | to change (verb) / the result (noun) |
| lose / loose | to stop having / not tight |
| complement / compliment | to complete / to praise |
| ensure / insure | to make certain / to cover with insurance |
| fewer / less | countable (fewer files) / amounts (less memory) |
| e.g. / i.e. | for example / that is |
| principal / principle | main, a person / a rule |
| stationary / stationery | not moving / paper goods |

## One word or two

The noun or adjective is one word; the verb is two.

| Noun | Verb |
| --- | --- |
| setup | set up |
| login, sign-in | log in, sign in |
| backup | back up |
| checkout | check out |
| rollout | roll out |
| shutdown | shut down |
| lookup | look up |
| workaround | work around |

## Names in their official case

GitHub, GitLab, JavaScript, TypeScript, Node.js, npm, pnpm, macOS, iOS, iPadOS,
Linux, Windows, Wi-Fi, PostgreSQL, MySQL, SQLite, Kubernetes, Docker, YouTube,
LinkedIn, TikTok, Bluesky, Mastodon, Hacker News, Product Hunt, Reddit, X (the
platform), OpenAI, Anthropic, Claude Code, VS Code, Visual Studio Code, Rust,
WebAssembly, Wasm, GPU, CPU, API, CLI, URL, JSON, YAML, HTML, CSS, OAuth.

Add the project's own names (product, features, plans) to `.proof-words` and the
glossary.

## Numbers

- One style for the whole text: digits for 10 and up is common; many tech
  writers use digits everywhere for scanning. Follow the guide.
- Thousands separators the same way every time (`1,240` in English).
- A space between number and unit: `309 ms`, `136 MiB`, `20 MB`. Percent without:
  `0.6%`.
- MB and MiB are different units. Use the one the measurement used.
- Ratios: `2.5×` (the multiplication sign) or `2.5x`, one of them, everywhere.
- Ranges with "to" in prose (`5 to 10 posts`); an en dash only if the guide uses it.
- Versions written the way the project tags them (`v0.42.0` or `0.42`).

## Dates and times

- Weekday matches the date. Check it with `date -d 2026-12-12 +%A` (GNU) or
  `date -j -f %F 2026-12-12 +%A` (macOS).
- Times carry a time zone: `17:00 CET`, `9:00 PT`.
- Unambiguous format: `12 December 2026` or `December 12, 2026`, never `12/12`
  forms that read differently in the US and Europe.
- "Today", "yesterday", "this week" are true on the day it goes out, not the day
  it was written.

## Punctuation

- `…` (one character) or `...`, one of them, as the guide says.
- Straight or curly quotes, one of them throughout.
- Em dashes only if the guide uses them. A period, comma or colon usually reads
  cleaner.
- One exclamation mark at most per piece, and only if the voice allows it.
- Headlines end with a period or not, consistently.
- Lists: all items end with a period, or none do.

## Links

- The link text says where it goes: "the changelog", not "here".
- Links point to the canonical page, not a redirect, a tracking URL or a preview
  deploy.
- UTM parameters only if the project tracks them, and the same scheme in every
  piece.
- Links to the repository point to a tag or a commit when the text quotes code,
  so the line numbers don't drift.

## Images and media

- Alt text on every image: what it shows and why it is there.
- Screenshots at a readable size, from the current version, in the theme the
  docs use.
- No secrets, emails, private names or notifications in the corner.
- Video has captions, and the first frame makes sense as a thumbnail.

## Accessibility

- Hashtags in CamelCase.
- No meaning carried by color, emoji or formatting alone.
- Fancy Unicode "bold" or "italic" letters are read out letter by letter by
  screen readers. Don't use them.
- Plain language for readers whose first language is not English.
