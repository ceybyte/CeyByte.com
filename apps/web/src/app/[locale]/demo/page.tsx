import { setRequestLocale } from "next-intl/server";
import { demoTitle, language } from "@/components/features/shops";
import { Checkout } from "./checkout";
export default async function Page({ params }: { params: Promise<{ locale: string }> }) {
  const { locale } = await params;
  setRequestLocale(locale);
  const lang = language(locale);
  return (
    <section className="mx-auto max-w-4xl px-5 py-14">
      <h1 className="text-3xl font-semibold">{demoTitle[lang]}</h1>
      <Checkout lang={lang} />
    </section>
  );
}
