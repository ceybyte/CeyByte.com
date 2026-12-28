"use client";

import { releaseFields, releaseCopy } from "@cbpos/shared/release-copy";
import { release } from "@/lib/constants";
import React, { useState, useEffect } from "react";
import { X, Save, Send, Loader2, Eye } from "lucide-react";
import { AdminDocArticle, updateDocArticle, createDocArticle, publishDocArticle } from "../api";
import { toast } from "sonner";

interface DocsEditorProps {
  categories?: Array<{ slug: string; nameEn: string }>;
  article: AdminDocArticle | null;
  onClose: () => void;
  onSaved: (updated: AdminDocArticle) => void;
}

export function DocsEditor({ categories = [], article, onClose, onSaved }: DocsEditorProps) {
  const isNew = !article?.id || article?.id === "new";

  const [title, setTitle] = useState(article?.title ?? "");
  const [slug, setSlug] = useState(article?.slug ?? "");
  const [categorySlug, setCategorySlug] = useState(article?.categorySlug ?? "getting-started");
  const [locale, setLocale] = useState<"en" | "si" | "ta">((article?.locale as "en" | "si" | "ta") ?? "en");
  const [summary, setSummary] = useState(article?.summary ?? "");
  const [bodyMd, setBodyMd] = useState(article?.bodyMd ?? "");
  const [status, setStatus] = useState<"draft" | "published">(article?.status ?? "draft");
  const [saving, setSaving] = useState(false);
  const [publishing, setPublishing] = useState(false);

  useEffect(() => {
    if (article) {
      setTitle(article.title ?? "");
      setSlug(article.slug ?? "");
      setCategorySlug(article.categorySlug ?? "getting-started");
      setLocale((article.locale as "en" | "si" | "ta") ?? "en");
      setSummary(article.summary ?? "");
      setBodyMd(article.bodyMd ?? "");
      setStatus(article.status ?? "draft");
    }
  }, [article]);

  if (!article) return null;

  async function handleSave() {
    setSaving(true);
    try {
      if (isNew) {
        if (!title.trim() || !slug.trim()) {
          toast.error("Title and slug are required");
          return;
        }
        const created = await createDocArticle({
          categorySlug,
          slug: slug.trim(),
          locale,
          title: title.trim(),
          summary: summary.trim(),
          bodyMd,
          status,
        });
        toast.success("Article created successfully");
        onSaved(created);
      } else {
        await updateDocArticle(article.id, {
          title,
          summary,
          bodyMd,
          status,
        });
        toast.success("Changes saved");
        onSaved({ ...article, title, summary, bodyMd, status });
      }
    } catch (err: unknown) {
      const msg = err instanceof Error ? err.message : "Failed to save article";
      toast.error(msg);
    } finally {
      setSaving(false);
    }
  }

  async function handlePublish() {
    setPublishing(true);
    try {
      if (isNew) {
        if (!title.trim() || !slug.trim()) {
          toast.error("Title and slug are required");
          return;
        }
        const created = await createDocArticle({
          categorySlug,
          slug: slug.trim(),
          locale,
          title: title.trim(),
          summary: summary.trim(),
          bodyMd,
          status: "published",
        });
        await publishDocArticle(created.id);
        setStatus("published");
        toast.success("Article created, published, and rebuild triggered!");
        onSaved({ ...created, status: "published" });
      } else {
        await updateDocArticle(article.id, { title, summary, bodyMd, status: "published" });
        await publishDocArticle(article.id);
        setStatus("published");
        toast.success("Article published and rebuild triggered!");
        onSaved({ ...article, title, summary, bodyMd, status: "published" });
      }
    } catch (err: unknown) {
      const msg = err instanceof Error ? err.message : "Failed to publish article";
      toast.error(msg);
    } finally {
      setPublishing(false);
    }
  }

  return (
    <div
      role="dialog"
      aria-modal="true"
      aria-label="Docs editor"
      className="fixed inset-0 z-50 flex items-center justify-center bg-black/80 p-4 backdrop-blur-xs"
    >
      <div className="border-hairline bg-surface flex max-h-[95dvh] w-full max-w-6xl flex-col overflow-y-auto rounded-lg border shadow-2xl sm:h-[90dvh]">
        {/* Header */}
        <div className="border-hairline flex flex-wrap items-center justify-between gap-2 border-b p-3">
          <div className="flex items-center gap-3">
            <h2 className="text-text-primary text-base font-bold">
              {isNew ? (
                <span>Create New Article</span>
              ) : (
                <>
                  Editing: <span className="text-azure font-mono">{article.slug}</span>
                </>
              )}
            </h2>
            <span className="bg-surface-elevated text-text-muted rounded px-2 py-0.5 font-mono text-[11px] uppercase">
              {isNew ? (
                <select
                  aria-label="Article language"
                  value={locale}
                  onChange={(e) => setLocale(e.target.value as "en" | "si" | "ta")}
                >
                  <option value="en">English</option>
                  <option value="si">සිංහල</option>
                  <option value="ta">தமிழ்</option>
                </select>
              ) : (
                locale
              )}
            </span>
            <span
              className={`rounded-full px-2 py-0.5 text-[10px] font-semibold ${
                status === "published" ? "bg-azure/10 text-azure" : "bg-canvas text-text-muted"
              }`}
            >
              {status}
            </span>
          </div>

          <div className="flex items-center gap-2">
            <button
              type="button"
              onClick={handleSave}
              disabled={saving || publishing || !bodyMd.trim() || !title.trim()}
              className="border-hairline bg-surface-elevated text-text-primary hover:border-azure/40 inline-flex items-center gap-1.5 rounded-md border px-3 py-1.5 text-xs font-medium"
            >
              {saving ? <Loader2 className="h-3 w-3 animate-spin" /> : <Save className="h-3 w-3" />}
              <span>{status === "published" ? "Save changes" : "Save draft"}</span>
            </button>

            <button
              type="button"
              onClick={handlePublish}
              disabled={publishing || saving || !bodyMd.trim() || !title.trim()}
              className="border-azure/40 bg-azure/10 text-azure hover:bg-azure/20 inline-flex items-center gap-1.5 rounded-md border px-3 py-1.5 text-xs font-semibold"
            >
              {publishing ? <Loader2 className="h-3 w-3 animate-spin" /> : <Send className="h-3 w-3" />}
              <span>Publish & Rebuild</span>
            </button>

            <button
              type="button"
              onClick={onClose}
              className="text-text-muted hover:text-text-primary rounded p-1"
              aria-label="Close"
            >
              <X className="h-5 w-5" />
            </button>
          </div>
        </div>

        {/* Metadata Inputs */}
        <div className="border-hairline bg-canvas/40 grid grid-cols-1 gap-4 border-b px-6 py-3 sm:grid-cols-4">
          <div className="sm:col-span-2">
            <label htmlFor="doc-title-input" className="text-text-muted block text-[11px] font-medium">
              Title
            </label>
            <input
              id="doc-title-input"
              type="text"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="e.g. Installing CB POS on Windows 11"
              className="border-hairline bg-canvas text-text-primary focus:border-azure mt-1 h-8 w-full rounded border px-2.5 text-xs focus:outline-none"
            />
          </div>

          <div>
            <label htmlFor="doc-slug-input" className="text-text-muted block text-[11px] font-medium">
              Slug
            </label>
            <input
              id="doc-slug-input"
              type="text"
              value={slug}
              disabled={!isNew}
              onChange={(e) => setSlug(e.target.value)}
              placeholder="e.g. windows-install"
              className="border-hairline bg-canvas text-text-primary focus:border-azure mt-1 h-8 w-full rounded border px-2.5 font-mono text-xs focus:outline-none disabled:opacity-60"
            />
          </div>

          <div>
            <label htmlFor="doc-cat-select" className="text-text-muted block text-[11px] font-medium">
              Category
            </label>
            <select
              id="doc-cat-select"
              value={categorySlug}
              disabled={!isNew}
              onChange={(e) => setCategorySlug(e.target.value)}
              className="border-hairline bg-canvas text-text-primary focus:border-azure mt-1 h-8 w-full rounded border px-2.5 text-xs focus:outline-none disabled:opacity-60"
            >
              {categories.map((c) => (
                <option key={c.slug} value={c.slug}>
                  {c.nameEn}
                </option>
              ))}
            </select>
          </div>

          <div className="sm:col-span-4">
            <label htmlFor="doc-summary-input" className="text-text-muted block text-[11px] font-medium">
              Summary / Excerpt
            </label>
            <input
              id="doc-summary-input"
              type="text"
              value={summary}
              onChange={(e) => setSummary(e.target.value)}
              placeholder="Brief description of the article..."
              className="border-hairline bg-canvas text-text-primary focus:border-azure mt-1 h-8 w-full rounded border px-2.5 text-xs focus:outline-none"
            />
          </div>
        </div>

        {/* Split Editor Pane */}
        <div className="divide-hairline grid grid-cols-1 divide-y sm:flex-1 sm:grid-cols-2 sm:divide-x sm:divide-y-0 sm:overflow-hidden">
          {/* Left: Raw Markdown Editor */}
          <div className="bg-canvas flex flex-col p-4">
            <span className="text-text-muted mb-2 font-mono text-[11px]">Markdown Source</span>
            <select
              aria-label="Insert current release detail"
              className="bg-canvas my-2 rounded border p-2"
              value=""
              onChange={(e) => {
                const el = e.currentTarget.nextElementSibling as HTMLTextAreaElement;
                const start = el.selectionStart;
                const token = "{{" + e.target.value + "}}";
                setBodyMd(bodyMd.slice(0, start) + token + bodyMd.slice(el.selectionEnd));
                requestAnimationFrame(() => {
                  el.focus();
                  el.setSelectionRange(start + token.length, start + token.length);
                });
              }}
            >
              <option value="" disabled>
                Insert release detail…
              </option>
              {releaseFields.map((k) => (
                <option key={k} value={k}>
                  {k}
                </option>
              ))}
            </select>
            <textarea
              value={bodyMd}
              onChange={(e) => setBodyMd(e.target.value)}
              placeholder="Write article in GitHub flavored markdown..."
              className="border-hairline bg-surface text-text-primary focus:border-azure min-h-56 flex-1 resize-none rounded border p-3 font-mono text-xs focus:outline-none"
            />
          </div>

          {/* Right: Live Preview */}
          <div className="bg-surface flex flex-col overflow-y-auto p-4">
            <span className="text-text-muted mb-2 flex items-center gap-1.5 font-mono text-[11px]">
              <Eye className="h-3 w-3" />
              <span>Preview</span>
            </span>
            <div className="prose prose-invert border-hairline bg-canvas max-w-none rounded border p-4 text-xs">
              <h1 className="text-text-primary text-base font-bold">{title || "Untitled Article"}</h1>
              {summary && <p className="text-text-muted italic">{summary}</p>}
              <hr className="border-hairline my-3" />
              <div className="text-text-primary font-sans whitespace-pre-wrap">
                {releaseCopy(bodyMd, release, categorySlug !== "release-notes") || "No content entered yet."}
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
