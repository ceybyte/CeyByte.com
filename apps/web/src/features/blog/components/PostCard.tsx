import { Artwork } from "./Artwork";
import React from "react";
import Link from "next/link";

import type { BlogPreview } from "../types";

export interface PostCardProps {
  post: BlogPreview;
  locale: string;
  tagLabel?: string;
  readingTimeLabel?: string;
  isAlsoInEnglish?: boolean;
}

export function PostCard({
  post,
  locale,
  tagLabel,
  readingTimeLabel,
  isAlsoInEnglish = false,
}: PostCardProps) {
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
    <article className="group relative flex flex-col justify-between">
      <div className="space-y-4">
        <Artwork post={post} />
        {/* Meta Strip */}
        <div className="text-muted flex items-center justify-between text-sm">
          <div className="flex flex-wrap items-center gap-1.5">
            {post.tags[0] && (
              <span className="text-azure-text font-semibold capitalize">{tagLabel ?? post.tags[0]}</span>
            )}
            {isAlsoInEnglish && <span className="text-azure-text text-sm font-semibold">EN</span>}
          </div>
          <span className="text-muted">{timeLabel}</span>
        </div>

        {/* Title */}
        <h3 className="text-foreground group-hover:text-azure-text text-xl leading-snug font-bold tracking-tight transition-colors">
          <Link href={postUrl} className="after:absolute after:inset-0 focus-visible:underline">
            {post.title}
          </Link>
        </h3>

        {/* Excerpt */}
        <p className="text-muted line-clamp-2 text-base leading-relaxed">{post.excerpt}</p>
      </div>

      <p className="text-muted mt-4 text-sm">{dateFormatted}</p>
    </article>
  );
}
