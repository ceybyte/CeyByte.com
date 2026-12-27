import { useTranslations } from "next-intl";
import { Link } from "@/i18n/routing";
export function HowItWorksSection({ sizeMb }: { sizeMb: number }) {
  const t = useTranslations("home.how");
  return (
    <section
      id="how-it-works"
      className="mx-auto grid max-w-7xl gap-10 px-5 py-20 lg:grid-cols-2 lg:px-12 lg:py-28"
    >
      <div>
        <h2 className="max-w-md text-4xl font-bold tracking-tight text-balance">{t("title")}</h2>
        <Link
          className="text-azure-text mt-7 inline-block py-2 underline-offset-4 hover:underline"
          href="/docs/getting-started/install"
        >
          {t("cta")}
        </Link>
      </div>
      <ol className="space-y-8">
        {(["1", "2", "3"] as const).map((key) => (
          <li key={key}>
            <h3 className="text-xl font-semibold">{t(`${key}.title`)}</h3>
            <p className="mt-2 text-base leading-relaxed">{t(`${key}.body`, { sizeMb })}</p>
          </li>
        ))}
      </ol>
    </section>
  );
}
