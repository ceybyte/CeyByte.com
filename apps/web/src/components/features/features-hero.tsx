import { useTranslations } from "next-intl";

import { Reveal } from "@/components/motion/reveal";

export function FeaturesHero() {
  const t = useTranslations("featuresPage");

  return (
    <section className="border-hairline bg-surface/30 relative overflow-hidden border-b py-14 sm:py-20">
      {/* Background decoration figure */}
      <div className="container mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
        <Reveal>
          <div className="max-w-3xl">
            <h1 className="text-display text-text mt-3 text-3xl font-extrabold tracking-tight sm:text-4xl lg:text-5xl">
              {t("hero.title")}
            </h1>
            <p className="text-muted mt-4 text-base leading-relaxed sm:text-lg">{t("hero.lead")}</p>
          </div>
        </Reveal>
      </div>
    </section>
  );
}
