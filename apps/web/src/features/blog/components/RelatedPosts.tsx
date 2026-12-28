import React from "react";
import { PostCard } from "./PostCard";
import type { BlogPost } from "../types";

export interface RelatedPostsProps {
  posts: BlogPost[];
  locale: string;
  title?: string;
  tagLabels?: Record<string, string>;
  readingTimeFormat?: (minutes: number) => string;
}

export function RelatedPosts({
  posts,
  locale,
  title = "Related posts",
  readingTimeFormat,
  tagLabels,
}: RelatedPostsProps) {
  if (!posts || posts.length === 0) return null;

  return (
    <section className="border-hairline mt-16 space-y-6 border-t pt-10">
      <h3 className="text-foreground text-xl font-bold tracking-tight">{title}</h3>
      <div className="grid grid-cols-1 gap-6 md:grid-cols-2 lg:grid-cols-3">
        {posts.map((post) => (
          <PostCard
            tagLabel={tagLabels?.[post.tags[0] ?? ""]}
            key={post.id}
            post={post}
            locale={locale}
            readingTimeLabel={readingTimeFormat ? readingTimeFormat(post.readingMinutes) : undefined}
          />
        ))}
      </div>
    </section>
  );
}
