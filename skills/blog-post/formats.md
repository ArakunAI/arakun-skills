# Blog post formats

Each format is an outline to copy. Rename the headings so each one says its point.
Lengths are rough; stop when the reader has what they came for.

## Announcement (400 to 800 words)

For a new product, a major feature, or a big change in direction.

1. The news in two sentences: what it is and who it is for.
2. What the reader can do now that they could not before, shown with a
   screenshot or short clip.
3. How it works, at the level a user needs.
4. What it does not do yet, and what comes next.
5. How to get it: the command, the button, the price.

## Release roundup (300 to 1,000 words)

For a version with several changes worth more than a changelog line. The
`release-notes` skill writes the changelog; this post tells the story around it.

1. The version, the date, and the one change most readers care about.
2. One section per area the reader uses (Agents, Review, Terminal), most
   important first. Each: what changed, a screenshot, why it matters.
3. Fixes, as one short list.
4. Breaking changes and what to do about them, with exact steps.
5. How to update, and a link to the full changelog.

## Tutorial (800 to 2,000 words)

For teaching one task from start to finish.

1. What the reader will have at the end, with a screenshot of it.
2. What they need first: versions, accounts, time it takes.
3. Numbered steps. Each step: one action, the exact command or click path, and
   what they should see after it.
4. When it goes wrong: the two or three most common errors and their fixes.
5. Where to go next.

Run every step on a clean machine or a fresh project before publishing.

## Benchmark or comparison (1,000 to 2,500 words)

For a measured claim. Shape taken from posts that hold up to scrutiny:

1. **The short answer.** The two or three headline numbers, each compared with
   something ("2.5× less memory than X with 10 terminals").
2. **The full results** in one table: every product, every metric, units in the
   header, which way is better.
3. **One section per metric:** what was measured, how, the chart, the numbers.
   Label each chart with "lower is better" or "higher is better".
4. **What the benchmark found, and other caveats.** Bugs you found in your own
   product and their fixes. Where others win. What the test does not cover.
5. **Method.** Hardware, OS, versions of every product, settings, number of runs,
   how outliers were handled, and a link to the scripts and raw data.
6. **What changed since.** Fixes that landed after the run, with links.
7. How to try it yourself.

Rules: test every product at its current version with its recommended settings.
Report the median and the spread, not the best run. Publish the scripts.

## Postmortem (600 to 1,500 words)

For an outage, a data problem or a bad release. Blameless: about systems, not
people.

1. What happened, who was affected, and for how long, in two sentences.
2. Timeline, with times and time zone: detected, diagnosed, fixed, confirmed.
3. The cause, down to the root, in plain terms.
4. What we changed so it does not happen again, with links to the changes.
5. What affected users should do, if anything.

## Engineering deep dive (1,500 to 3,000 words)

For how something works inside, written for engineers outside the team.

1. The problem in the reader's terms, and the result (a number, a demo).
2. The constraints that made it hard.
3. The approaches tried, including the ones that failed and why.
4. The design that shipped, with a diagram and the key code.
5. The results, measured.
6. What we would do differently, and what is still open.

## Opinion (600 to 1,500 words)

For a view the team holds, argued.

1. The claim, in one sentence, in the first paragraph.
2. Why it matters to the reader now.
3. The evidence: experience, numbers, examples.
4. The strongest argument against it, stated fairly, and the answer to it.
5. What the reader can do with this.

## Case study (600 to 1,200 words)

For how a real user or team uses the product. Get their approval on the final
text, and on every quote.

1. Who they are and what they needed, in two sentences.
2. What they used before and why it stopped working.
3. How they use the product now, with specifics: setup, workflow, screenshots.
4. Results, measured where possible, in their words where not.
5. A quote, named and approved.

## Guide or explainer (1,500 to 4,000 words)

For a topic people search for ("How git worktrees work"). Useful even to readers
who never use the product.

1. A one-paragraph answer to the question in the title.
2. The concepts, in order, each with an example.
3. Common mistakes.
4. How the product helps, in one section near the end, not in every section.
5. Further reading.

Keep it current: add "Last updated <date>" and revisit it when the facts change.
