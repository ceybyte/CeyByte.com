import { Artwork } from "./Artwork";
import Link from "next/link";

import type { BlogPreview } from "../types";

export interface FeaturedPostCardProps {
  post: BlogPreview;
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
    <article className="group border-hairline relative grid items-center gap-6 border-b pb-10 lg:grid-cols-[1.18fr_1fr] lg:gap-12">
      <Artwork post={post} priority />
      <div className="space-y-4">
        <p className="text-muted flex flex-wrap gap-x-4 gap-y-1 text-sm">
          <span className="text-azure-text font-semibold">{featuredLabel}</span>
          {dateFormatted && <span>{dateFormatted}</span>}
          <span>{timeLabel}</span>
        </p>
        <h2 className="text-foreground group-hover:text-azure-text text-3xl leading-tight font-bold tracking-tight md:text-4xl">
          <Link href={postUrl} className="after:absolute after:inset-0">
            {post.title}
          </Link>
        </h2>
        <p className="text-muted text-base leading-relaxed md:text-lg">{post.excerpt}</p>
        {post.author && <p className="text-sm">{post.author.name}</p>}
        <span className="text-azure-text inline-block font-semibold underline-offset-4 group-hover:underline">
          {readMoreLabel}
        </span>
      </div>
    </article>
  );
}
