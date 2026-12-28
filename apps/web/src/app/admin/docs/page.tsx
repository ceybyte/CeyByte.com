"use client";

import React, { useEffect, useState, useCallback } from "react";
import { BookOpen, Folder, Edit3, Trash2, Plus, RefreshCw } from "lucide-react";
import {
  AdminDocArticle,
  AdminDocCategory,
  fetchDocsCategories,
  fetchDocArticles,
  deleteDocArticle,
  triggerRebuild,
} from "@/features/admin/api";
import { DocsEditor } from "@/features/admin/components/docs-editor";
import { toast } from "sonner";

export default function AdminDocsPage() {
  const [categories, setCategories] = useState<AdminDocCategory[]>([]);
  const [articles, setArticles] = useState<AdminDocArticle[]>([]);
  const [selectedCategory, setSelectedCategory] = useState<string>("all");
  const [selectedArticle, setSelectedArticle] = useState<AdminDocArticle | null>(null);
  const [rebuilding, setRebuilding] = useState(false);

  const [failed, setFailed] = useState(false);
  const loadData = useCallback(async () => {
    setFailed(false);
    try {
      const [cats, docs] = await Promise.all([fetchDocsCategories(), fetchDocArticles()]);
      setCategories(cats.items);
      setArticles(docs.items);
    } catch {
      setFailed(true);
    }
  }, []);
  useEffect(() => {
    loadData();
  }, [loadData]);

  async function handleReindex() {
    setRebuilding(true);
    try {
      await triggerRebuild("admin_docs_reindex");
      toast.success("Search index rebuild triggered on GitHub Actions");
    } catch (err: unknown) {
      const msg = err instanceof Error ? err.message : "Failed to trigger reindex";
      toast.error(msg);
    } finally {
      setRebuilding(false);
    }
  }

  function handleCreateArticle() {
    setSelectedArticle({
      id: "new",
      categorySlug: selectedCategory === "all" ? (categories[0]?.slug ?? "") : selectedCategory,
      slug: "",
      locale: "en",
      title: "",
      summary: "",
      bodyMd: "",
      status: "draft",
      sortOrder: 0,
      createdAt: Date.now(),
      updatedAt: Date.now(),
    });
  }

  async function handleDelete(article: AdminDocArticle) {
    if (!confirm(`Are you sure you want to delete article "${article.title}"?`)) {
      return;
    }
    try {
      await deleteDocArticle(article.id);
      setArticles((prev) => prev.filter((a) => a.id !== article.id));
      if (selectedArticle?.id === article.id) setSelectedArticle(null);
      toast.success("Article deleted");
    } catch (err: unknown) {
      const msg = err instanceof Error ? err.message : "Failed to delete article";
      toast.error(msg);
    }
  }

  function handleArticleSaved(updated: AdminDocArticle) {
    setArticles((prev) => {
      const exists = prev.some((a) => a.id === updated.id);
      if (exists) {
        return prev.map((a) => (a.id === updated.id ? updated : a));
      }
      return [updated, ...prev];
    });
    setSelectedArticle(null);
    void loadData();
  }

  const filteredArticles =
    selectedCategory === "all" ? articles : articles.filter((a) => a.categorySlug === selectedCategory);

  return (
    <div className="space-y-4">
      {failed && (
        <p role="alert">
          Could not load documentation.{" "}
          <button onClick={loadData} className="underline">
            Retry
          </button>
        </p>
      )}
      {/* Header */}
      <div className="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
        <div>
          <h1 className="text-text-primary text-xl font-bold tracking-tight">Documentation CMS</h1>
          <p className="text-text-muted text-xs">
            Manage multilingual documentation articles and search indexes
          </p>
        </div>
        <div className="flex items-center gap-2">
          <button
            type="button"
            disabled={!categories.length || failed}
            onClick={handleCreateArticle}
            className="border-azure/40 bg-azure/10 text-azure hover:bg-azure/20 inline-flex items-center gap-1.5 rounded-md border px-3 py-1.5 text-xs font-semibold"
          >
            <Plus className="h-3.5 w-3.5" />
            <span>Add Article</span>
          </button>
          <button
            type="button"
            onClick={handleReindex}
            disabled={rebuilding}
            className="border-hairline bg-surface-elevated text-text-muted hover:border-azure/40 hover:text-text-primary inline-flex items-center gap-1.5 rounded-md border px-3 py-1.5 text-xs font-medium"
          >
            <RefreshCw className={`h-3 w-3 ${rebuilding ? "text-azure animate-spin" : ""}`} />
            <span>Rebuild search index</span>
          </button>
        </div>
      </div>

      {/* Main Split Layout */}
      <div className="grid grid-cols-1 gap-4 lg:grid-cols-4">
        {/* Left: Category tree */}
        <div className="border-hairline bg-surface rounded-lg border p-4">
          <h2 className="text-text-muted mb-3 text-xs font-semibold tracking-wider uppercase">
            Categories ({categories.length})
          </h2>
          <div className="space-y-1">
            <button
              type="button"
              onClick={() => setSelectedCategory("all")}
              className={`flex w-full items-center justify-between rounded px-2.5 py-1.5 text-xs transition-colors ${
                selectedCategory === "all"
                  ? "bg-azure/10 text-azure font-semibold"
                  : "text-text-muted hover:bg-surface-elevated hover:text-text-primary"
              }`}
            >
              <span>All Articles</span>
              <span className="font-mono text-[11px]">{articles.length}</span>
            </button>
            {categories.map((c) => {
              const count = articles.filter((a) => a.categorySlug === c.slug).length;
              return (
                <button
                  key={c.id}
                  type="button"
                  onClick={() => setSelectedCategory(c.slug)}
                  className={`flex w-full items-center justify-between rounded px-2.5 py-1.5 text-xs transition-colors ${
                    selectedCategory === c.slug
                      ? "bg-azure/10 text-azure font-semibold"
                      : "text-text-muted hover:bg-surface-elevated hover:text-text-primary"
                  }`}
                >
                  <div className="flex items-center gap-2">
                    <Folder className="h-3.5 w-3.5" />
                    <span>{c.nameEn}</span>
                  </div>
                  <span className="font-mono text-[11px]">{count}</span>
                </button>
              );
            })}
          </div>
        </div>

        {/* Right: Articles Table */}
        <div className="border-hairline bg-surface overflow-hidden rounded-lg border lg:col-span-3">
          <div className="overflow-x-auto">
            <table className="w-full text-left text-xs">
              <thead className="border-hairline bg-surface-elevated text-text-muted border-b">
                <tr>
                  <th className="px-4 py-3 font-medium">Article Title</th>
                  <th className="px-4 py-3 font-medium">Category</th>
                  <th className="px-4 py-3 font-medium">Slug</th>
                  <th className="px-4 py-3 font-medium">Translations</th>
                  <th className="px-4 py-3 font-medium">Status</th>
                  <th className="px-4 py-3 text-right font-medium">Actions</th>
                </tr>
              </thead>
              <tbody className="divide-hairline divide-y">
                {filteredArticles.map((a) => (
                  <tr
                    key={a.id}
                    onClick={() => setSelectedArticle(a)}
                    className="hover:bg-surface-elevated/60 h-11 cursor-pointer transition-colors"
                  >
                    <td className="text-text-primary px-4 py-2 font-medium">
                      <div className="flex items-center gap-2">
                        <BookOpen className="text-azure h-3.5 w-3.5" />
                        <span>{a.title}</span>
                      </div>
                    </td>
                    <td className="text-text-muted px-4 py-2 capitalize">{a.categorySlug}</td>
                    <td className="text-text-muted px-4 py-2 font-mono">{a.slug}</td>
                    <td className="px-4 py-2">
                      {/* Translation Status Dots EN / SI / TA */}
                      <div className="flex items-center gap-1.5 font-mono text-[10px]">
                        <span className="text-azure flex items-center gap-0.5">
                          <span className="bg-azure h-1.5 w-1.5 rounded-full" />
                          <span>EN</span>
                        </span>
                        <span className="text-text-muted flex items-center gap-0.5">
                          <span className="h-1.5 w-1.5 rounded-full bg-amber-500/70" />
                          <span>SI</span>
                        </span>
                        <span className="text-text-muted flex items-center gap-0.5">
                          <span className="bg-surface-elevated border-hairline h-1.5 w-1.5 rounded-full border" />
                          <span>TA</span>
                        </span>
                      </div>
                    </td>
                    <td className="px-4 py-2">
                      <span
                        className={`inline-flex items-center rounded-full px-2 py-0.5 text-[10px] font-medium ${
                          a.status === "published"
                            ? "bg-azure/10 text-azure"
                            : "bg-surface-elevated text-text-muted"
                        }`}
                      >
                        {a.status}
                      </span>
                    </td>
                    <td className="px-4 py-2 text-right">
                      <div
                        className="flex items-center justify-end gap-1.5"
                        onClick={(e) => e.stopPropagation()}
                      >
                        <button
                          type="button"
                          onClick={() => setSelectedArticle(a)}
                          className="border-hairline bg-surface-elevated text-text-muted hover:text-text-primary inline-flex items-center gap-1 rounded border px-2 py-1 text-[11px] font-medium"
                        >
                          <Edit3 className="h-3 w-3" />
                          <span>Edit</span>
                        </button>
                        <button
                          type="button"
                          onClick={() => handleDelete(a)}
                          className="inline-flex items-center gap-1 rounded border border-rose-500/30 bg-rose-500/10 px-2 py-1 text-[11px] font-medium text-rose-400 hover:bg-rose-500/20"
                          title="Delete article"
                        >
                          <Trash2 className="h-3 w-3" />
                        </button>
                      </div>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      </div>

      {/* Split Editor Modal */}
      <DocsEditor
        categories={categories}
        article={selectedArticle}
        onClose={() => setSelectedArticle(null)}
        onSaved={handleArticleSaved}
      />
    </div>
  );
}
