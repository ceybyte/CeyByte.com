import { setRequestLocale } from "next-intl/server";
import { Roadmap } from "@/features/feedback/components/Roadmap";
export const metadata = { title: "CB POS Roadmap" };
export default async function Page({ params }: { params: Promise<{ locale: string }> }) {
  const { locale } = await params;
  setRequestLocale(locale);
  return <Roadmap locale={locale} />;
}
