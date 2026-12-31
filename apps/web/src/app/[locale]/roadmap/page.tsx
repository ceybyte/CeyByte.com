import { buildMetadata } from "@/lib/metadata";
import { setRequestLocale } from "next-intl/server";
import { Roadmap } from "@/features/feedback/components/Roadmap";

export async function generateMetadata({ params }: { params: Promise<{ locale: string }> }) {
  const { locale } = await params;
  const copy = {
    en: [
      "CB POS development roadmap",
      "See which requests are planned, in progress or already shipped for CB POS.",
    ],
    si: ["CB POS සංවර්ධන සැලැස්ම", "සැලසුම් කළ, දැනට සකසමින් පවතින සහ නිකුත් කළ CB POS විශේෂාංග බලන්න."],
    ta: ["CB POS மேம்பாட்டுத் திட்டம்", "திட்டமிட்டுள்ள, உருவாக்கி வரும் மற்றும் வெளியிட்டுள்ள CB POS வசதிகளைப் பாருங்கள்."],
  } as const;
  const [title, description] = copy[locale as keyof typeof copy] ?? copy.en;
  return buildMetadata({ locale, path: "/roadmap", title, description });
}
export default async function Page({ params }: { params: Promise<{ locale: string }> }) {
  const { locale } = await params;
  setRequestLocale(locale);
  return <Roadmap locale={locale} />;
}
