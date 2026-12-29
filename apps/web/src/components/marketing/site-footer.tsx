import { WHATSAPP_COMMUNITY_URL } from "@/components/brand/whatsapp";
import { useTranslations } from "next-intl";
import { Link } from "@/i18n/routing";
import { Logo } from "@/components/brand/logo";

export function SiteFooter() {
  const t = useTranslations("footer");
  const tn = useTranslations("nav");
  const fl = useTranslations("footer.links");
  const year = new Date().getFullYear();

  return (
    <footer className="bg-canvas px-5 py-12 sm:px-8 lg:px-12" aria-label="Site footer">
      <div className="mx-auto max-w-[1344px]">
        {/* Row 1: Brand & Mission | Essential Navigation Links */}
        <div className="flex flex-col items-center justify-between gap-6 md:flex-row">
          <div className="flex flex-col items-center gap-4 text-center sm:flex-row sm:text-left">
            <Link href="/" className="focus-visible:outline-azure w-fit rounded-[--radius-sm]">
              <Logo size="sm" showProductBadge={false} />
            </Link>
            <p className="text-muted max-w-md text-base leading-relaxed">{t("mission")}</p>
          </div>

          <nav
            aria-label="Footer navigation"
            className="text-muted flex flex-wrap items-center justify-center gap-x-6 gap-y-2 text-base font-medium"
          >
            <Link href="/features" className="hover:text-azure-text transition-colors duration-[--dur-hover]">
              {tn("features")}
            </Link>
            <Link href="/docs" className="hover:text-azure-text transition-colors duration-[--dur-hover]">
              {tn("docs")}
            </Link>
            <Link href="/releases" className="hover:text-azure-text transition-colors duration-[--dur-hover]">
              {tn("releases")}
            </Link>
            <a
              href={WHATSAPP_COMMUNITY_URL}
              target="_blank"
              rel="noopener noreferrer"
              className="hover:text-azure-text transition-colors duration-[--dur-hover]"
            >
              WhatsApp
            </a>
            <a
              href="https://facebook.com/CeylonByte"
              target="_blank"
              rel="noopener noreferrer"
              className="hover:text-azure-text transition-colors duration-[--dur-hover]"
            >
              Facebook
            </a>
            <Link
              href="/legal/terms"
              className="hover:text-azure-text transition-colors duration-[--dur-hover]"
            >
              {fl("terms")}
            </Link>
            <Link
              href="/legal/privacy"
              className="hover:text-azure-text transition-colors duration-[--dur-hover]"
            >
              {fl("privacy")}
            </Link>
          </nav>
        </div>

        {/* Row 2: Copyright | Engineered In Sri Lanka badge */}
        <div className="text-muted mt-8 flex flex-col items-center justify-between gap-3 pt-4 text-sm sm:flex-row">
          <div className="flex flex-wrap items-center gap-3">
            <span>{t("copyright", { year })}</span>
          </div>
          <div className="flex items-center gap-2">
            <span className="text-text-secondary">{t("engineeredInSL")}</span>
          </div>
        </div>
      </div>
    </footer>
  );
}
