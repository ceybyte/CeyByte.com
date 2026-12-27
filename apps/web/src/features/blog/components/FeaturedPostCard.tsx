import Link from "next/link";

import type { BlogPost } from "../types";

export interface FeaturedPostCardProps {
  post: BlogPost;
  locale: string;
  featuredLabel?: string;
  readingTimeLabel?: string;
  readMoreLabel?: string;
}

export function FeaturedPostCard({
  post,
  locale,
  featuredLabel = "Featured",
  readingTimeLabel,
  readMoreLabel = "Read article",
}: FeaturedPostCardProps) {
  const postUrl = `/${locale}/blog/${post.slug}`;
  const dateFormatted = post.publishedAt
    ? new Date(post.publishedAt).toLocaleDateString(
        locale === "en" ? "en-US" : locale === "si" ? "si-LK" : "ta-LK",
        {
          year: "numeric",
          month: "short",
          day: "numeric",
        },
      )
    : "";

  const timeLabel = readingTimeLabel || `${post.readingMinutes} min read`;

  return (
    <article className="border-hairline grid gap-5 border-y py-8 md:grid-cols-[minmax(0,1.1fr)_minmax(0,1fr)] md:gap-12 md:py-12">
      <div>
        <p className="text-muted mb-3 flex flex-wrap gap-x-4 gap-y-1 text-sm">
          <span className="text-azure-text font-semibold">{featuredLabel}</span>
          {dateFormatted && <span>{dateFormatted}</span>}
          <span>{timeLabel}</span>
        </p>
        <h2 className="text-foreground text-3xl leading-tight font-bold tracking-tight md:text-4xl">
          <Link href={postUrl} className="hover:text-azure-text">
            {post.title}
          </Link>
        </h2>
        {post.author && <p className="text-muted mt-4 text-sm">{post.author.name}</p>}
      </div>
      <div className="self-center">
        <p className="text-text text-lg leading-relaxed">{post.excerpt}</p>
        <Link
          href={postUrl}
          className="text-azure-text mt-3 inline-flex min-h-11 items-center font-semibold underline underline-offset-4"
        >
          {readMoreLabel}
        </Link>
      </div>
    </article>
  );
}
