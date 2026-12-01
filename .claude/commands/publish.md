---
description: Publish an approved story (or update) to theswansenreport.com
argument-hint: [story text, file path, or what to update]
---

Publish to The Swansen Report following CLAUDE.md exactly.

Input: $ARGUMENTS

1. Confirm Paul has approved this exact text. If he hasn't, show him the final file and stop.
2. New story: create `src/content/posts/YYYY-MM-DD-slug.md` (today in America/Chicago) with full frontmatter and no `draft`. Update to a live story: edit the existing file per the "Updates and corrections" rules. Never rename the file or change `date`.
3. Check the beat. List existing tags (`grep -h '^tags:' src/content/posts/*.md | sort | uniq -c | sort -rn`) and reuse them where they fit.
4. Check the story ends with a `## Sources` block in house format, and that no hard-pass outlet appears.
5. Run `npm run build`. If it fails, fix the problem or report it. Don't push a failing build.
6. Commit (`Publish: <headline>` or `Update: <what changed>`) and `git push origin main`.
7. Reply with the live URL and one line on what changed.
