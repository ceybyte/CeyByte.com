import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { setRequestLocale, getTranslations } from "next-intl/server";
import { ArrowLeft, Clock, Calendar, Tag } from "lucide-react";
import { routing } from "@/i18n/routing";
import { buildMetadata } from "@/lib/metadata";
import { getBlogPostBySlug, getAllBlogSlugs, getRelatedPosts } from "@/features/blog/source";
import { AlsoInEnglishBanner } from "@/features/blog/components/AlsoInEnglishBanner";
import { ShareButtons } from "@/features/blog/components/ShareButtons";
import { RelatedPosts } from "@/features/blog/components/RelatedPosts";

export function generateStaticParams() {
  const allSlugs = getAllBlogSlugs();
  const distinctSlugs = Array.from(new Set(allSlugs.map((s) => s.slug)));

  // Generate paths for all slugs across all 3 locales
  const params: Array<{ locale: string; slug: string }> = [];
  for (const locale of routing.locales) {
    for (const slug of distinctSlugs) {
      params.push({ locale, slug });
    }
  }
  return params;
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ locale: string; slug: string }>;
}): Promise<Metadata> {
  const { locale, slug } = await params;
  const post = getBlogPostBySlug(slug, locale);
  if (!post) return {};

  return buildMetadata({
    locale,
    path: `/blog/${slug}`,
    title: post.title,
    description: post.excerpt,
    ogImage: post.ogImageKey || undefined,
  });
}

export default async function BlogPostPage({
  params,
}: {
  params: Promise<{ locale: string; slug: string }>;
}) {
  const { locale, slug } = await params;
  setRequestLocale(locale);
  const t = await getTranslations({ locale, namespace: "blog" });

  const post = getBlogPostBySlug(slug, locale);
  if (!post) {
    notFound();
  }

  const dateFormatted = post.publishedAt
    ? new Date(post.publishedAt).toLocaleDateString(
        locale === "en" ? "en-US" : locale === "si" ? "si-LK" : "ta-LK",
        {
          year: "numeric",
          month: "long",
          day: "numeric",
        },
      )
    : "";

  const related = getRelatedPosts(post.slug, post.tags, locale, 2);
  const currentUrl = `https://ceybyte.com/${locale}/blog/${post.slug}`;

  const jsonLd = {
    "@context": "https://schema.org",
    "@type": "Article",
    headline: post.title,
    description: post.excerpt,
    datePublished: post.publishedAt ? new Date(post.publishedAt).toISOString() : undefined,
    author: post.author
      ? { "@type": "Person", name: post.author.name, url: post.author.url }
      : {
          "@type": "Organization",
          name: "Ceylon Byte",
          url: "https://ceybyte.com",
        },
    publisher: {
      "@type": "Organization",
      name: "Ceylon Byte",
      logo: {
        "@type": "ImageObject",
        url: "https://ceybyte.com/brand/logo.png",
      },
    },
    mainEntityOfPage: {
      "@type": "WebPage",
      "@id": currentUrl,
    },
  };

  return (
    <div className="bg-background min-h-screen pb-24">
      {/* JSON-LD Structured Data */}
      <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(jsonLd) }} />

      <article className="mx-auto max-w-4xl px-4 py-12 md:py-16">
        {/* Back Navigation */}
        <div className="mb-8">
          <Link
            href={`/${locale}/blog`}
            className="group text-muted hover:text-azure-text inline-flex items-center gap-2 font-mono text-xs transition-colors"
          >
            <ArrowLeft className="h-4 w-4 transition-transform group-hover:-translate-x-1" />
            <span>{t("backToBlog")}</span>
          </Link>
        </div>

        {/* Fallback Banner for untranslated articles */}
        {post.isFallback && <AlsoInEnglishBanner title={t("alsoInEnglish")} lead={t("alsoInEnglishLead")} />}

        {/* Article Header */}
        <header className="border-hairline space-y-6 border-b pb-10">
          {/* Metadata Strip */}
          <div className="text-muted flex flex-wrap items-center gap-3 font-mono text-xs">
            {post.tags.length > 0 && (
              <div className="flex flex-wrap items-center gap-1.5">
                <Tag className="text-azure-text h-3.5 w-3.5" />
                {post.tags.map((tag) => (
                  <span
                    key={tag}
                    className="border-hairline bg-surface-elevated text-2xs text-azure-text rounded-full border px-2 py-0.5 font-mono font-semibold uppercase"
                  >
                    {tag}
                  </span>
                ))}
              </div>
            )}

            {dateFormatted && (
              <div className="text-muted flex items-center gap-1.5">
                <Calendar className="text-muted h-3.5 w-3.5" />
                <span>{dateFormatted}</span>
              </div>
            )}

            <div className="text-azure-text flex items-center gap-1.5 font-semibold">
              <Clock className="h-3.5 w-3.5" />
              <span>{t("readingTime", { minutes: post.readingMinutes })}</span>
            </div>
          </div>

          {/* Title */}
          <h1 className="text-foreground text-3xl leading-[1.15] font-extrabold tracking-tight md:text-5xl">
            {post.title}
          </h1>

          {post.author && (
            <p className="text-sm">
              By{" "}
              <a href={post.author.url} className="text-azure-text underline underline-offset-4">
                {post.author.name}
              </a>
            </p>
          )}
          {/* Excerpt */}
          <p className="text-muted text-lg leading-relaxed font-normal md:text-xl">{post.excerpt}</p>
        </header>

        {/* Article Body */}
        <div className="py-12">
          <div className="prose-ceybyte max-w-none" dangerouslySetInnerHTML={{ __html: post.html }} />
        </div>

        {/* Share Buttons */}
        <ShareButtons
          title={post.title}
          url={currentUrl}
          copyLabel={t("copyLink")}
          copiedLabel={t("linkCopied")}
          shareLabel={t("share")}
        />

        {/* Related Posts */}
        <RelatedPosts
          posts={related}
          locale={locale}
          title={t("related")}
          readingTimeFormat={(m) => t("readingTime", { minutes: m })}
        />
      </article>
    </div>
  );
}
