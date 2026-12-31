import { SetupCost } from "@/features/blog/components/SetupCost";
import { Artwork, ProductFigure } from "@/features/blog/components/Artwork";
import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { setRequestLocale, getTranslations } from "next-intl/server";
import { ArrowLeft, Clock, Calendar, Tag } from "lucide-react";
import { routing } from "@/i18n/routing";
import { buildMetadata } from "@/lib/metadata";
import { blogModifiedAt, getBlogPostBySlug, getAllBlogSlugs, getRelatedPosts } from "@/features/blog/source";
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
    ogImage: post.ogImageKey || `/og/${locale}/${slug}.png`,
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

  const tagLabels: Record<string, string> = {
    guides: t("tags.guides"),
    hardware: t("tags.hardware"),
    tax: t("tags.tax"),
    releases: t("tags.releases"),
    stories: t("tags.stories"),
  };
  const related = getRelatedPosts(post.slug, post.tags, locale, 3);
  const body = post.html
    .replaceAll('href="/donations"', `href="/${locale}/donate/"`)
    .replaceAll('href="/docs/hardware/receipt-printer"', `href="/${locale}/docs/hardware/receipt-printer/"`)
    .replace(/^\s*<h1\b[^>]*>[\s\S]*?<\/h1>/i, "");
  const split = body.match(/^\s*(?:<h2\b[^>]*>[\s\S]*?<\/h2>\s*)?<p\b[^>]*>[\s\S]*?<\/p>/i)?.[0].length ?? 0;
  const currentUrl = `https://ceybyte.com/${locale}/blog/${post.slug}/`;

  const jsonLd = {
    "@context": "https://schema.org",
    "@type": "Article",
    headline: post.title,
    inLanguage: locale,
    image: `https://ceybyte.com/og/${locale}/${post.slug}.png`,
    description: post.excerpt,
    dateModified: blogModifiedAt(post),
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
        url: "https://ceybyte.com/icon.png",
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

      <article className="mx-auto max-w-6xl px-5 py-7 md:py-12">
        {/* Back Navigation */}
        <div className="mb-8">
          <Link
            href={`/${locale}/blog`}
            className="group text-muted hover:text-azure-text inline-flex items-center gap-2 text-sm transition-colors"
          >
            <ArrowLeft className="h-4 w-4 transition-transform group-hover:-translate-x-1" />
            <span>{t("backToBlog")}</span>
          </Link>
        </div>

        {/* Fallback Banner for untranslated articles */}
        {post.isFallback && <AlsoInEnglishBanner title={t("alsoInEnglish")} lead={t("alsoInEnglishLead")} />}

        {/* Article Header */}
        <header className="border-hairline grid items-center gap-7 border-b pb-10 lg:grid-cols-2 lg:gap-12">
          <div className="space-y-4">
            {/* Metadata Strip */}
            <div className="text-muted flex flex-wrap items-center gap-3 text-sm">
              {post.tags.length > 0 && (
                <div className="flex flex-wrap items-center gap-1.5">
                  <Tag className="text-azure-text h-3.5 w-3.5" />
                  {post.tags.map((tag) => (
                    <span key={tag} className="text-azure-text font-semibold capitalize">
                      {tagLabels[tag] ?? tag}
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
            <h1 className="text-foreground text-3xl leading-tight font-extrabold tracking-tight [overflow-wrap:anywhere] md:text-5xl">
              {post.title}
            </h1>

            {post.author && (
              <p className="text-sm">
                {locale === "si" ? "රචනය" : locale === "ta" ? "எழுதியவர்" : "By"}{" "}
                <a href={post.author.url} className="text-azure-text underline underline-offset-4">
                  {post.author.name}
                </a>
              </p>
            )}
            {/* Excerpt */}
            <p className="text-muted text-lg leading-relaxed font-normal md:text-xl">{post.excerpt}</p>
          </div>
          <Artwork post={post} priority />
        </header>

        {/* Article Body */}
        <div className="mx-auto max-w-[45rem] pt-9">
          <div className="prose-ceybyte pb-10 text-lg leading-relaxed [overflow-wrap:anywhere] [&_img]:mx-auto [&_img]:my-8 [&_img]:rounded-xl [&_table]:block [&_table]:overflow-x-auto">
            {split > 0 && <div dangerouslySetInnerHTML={{ __html: body.slice(0, split) }} />}
            <ProductFigure post={post} />
            <div dangerouslySetInnerHTML={{ __html: split > 0 ? body.slice(split) : body }} />
          </div>
          {post.translationKey === "pos-cost-sri-lanka" && <SetupCost />}
          {/* Share Buttons */}
          <ShareButtons
            title={post.title}
            url={currentUrl}
            copyLabel={t("copyLink")}
            copiedLabel={t("linkCopied")}
            shareLabel={t("share")}
          />
        </div>
        {/* Related Posts */}
        <RelatedPosts
          tagLabels={tagLabels}
          posts={related}
          locale={locale}
          title={t("related")}
          readingTimeFormat={(m) => t("readingTime", { minutes: m })}
        />
      </article>
    </div>
  );
}
