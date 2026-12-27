"use client";
import { useTranslations } from "next-intl";
import { Link } from "@/i18n/routing";
import { useStats } from "@/lib/use-stats";

export function TelemetryStrip() {
  const t = useTranslations("home");
  const { stats } = useStats();
  return (
    <aside className="bg-surface mt-12 flex flex-wrap items-center justify-between gap-5 px-6 py-7 text-lg sm:px-9">
      <strong>{t("stats.price")}</strong>
      <span>{t("hero.assurance.2")}</span>
      <Link href="/map" className="text-azure-text hover:underline">
        {stats
          ? t("mapTeaser.title", { shops: stats.listedShops, covered: stats.districtsCovered })
          : t("mapTeaser.cta")}
      </Link>
    </aside>
  );
}
