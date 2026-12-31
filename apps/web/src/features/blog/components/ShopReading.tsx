import Link from "next/link";
import { getBlogPosts } from "../source";

export function ShopReading({ locale, slugs }: { locale: string; slugs: string[] }) {
  const posts = getBlogPosts(locale);
  const links = slugs.flatMap((key) =>
    posts.filter((post) => post.translationKey === key || post.slug === key),
  );
  if (!links.length) return null;
  return (
    <section className="border-hairline mt-8 border-t pt-6 print:hidden">
      <h2 className="text-xl font-semibold">
        {locale === "si"
          ? "කඩේදී මේක කරන හැටි"
          : locale === "ta"
            ? "கடையில் நடைமுறை உதாரணங்கள்"
            : "Examples from the shop floor"}
      </h2>
      <ul className="divide-hairline mt-3 divide-y">
        {links.map((post) => (
          <li key={post.id}>
            <Link
              prefetch={false}
              className="text-azure-text hover:text-foreground block py-3 leading-relaxed underline underline-offset-4"
              href={`/${locale}/blog/${post.slug}/`}
            >
              {post.title}
            </Link>
          </li>
        ))}
      </ul>
    </section>
  );
}
