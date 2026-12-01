# The Swansen Report: theswansenreport.com

Independent Wisconsin news from Bayfield: Bayfield County, the South Shore of Lake Superior, and statewide politics and policy. Editor and publisher: Paul Swansen. This repo is the whole site: Astro builds it, Pagefind indexes it for search, and Cloudflare serves it. **A push to `main` is live in a minute or two.** Treat every push as publishing.

## The golden rules

1. **Nothing goes live without Paul's OK.** Don't push a new story, a substantive change, or an "Updated" line unless Paul has approved that text in this conversation. If you're unsure, save the story with `draft: true` or ask him.
2. **Accuracy over speed.** Every factual claim needs a source in the Sources block. If you can't independently corroborate a claim, flag it to Paul. Don't soften it and publish anyway.
3. **Run `npm run build` before every push.** If the build fails, don't push.

## Story files

One Markdown file per story in `src/content/posts/`, named `YYYY-MM-DD-short-headline.md`. The part after `.md` is removed to make the URL: `/news/YYYY-MM-DD-short-headline/`. **Never rename a published file.** Renaming breaks links, search rankings and RSS.

```markdown
---
title: Bayfield County board delays vote on data center zoning
description: One sentence. It's the dek under the headline, the search-result text and the RSS summary.
date: 2026-11-23
beat: bayfield-county        # bayfield-county | south-shore | statewide (exactly one)
dateline: Washburn           # optional; printed as "WASHBURN —"
tags: [Data centers, Zoning]
updated: 2026-11-24          # only when the story has changed after publishing
draft: true                  # optional; hidden on the live site
---
```

- `date` is the original publication date. Never change it after the story is live.
- Write dates as `YYYY-MM-DD`. The site reads them as noon Central.
- To start a new file: `npm run new -- "Headline"` (creates a draft with today's Central date).
- Images go in `public/images/`, named with the story's date prefix. Every image needs real alt text that describes it.

## Beats (sections)

Beats are defined in `src/lib/beats.ts`. Pick the beat by **where the story's decision or impact lands**:
- `bayfield-county`: county board, zoning, development, local government, schools and services in the county.
- `south-shore`: communities, business and life along Lake Superior (Ashland, Washburn, Bayfield, Red Cliff, Madeline Island, Iron County). Lighter features go here too.
- `statewide`: the Legislature, state agencies, statewide races and courts, and national stories with a Wisconsin peg.

## Tags = topic pages

Each tag automatically gets a page at `/topic/<slug>/`, is listed at `/topics/`, and becomes a filter in search. That only works if tags are consistent, so:

- **Reuse existing tags.** Before tagging a story, list what's in use:
  `grep -h '^tags:' src/content/posts/*.md | sort | uniq -c | sort -rn`
- Use sentence case and plurals for running subjects: `Data centers`, `Property taxes`, `Wisconsin Elections Commission`. Spell out an agency the first time it becomes a tag, then keep that exact form forever.
- Give each story 2–4 tags: the running story it belongs to, plus the main subject(s). Don't repeat the beat as a tag.
- Topics worth keeping consistent as they come up: Data centers, Zoning, Wisconsin Elections Commission, Governor's race, Broadband, Property taxes, School meals, Courts.
- Topic slugs come from the tag text (`src/lib/topics.ts`). Renaming a tag moves its page, so ask Paul before renaming one that's already in use.

## Writing standards

- **Straight news voice.** Inverted pyramid. Attribute claims ("said," "according to"). No adjectives that judge, no partisan framing, no editorializing outside clearly labeled editor's notes.
- **Local peg.** A national story runs only with a Wisconsin angle, and the Wisconsin angle should show up high in the story. "All politics is local."
- **Human Rhythm pass (required before publishing).** Mix short and long sentences. Allow an occasional fragment. Vary paragraph length. Don't start consecutive paragraphs or sentences the same way. Build contrast and momentum. Cut mechanical, optimized-sounding phrasing: no "it's worth noting," "in a significant development," "amid," "navigating," "landscape," rule-of-three filler, or a summary closing line.
- AP style in general: numerals for 10 and up, "Nov. 28," "a.m./p.m.," state names spelled out in body text, titles before names capitalized.
- Party and hometown tags for legislators on first reference, e.g. "Sen. Jane Doe (R-Hometown)."
- **Conflicts of interest.** If a story involves someone Paul knows personally, ask him whether it needs a disclosure line before publishing.

## Sourcing

- Prefer primary sources: agency documents, meeting minutes and video, court filings, official statements, data.
- Trusted Wisconsin secondaries: WPR, Wisconsin Watch, Votebeat Wisconsin, Wisconsin Examiner, WBAY. Wire: AP, Reuters.
- **Never cite or rely on** Gateway Pundit, National Pulse, Heartland Post or Libs of TikTok. If a tip starts there, find the primary source or pass on the story.
- If a claim can't be independently corroborated, it stays out of the story.

### Sources block

Every story ends with a `## Sources` heading (the site styles it automatically), with one bullet per source. Newest sources go first.

```markdown
## Sources

- [Headline of the source](https://url) — Outlet, Nov. 28, 2026
- [Agenda: Bayfield County Board, Nov. 24, 2026](https://url) — Bayfield County (primary document)
```

## Updates and corrections

- **Update** (news moved on): add a bold lead paragraph at the top: `**Update, Saturday, Nov. 28:** ...`. Set `updated:` to that date. Rewrite `description` to start with `Updated:` if the news changes the main point. Add the new sources to the top of the Sources block. Keep the original story text below.
- **Correction** (we got something wrong): fix the text, set `updated:`, and add a line at the end of the story text, before Sources: `*Correction, Nov. 28, 2026: An earlier version of this story misstated ...*`. Never quietly fix a factual error.
- Typos and broken links can be fixed without an `updated:` date.

## Publishing workflow (for Claude)

1. Paul approves the final text.
2. Write or edit the file following everything above, with `draft` removed (or `false`).
3. Check the tags against the existing list.
4. `npm run build`. It must pass. Search indexing runs at the end of the build.
5. Commit with a message that names the story, e.g. `Publish: Bayfield County board delays data center zoning vote` or `Update: Macy's parade marched Saturday`. Then `git push origin main`.
6. Tell Paul the live URL: `https://theswansenreport.com/news/<file-name-without-.md>/`.

## Site code

- `src/lib/site.ts`: site name, social links, `getPosts()` (newest first; drafts only in dev).
- `src/lib/beats.ts`: the three sections. `src/lib/topics.ts`: tag → topic page logic.
- `src/pages/`: front page, `beat/[beat]`, `topic/[topic]`, `topics`, `search`, `news/[...slug]`, `about`, `rss.xml.js`.
- `src/styles/global.css`: one stylesheet, broadsheet look. Use the CSS variables (`--ink`, `--accent`, `--rule`, `--serif`, `--sans`). Don't add a CSS framework.
- Search is Pagefind. `npm run build` runs `astro build && pagefind --site dist`. Only story pages are indexed (`data-pagefind-body` on the article). Sections and topics are search filters. Search only works after a build (`npm run preview`), not in `npm run dev`.
- Node 22+. Keep dependencies minimal. Ask Paul before adding a new dependency or third-party script.
- Don't touch `public/CNAME`, `public/googlea4652830bcc1983b.html` (Search Console verification), the Cloudflare Web Analytics snippet in `Base.astro`, or `wrangler.jsonc` unless asked.
