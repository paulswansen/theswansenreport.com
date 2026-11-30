import type { CollectionEntry } from 'astro:content';

/** URL slug for a tag: "Editor's note" -> "editors-note", "Data centers" -> "data-centers". */
export const topicSlug = (tag: string) =>
  tag
    .toLowerCase()
    .normalize('NFKD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/['’]/g, '')
    .replace(/&/g, ' and ')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-|-$/g, '');

export const topicUrl = (tag: string) => `/topic/${topicSlug(tag)}/`;

export interface Topic {
  slug: string;
  name: string;
  posts: CollectionEntry<'posts'>[];
}

/**
 * Every tag used on a published story, grouped by slug so "Data centers" and
 * "data centers" land on the same page. Sorted by story count, then name.
 * Expects posts newest-first (as getPosts() returns them).
 */
export function getTopics(posts: CollectionEntry<'posts'>[]): Topic[] {
  const bySlug = new Map<string, Topic>();
  for (const post of posts) {
    for (const tag of post.data.tags) {
      const slug = topicSlug(tag);
      if (!slug) continue;
      const topic = bySlug.get(slug) ?? { slug, name: tag, posts: [] };
      if (!topic.posts.includes(post)) topic.posts.push(post);
      bySlug.set(slug, topic);
    }
  }
  return [...bySlug.values()].sort((a, b) => b.posts.length - a.posts.length || a.name.localeCompare(b.name));
}
