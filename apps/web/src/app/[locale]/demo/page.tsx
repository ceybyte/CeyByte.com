import { buildMetadata } from "@/lib/metadata";
import { setRequestLocale } from "next-intl/server";
import { demoTitle, language } from "@/components/features/shops";
import { Checkout } from "./checkout";
export async function generateMetadata({ params }: { params: Promise<{ locale: string }> }) {
  const { locale } = await params;
  const copy = {
    en: [
      "Try CB POS online",
      "Scan sample products and practise a checkout in your browser before installing CB POS.",
    ],
    si: ["CB POS අත්හදා බලන්න", "CB POS ස්ථාපනය කිරීමට පෙර ආදර්ශ භාණ්ඩ යොදාගෙන බිල්පතක් සකසා බලන්න."],
    ta: [
      "CB POS செயலியை முயன்று பாருங்கள்",
      "CB POS ஐ நிறுவும் முன் மாதிரிப் பொருட்களைக் கொண்டு விற்பனை ரசீது தயாரித்துப் பாருங்கள்.",
    ],
  } as const;
  const [title, description] = copy[locale as keyof typeof copy] ?? copy.en;
  return buildMetadata({ locale, path: "/demo", title, description });
}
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
