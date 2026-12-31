import type { Metadata } from "next";
import { setRequestLocale, getTranslations } from "next-intl/server";
import { Rss } from "lucide-react";
import { routing } from "@/i18n/routing";
import { buildMetadata } from "@/lib/metadata";
import { getBlogPosts, getAlsoInEnglishPosts } from "@/features/blog/source";
import { BlogView } from "@/features/blog/components/BlogView";
import { blogPreview, type TagItem } from "@/features/blog/types";

export function generateStaticParams() {
  return routing.locales.map((locale) => ({ locale }));
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ locale: string }>;
}): Promise<Metadata> {
  const { locale } = await params;
  const t = await getTranslations({ locale, namespace: "blog" });

  return buildMetadata({
    locale,
    path: "/blog",
    title: t("title"),
    description: t("lead"),
  });
}

export default async function BlogIndexPage({ params }: { params: Promise<{ locale: string }> }) {
  const { locale } = await params;
  setRequestLocale(locale);
  const t = await getTranslations({ locale, namespace: "blog" });

  const posts = getBlogPosts(locale).map(blogPreview);
  const alsoInEnglishPosts = getAlsoInEnglishPosts(locale).map(blogPreview);

  const tagItems: TagItem[] = [
    { key: "all", label: t("tags.all") },
    { key: "guides", label: t("tags.guides") },
    { key: "releases", label: t("tags.releases") },
    { key: "tax", label: t("tags.tax") },
    { key: "stories", label: t("tags.stories") },
    { key: "hardware", label: t("tags.hardware") },
  ];

  return (
    <div className="bg-background min-h-screen pb-20">
      <div className="mx-auto max-w-6xl space-y-5 px-4 py-8 md:py-12">
        {/* Header Strip */}
        <div className="grid grid-cols-[1fr_auto] items-center gap-x-4 gap-y-2">
          <div className="contents">
            <h1 className="text-foreground text-3xl font-extrabold tracking-tight md:text-6xl lg:text-7xl">
              {t("title")}
            </h1>
            <p className="text-muted col-span-full row-start-2 max-w-2xl text-base leading-relaxed md:text-lg">
              {t("lead")}
            </p>
          </div>

          <div className="col-start-2 row-start-1 flex items-center gap-3">
            <a
              href={`/${locale}/blog/rss.xml`}
              target="_blank"
              rel="noopener noreferrer"
              className="text-azure-text inline-flex min-h-11 items-center gap-2 text-sm font-medium hover:underline"
            >
              <Rss className="text-azure-text h-4 w-4" />
              <span>{t("rss")}</span>
            </a>
          </div>
        </div>

        {/* Interactive Blog View with Tag Filtering */}
        <BlogView
          posts={posts}
          alsoInEnglishPosts={alsoInEnglishPosts}
          locale={locale}
          tagItems={tagItems}
          copy={{
            empty: t("empty"),
            featured: t("featured"),
            alsoInEnglish: t("alsoInEnglish"),
            alsoInEnglishLead: t("alsoInEnglishLead"),
          }}
        />
      </div>
    </div>
  );
}
