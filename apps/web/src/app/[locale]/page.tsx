import { FounderSection } from "@/components/home/founder-section";
import { setRequestLocale } from "next-intl/server";

import { BentoGrid } from "@/components/home/bento-grid";
import { HowItWorksSection } from "@/components/home/how-it-works-section";
import { FinalBannerSection } from "@/components/home/final-banner-section";
import { release } from "@/lib/constants";
import { FaqSection } from "@/components/home/faq-section";
import { HeroSection } from "@/components/home/hero-section";
import { JsonLd, organizationSchema, websiteSchema, softwareSchema } from "@/lib/json-ld";
type Props = { params: Promise<{ locale: string }> };
export default async function HomePage({ params }: Props) {
  const { locale } = await params;
  setRequestLocale(locale);
  return (
    <>
      <JsonLd schema={organizationSchema()} />
      <JsonLd schema={websiteSchema(locale)} />
      <JsonLd schema={softwareSchema()} />
      <HeroSection />
      <BentoGrid />
      <HowItWorksSection sizeMb={Math.round(release.exe_size / 1048576)} />
      <FounderSection locale={locale} />
      <FaqSection locale={locale} />
      <FinalBannerSection />
    </>
  );
}
