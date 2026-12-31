import { processMarkdown } from "@cbpos/shared/markdown";
import releases from "../../../../.content/releases.json";
import { release } from "@/lib/constants";
import type { Metadata } from "next";
import { setRequestLocale, getTranslations } from "next-intl/server";
import { routing } from "@/i18n/routing";
import { buildMetadata } from "@/lib/metadata";

import { LatestReleaseCard, type ReleaseCardData } from "@/components/releases/latest-release-card";
import { VerifyExpander } from "@/components/releases/verify-expander";
import { ChangelogTimeline } from "@/components/releases/changelog-timeline";

export function generateStaticParams() {
  return routing.locales.map((locale) => ({ locale }));
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ locale: string }>;
}): Promise<Metadata> {
  const { locale } = await params;
  const copy = {
    en: [
      "Releases and Changelog",
      "All released versions of CB POS for Windows, with SHA-256 installer checksums, integrity verification commands, and full changelogs.",
    ],
    si: [
      "CB POS අනුවාද සහ වෙනස්කම්",
      "Windows සඳහා නිකුත් කළ CB POS අනුවාද, ඒවායේ වෙනස්කම් සහ ස්ථාපන ගොනු පරීක්ෂා කිරීමට අවශ්‍ය SHA-256 අගයන් බලන්න.",
    ],
    ta: [
      "CB POS பதிப்புகளும் மாற்றங்களும்",
      "Windows கணினிகளுக்கான CB POS பதிப்புகள், ஒவ்வொரு பதிப்பிலும் உள்ள மாற்றங்கள் மற்றும் நிறுவல் கோப்புகளின் SHA-256 மதிப்புகளைப் பார்க்கலாம்.",
    ],
  } as const;
  const [title, description] = copy[locale as keyof typeof copy] ?? copy.en;
  return buildMetadata({
    locale,
    path: "/releases",
    title,
    description,
  });
}

type Props = {
  params: Promise<{ locale: string }>;
};

export default async function ReleasesPage({ params }: Props) {
  const { locale } = await params;
  setRequestLocale(locale);

  const t = await getTranslations({ locale, namespace: "releases" });
  const timeline = await Promise.all(
    releases.map(async ({ id, version, release_date, is_latest, is_yanked, changelog }) => ({
      id,
      version,
      release_date,
      is_latest,
      is_yanked,
      notesHtml: (await processMarkdown(changelog ?? "", { locale, highlight: false })).html,
    })),
  );
  const latestRelease = release;
  const latestCardData: ReleaseCardData = { ...release, download_url: "/api/download/latest" };
  return (
    <div className="bg-canvas min-h-[calc(100vh-var(--header-h))]">
      {/* Full-width Hero Header matching Features */}
      <section className="border-hairline bg-surface/30 relative overflow-hidden border-b py-14 sm:py-20">
        <div className="container mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
          <div className="max-w-3xl">
            <h1 className="text-display text-text mt-3 text-3xl font-extrabold tracking-tight sm:text-4xl lg:text-5xl">
              {t("title")}
            </h1>
            <p className="text-muted mt-4 text-base leading-relaxed sm:text-lg">{t("lead")}</p>
            <p className="text-muted/70 mt-3 text-xs italic">{t("asIs")}</p>
          </div>
        </div>
      </section>

      {/* Main Content */}
      <div className="container mx-auto max-w-4xl space-y-10 px-4 py-12 sm:px-6 sm:py-16 lg:px-8">
        {/* Large Card for Latest Version */}
        <LatestReleaseCard release={latestCardData} locale={locale} />

        {/* File Integrity Verification Expander */}
        <VerifyExpander version={latestRelease.version} />

        {/* Full Version Changelog Timeline */}
        <ChangelogTimeline releases={timeline} staticLatestVersion={latestRelease.version} />
      </div>
    </div>
  );
}
