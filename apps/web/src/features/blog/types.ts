import type { TocItem } from "@cbpos/shared";

export type BlogLocale = "en" | "si" | "ta";

export type BlogPost = {
  id: string;
  translationKey: string;
  locale: string;
  slug: string;
  title: string;
  author?: { name: string; url: string };
  excerpt: string;
  bodyMd: string;
  html: string;
  bodyHast?: string | null;
  toc?: TocItem[];
  coverImageKey?: string | null;
  coverAlt?: string | null;
  ogImageKey?: string | null;
  tags: string[];
  status: "draft" | "scheduled" | "published" | "archived";
  readingMinutes: number;
  seoTitle?: string | null;
  seoDescription?: string | null;
  publishedAt?: string | number | null;
  createdAt?: string | number | null;
  updatedAt?: string | number | null;
  isFallback?: boolean;
};

export type TagItem = {
  key: string;
  label: string;
};

// Keep Markdown, HTML and the table of contents out of the client-side search list.
export function blogPreview({
  id,
  slug,
  translationKey,
  title,
  excerpt,
  tags,
  author,
  readingMinutes,
  publishedAt,
}: BlogPost) {
  return { id, slug, translationKey, title, excerpt, tags, author, readingMinutes, publishedAt };
}
export type BlogPreview = Pick<BlogPost, keyof ReturnType<typeof blogPreview>>;
