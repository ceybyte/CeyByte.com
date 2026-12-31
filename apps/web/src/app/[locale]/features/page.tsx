import { getBlogPosts } from "@/features/blog/source";
import type { Metadata } from "next";
import { setRequestLocale } from "next-intl/server";
import { routing } from "@/i18n/routing";
import { buildMetadata } from "@/lib/metadata";
import { FeaturesHero } from "@/components/features/features-hero";
import { CategorySwitcher } from "@/components/features/category-switcher";
import { FeaturesSpecMatrix } from "@/components/features/features-spec-matrix";
import { FinalBannerSection } from "@/components/home/final-banner-section";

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
      "Features by Shop Type · CB POS",
      "Explore CB POS features for Sri Lankan grocery stores, pharmacies, hardware shops, and retail counters. Offline billing, zero subscriptions, automated VAT/SSCL.",
    ],
    si: [
      "වෙළඳසැලේ වර්ගය අනුව CB POS පහසුකම්",
      "සිල්ලර වෙළඳසැල්, ඔසුසල් සහ ගොඩනැගිලි ද්‍රව්‍ය අලෙවිසැල් සඳහා බිල්පත් සහ තොග කළමනාකරණ පහසුකම් බලන්න.",
    ],
    ta: [
      "கடை வகைக்கு ஏற்ப CB POS வசதிகள்",
      "மளிகைக் கடைகள், மருந்தகங்கள் மற்றும் வன்பொருள் கடைகளில் விற்பனையையும் சரக்கு இருப்பையும் நிர்வகிக்கும் முறைகளை அறியுங்கள்.",
    ],
  } as const;
  const [title, description] = copy[locale as keyof typeof copy] ?? copy.en;
  return buildMetadata({
    locale,
    path: "/features",
    title,
    description,
  });
}

type Props = {
  params: Promise<{ locale: string }>;
};

export default async function FeaturesPage({ params }: Props) {
  const { locale } = await params;
  setRequestLocale(locale);
  const costGuide = getBlogPosts(locale).find((post) => post.translationKey === "pos-cost-sri-lanka");

  return (
    <div className="bg-canvas min-h-[calc(100vh-var(--header-h))]">
      <FeaturesHero />
      <CategorySwitcher />
      <FeaturesSpecMatrix costSlug={costGuide?.slug} />
      <FinalBannerSection />
    </div>
  );
}
