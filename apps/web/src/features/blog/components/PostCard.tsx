import React from "react";
import Link from "next/link";

import type { BlogPost } from "../types";

export interface PostCardProps {
  post: BlogPost;
  locale: string;
  readingTimeLabel?: string;
  isAlsoInEnglish?: boolean;
}

export function PostCard({ post, locale, readingTimeLabel, isAlsoInEnglish = false }: PostCardProps) {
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
    <article className="group border-hairline relative flex flex-col justify-between border-b py-5">
      <div className="space-y-3">
        {/* Meta Strip */}
        <div className="text-2xs text-muted flex items-center justify-between font-mono">
          <div className="flex flex-wrap items-center gap-1.5">
            {post.tags[0] && <span className="text-azure-text font-semibold uppercase">{post.tags[0]}</span>}
            {isAlsoInEnglish && (
              <span className="border-azure/30 bg-azure/10 text-azure-text rounded-full border px-1.5 py-0.5 font-mono text-[10px] font-semibold">
                EN
              </span>
            )}
          </div>
          <span className="text-muted uppercase">{timeLabel}</span>
        </div>

        {/* Title */}
        <h3 className="text-foreground group-hover:text-azure-text text-lg font-bold tracking-tight transition-colors">
          <Link href={postUrl} className="after:absolute after:inset-0 focus-visible:underline">
            {post.title}
          </Link>
        </h3>

        {/* Excerpt */}
        <p className="text-muted line-clamp-3 text-sm leading-relaxed">{post.excerpt}</p>
      </div>

      <p className="text-muted mt-4 text-sm">{dateFormatted}</p>
    </article>
  );
}
