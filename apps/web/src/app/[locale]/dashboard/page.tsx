import { getTranslations, setRequestLocale } from "next-intl/server";
import { routing } from "@/i18n/routing";
import { OverviewView } from "@/features/dashboard/components/OverviewView";

export function generateStaticParams() {
  return routing.locales.map((locale) => ({ locale }));
}

type Props = {
  params: Promise<{ locale: string }>;
};

export default async function DashboardPage({ params }: Props) {
  const { locale } = await params;
  setRequestLocale(locale);
  const t = await getTranslations({ locale, namespace: "dash" });

  return (
    <OverviewView
      locale={locale}
      copy={{
        overviewTitle: t("overview.title"),
        statusListed: t("status.listed"),
        statusPrivate: t("status.private"),
        statusHidden: t("status.hidden"),
        statusHiddenBody: t("status.hiddenBody"),
        supporter: t.raw("supporter"),
        updateAvailable: t.raw("update.available"),
        updateCta: t("update.cta"),
      }}
    />
  );
}
