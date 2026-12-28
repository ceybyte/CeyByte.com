"use client";

import React, { useEffect, useState } from "react";
import { BlogList } from "@/features/admin/components/blog-list";
import { fetchAdminBlogPosts, type AdminBlogPost } from "@/features/admin/api";
import { Loader2 } from "lucide-react";

export default function AdminBlogPage() {
  const [posts, setPosts] = useState<AdminBlogPost[]>([]);
  const [failed, setFailed] = useState(false);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    async function load() {
      try {
        const all: AdminBlogPost[] = [];
        while (true) {
          const res = await fetchAdminBlogPosts({ offset: all.length });
          all.push(...res.items);
          if (!res.items.length || all.length >= res.total) break;
        }
        setPosts(all);
      } catch {
        setFailed(true);
      } finally {
        setLoading(false);
      }
    }
    load();
  }, []);

  if (failed)
    return (
      <p role="alert">
        Could not load articles.{" "}
        <button className="underline" onClick={() => window.location.reload()}>
          Retry
        </button>
      </p>
    );
  if (loading) {
    return (
      <div className="flex min-h-[300px] items-center justify-center">
        <Loader2 className="h-6 w-6 animate-spin text-cyan-400" />
      </div>
    );
  }

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-foreground text-xl font-bold tracking-tight">Blog Articles</h1>
        <p className="text-text-muted text-xs">Manage announcements, tax guides, and merchant case studies</p>
      </div>
      <BlogList initialPosts={posts} />
    </div>
  );
}
