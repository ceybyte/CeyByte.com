import { Link } from "@/i18n/routing";
import { language, shops, shopKeys } from "@/components/features/shops";
import Image from "next/image";
import { useLocale, useTranslations } from "next-intl";
import { TaxCard } from "./bento/tax-card";

export function BentoGrid() {
  const locale = useLocale();
  const t = useTranslations("home");
  const sections = [
    ["keyboard", "05_pos_payment"],
    ["receipts", "40_settings_receipt"],
    ["hardware", "41_settings_hardware"],
  ] as const;
  return (
    <section id="features" className="bg-surface py-16 sm:py-24">
      <div className="mx-auto max-w-7xl space-y-14 px-5 sm:px-8 lg:px-12">
        <h2 className="max-w-3xl text-3xl font-bold tracking-tight text-balance sm:text-5xl">
          {t("solution.title")}
        </h2>
        {sections.map(([name, file], index) => {
          const src = `/pos/${locale}-${file}.png`;
          return (
            <section key={name} className="grid items-center gap-7 lg:grid-cols-2 lg:gap-16">
              <div className={index === 1 ? "lg:order-last" : ""}>
                <h3 className="text-2xl font-semibold tracking-tight text-balance sm:text-3xl">
                  {t(`bento.${name}.title`)}
                </h3>
                <p className="mt-4 max-w-xl text-lg leading-relaxed">{t(`bento.${name}.body`)}</p>
                {name === "hardware" && (
                  <>
                    <h3 className="mt-7 text-xl font-semibold">{t("bento.weigh.title")}</h3>
                    <p className="mt-3 text-base leading-relaxed">{t("bento.weigh.body")}</p>
                  </>
                )}
              </div>
              <a
                href={src}
                className="cursor-zoom-in"
                aria-label={t("hero.enlarge") + " — " + t(`bento.${name}.title`)}
              >
                <Image
                  src={src}
                  unoptimized
                  alt={t(`bento.${name}.title`)}
                  width={name === "keyboard" ? 920 : 1440}
                  height={name === "keyboard" ? 640 : 900}
                  className="h-auto w-full"
                />
              </a>
            </section>
          );
        })}
        <TaxCard />
        <nav aria-labelledby="shop-types" className="border-hairline border-t pt-8">
          <h2 id="shop-types" className="text-2xl leading-snug font-semibold">
            {t("hero.shopTypes")}
          </h2>
          <div className="mt-3 flex flex-wrap gap-x-7">
            {shopKeys.map((key) => (
              <Link
                className="text-azure-text py-3 underline underline-offset-4"
                key={key}
                href={`/features/${key}`}
              >
                {shops[key][language(locale)][0]}
              </Link>
            ))}
            <Link className="py-3 font-semibold hover:underline" href="/features">
              {t("hero.secondary")}
            </Link>
          </div>
        </nav>
      </div>
    </section>
  );
}
