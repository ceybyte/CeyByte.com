import { setRequestLocale } from "next-intl/server";
import { FaqSection } from "@/components/home/faq-section";
import { HeroSection } from "@/components/home/hero-section";
import { JsonLd, softwareSchema } from "@/lib/json-ld";
type Props = { params: Promise<{ locale: string }> };
export default async function HomePage({ params }: Props) {
  const { locale } = await params;
  setRequestLocale(locale);
  return (
    <>
      <JsonLd schema={softwareSchema()} />
      <HeroSection />
      <FaqSection />
    </>
  );
}
