import type { Metadata } from "next";
import { setRequestLocale } from "next-intl/server";
import { routing } from "@/i18n/routing";
import { buildMetadata } from "@/lib/metadata";
import { FeedbackBoard } from "@/features/feedback/components/FeedbackBoard";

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
      "Feedback Tracker",
      "Public bug and feature tracker for CB POS. Submit issues, suggest features, and track development progress in Sri Lanka.",
    ],
    si: ["CB POS ගැටලු සහ යෝජනා", "ගැටලු වාර්තා කරන්න, නව පහසුකම් යෝජනා කරන්න, ඔබේ ඉල්ලීමේ ප්‍රගතිය බලන්න."],
    ta: [
      "CB POS சிக்கல்களும் பரிந்துரைகளும்",
      "சிக்கல்களைத் தெரிவிக்கலாம், புதிய வசதிகளைப் பரிந்துரைக்கலாம், கோரிக்கைகளின் நிலையையும் பார்க்கலாம்.",
    ],
  } as const;
  const [title, description] = copy[locale as keyof typeof copy] ?? copy.en;
  return buildMetadata({
    locale,
    path: "/feedback",
    title,
    description,
  });
}

export default async function FeedbackPage({ params }: { params: Promise<{ locale: string }> }) {
  const { locale } = await params;
  setRequestLocale(locale);

  return <FeedbackBoard locale={locale} />;
}
