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
  const [title, description] = shops[shop][language(locale)];
  return buildMetadata({ locale, path: "/features/" + shop, title: title + " | CB POS", description });
}
export default async function Shop({ params }: Props) {
  const { locale, shop } = await params;
  setRequestLocale(locale);
  const lang = language(locale),
    item = shops[shop];
  const [title, lead] = item[lang];
  return (
    <article className="mx-auto max-w-6xl px-5 py-16">
      <div className="grid gap-10 lg:grid-cols-[2fr_3fr] lg:items-center">
        <div>
          <h1 className="text-4xl font-semibold tracking-tight">{title}</h1>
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
        <Link className="block py-5 underline" href={"/blog/" + item.post}>
          {lang === "en"
            ? "Read the shop walkthrough"
            : lang === "si"
              ? "උදාහරණය බලන්න (English)"
              : "எடுத்துக்காட்டைப் படிக்கவும் (English)"}
        </Link>
      </nav>
    </article>
  );
}
