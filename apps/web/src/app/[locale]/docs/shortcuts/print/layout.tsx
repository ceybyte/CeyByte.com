import { buildMetadata } from "@/lib/metadata";
import { getTranslations } from "next-intl/server";
export async function generateMetadata({ params }: { params: Promise<{ locale: string }> }) {
  const { locale } = await params;
  const t = await getTranslations({ locale, namespace: "docs.shortcuts" });
  return buildMetadata({
    locale,
    path: "/docs/shortcuts/print",
    title: t("printTitle"),
    description: t("printSubtitle"),
  });
}
export default function PrintLayout({ children }: { children: React.ReactNode }) {
  return children;
}
