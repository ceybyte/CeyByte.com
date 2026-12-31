import { ShopReading } from "@/features/blog/components/ShopReading";
import { examples } from "@/components/features/shop-examples";
import Image from "next/image";
import { setRequestLocale } from "next-intl/server";
import { Link } from "@/i18n/routing";
import { getArticle } from "@/features/docs/source";
import { shops, shopKeys, language, demoTitle } from "@/components/features/shops";
import { buildMetadata } from "@/lib/metadata";
type Props = { params: Promise<{ locale: string; shop: keyof typeof shops }> };
export function generateStaticParams() {
  return shopKeys.map((shop) => ({ shop }));
}
export async function generateMetadata({ params }: Props) {
  const { locale, shop } = await params;
  const [, description] = shops[shop][language(locale)];
  return buildMetadata({
    locale,
    path: "/features/" + shop,
    title: examples[shop][language(locale)][0] + " | CB POS",
    description,
  });
}
export default async function Shop({ params }: Props) {
  const { locale, shop } = await params;
  setRequestLocale(locale);
  const lang = language(locale),
    item = shops[shop];
  const [, lead] = item[lang];
  const [title, question, ...steps] = examples[shop][lang];
  return (
    <article className="mx-auto max-w-6xl px-5 py-16">
      <div className="grid gap-10 lg:grid-cols-[2fr_3fr] lg:items-center">
        <div>
          <h1 className="text-3xl leading-snug font-semibold tracking-tight sm:text-4xl">{title}</h1>
          <p className="my-6 text-lg leading-relaxed">{lead}</p>
          <Link href="/demo" className="text-azure-text py-3 underline">
            {demoTitle[lang]}
          </Link>
        </div>
        <a href={`/pos/${locale}-${item.image}.png`}>
          <Image
            unoptimized
            width={1280}
            height={800}
            alt={"CB POS — " + title}
            src={`/pos/${locale}-${item.image}.png`}
            className="h-auto w-full"
          />
        </a>
      </div>
      <section className="border-hairline mt-14 border-y py-10">
        <h2 className="text-2xl leading-snug font-semibold">{question}</h2>
        <ol className="marker:text-azure-text mt-6 grid list-decimal gap-6 pl-6 leading-8 marker:font-semibold md:grid-cols-3 md:gap-12">
          {steps.map((step) => (
            <li className="pl-1" key={step}>
              {step}
            </li>
          ))}
        </ol>
      </section>
      <nav className="divide-hairline mt-12 divide-y text-lg">
        {item.guides.map((path) => {
          const [category, slug] = path.split("/");
          const guide = getArticle(category!, slug!, locale);
          return guide ? (
            <Link className="block py-5 hover:underline" key={path} href={"/docs/" + path}>
              {guide.title}
            </Link>
          ) : null;
        })}
      </nav>
      <ShopReading
        locale={locale}
        slugs={[
          item.post,
          {
            grocery: "grocery-existing-pc",
            pharmacy: "expiry-order-at-checkout",
            hardware: "two-price-lists",
            electronics: "find-old-receipt",
          }[shop],
        ]}
      />
    </article>
  );
}
