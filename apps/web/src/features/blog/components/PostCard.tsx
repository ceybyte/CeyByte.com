import Image from "next/image";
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
    <article className="group relative flex flex-col justify-between py-4">
      <div className="space-y-3">
        {post.coverImageKey?.startsWith("/pos/") && (
          <div className="bg-surface relative aspect-[16/10] overflow-hidden">
            <Image
              src={post.coverImageKey}
              alt={post.coverAlt ?? ""}
              fill
              unoptimized
              className="object-contain"
            />
          </div>
        )}
        {/* Meta Strip */}
        <div className="text-muted flex items-center justify-between text-sm">
          <div className="flex flex-wrap items-center gap-1.5">
            {post.tags[0] && <span className="text-azure-text font-semibold capitalize">{post.tags[0]}</span>}
            {isAlsoInEnglish && <span className="text-azure-text text-sm font-semibold">EN</span>}
          </div>
          <span className="text-muted">{timeLabel}</span>
        </div>

        {/* Title */}
        <h3 className="text-foreground group-hover:text-azure-text text-lg font-bold tracking-tight transition-colors">
          <Link href={postUrl} className="after:absolute after:inset-0 focus-visible:underline">
            {post.title}
          </Link>
        </h3>

        {/* Excerpt */}
        <p className="text-muted line-clamp-3 text-base leading-relaxed">{post.excerpt}</p>
      </div>

      <p className="text-muted mt-4 text-sm">{dateFormatted}</p>
    </article>
  );
}
