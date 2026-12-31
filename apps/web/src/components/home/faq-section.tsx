import { Plus } from "lucide-react";
import { getTranslations } from "next-intl/server";
import { Link } from "@/i18n/routing";
import { JsonLd, faqSchema } from "@/lib/json-ld";

const topics = [
  ["1", "/demo/"],
  ["6", "/docs/products-inventory/stock-control/"],
  ["5", "/docs/hardware/receipt-printer/"],
  ["2", "/docs/backup-restore/backup-and-restore/"],
  ["7", "/docs/products-inventory/product-catalog/"],
  ["8", "/docs/multiple-tills/lan-sync-or-network-mode/"],
  ["9", "/docs/cashiering/checkout/"],
  ["10", "/docs/customers/credit-and-loyalty/"],
  ["3", "/legal/tax-disclaimer/"],
  ["4", "/releases/"],
] as const;

export async function FaqSection({ locale }: { locale: string }) {
  const t = await getTranslations({ locale, namespace: "home.faq" });
  const items = topics.map(([id, href]) => ({
    id,
    href,
    q: t(`${id}.q`),
    a: t(`${id}.a`),
    link: t(`${id}.link`),
  }));
  return (
    <section id="faq" aria-labelledby="faq-heading" className="bg-surface scroll-mt-24 py-16 sm:py-24">
      <JsonLd schema={faqSchema(items)} />
      <div className="container mx-auto max-w-4xl px-4 sm:px-6 lg:px-8">
        <h2
          id="faq-heading"
          className="text-display text-text mb-8 text-3xl leading-snug font-bold sm:text-4xl"
        >
          {t("title")}
        </h2>
        <div className="divide-hairline border-hairline divide-y border-y">
          {items.map(({ id, href, q, a, link }) => (
            <details name="shop-questions" key={id} className="group">
              <summary className="text-text hover:text-azure-text flex cursor-pointer list-none items-start justify-between gap-4 py-5 pr-2 text-base leading-relaxed font-semibold sm:text-lg [&::-webkit-details-marker]:hidden">
                {q}
                <Plus
                  className="text-muted mt-1 size-5 shrink-0 group-open:rotate-45 motion-safe:transition-transform"
                  aria-hidden
                />
              </summary>
              <p className="text-muted max-w-prose text-base leading-8">{a}</p>
              <Link
                href={href}
                className="text-azure-text mb-3 inline-flex min-h-11 items-center py-2 font-medium underline underline-offset-4"
              >
                {link}
              </Link>
            </details>
          ))}
        </div>
      </div>
    </section>
  );
}
