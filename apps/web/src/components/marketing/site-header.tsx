"use client";

// SiteHeader — sticky 64px bar per 03-DESIGN §8.11 and 06 §3.1.
// Desktop: Logo | nav links | LanguageSwitcher · ThemeToggle · Download CTA.
// Mobile: Logo | language switcher | hamburger → Drawer nav.
// The Download CTA hides while the hero CTA is in view (IntersectionObserver on #hero-cta, Phase 5).
import { useLocale, useTranslations } from "next-intl";
import { Download, LayoutDashboard } from "lucide-react";
import { Logo } from "@/components/brand/logo";
import { ThemeToggle } from "@/components/brand/theme-toggle";
import { Button } from "@/components/ui/button";
import { Link, usePathname } from "@/i18n/routing";
import { useGate } from "@/components/gate/gate-context";
import { authClient } from "@/lib/auth-client";
import { LanguageSwitcher } from "./language-switcher";
import { MobileNav } from "./mobile-nav";

export function SiteHeader() {
  const t = useTranslations("nav");
  const locale = useLocale();
  const { openGate } = useGate();
  const pathname = usePathname();
  const { data: session, isPending: sessionPending } = authClient.useSession();

  const navLinks = [
    { href: "/" as const, label: t("product") },
    { href: "/features" as const, label: t("features") },
    { href: "/map" as const, label: t("map") },
    { href: "/docs" as const, label: t("docs") },
    { href: "/blog" as const, label: t("blog") },
    { href: "/feedback" as const, label: t("feedback") },
    { href: "/releases" as const, label: t("releases") },
    { href: "/donate" as const, label: t("donate") },
  ] as const;

  return (
    <header
      className="border-hairline-grid bg-surface sticky top-0 z-40 min-h-16 w-full"
      aria-label="Site header"
    >
      <div className="mx-auto flex min-h-16 max-w-[1440px] items-center gap-3 px-5 sm:px-8 lg:px-12">
        {/* Logo */}
        <Link
          href="/"
          className="focus-visible:ring-azure shrink-0 rounded-[--radius-sm] focus-visible:ring-2 focus-visible:outline-none"
        >
          <Logo size="md" showProductBadge={false} />
        </Link>

        {/* Desktop nav */}
        <nav
          aria-label={t("ariaLabel")}
          className="hidden flex-1 items-center gap-1 xl:flex [html:not([lang=en])_&]:max-2xl:hidden"
        >
          {navLinks.map(({ href, label }) => {
            const isActive = href === "/" ? pathname === "/" : pathname.startsWith(href);
            return (
              <Link
                key={href}
                href={href}
                className={`relative px-2 py-2 text-sm transition-all duration-[--dur-hover] ${
                  isActive
                    ? "text-text font-semibold"
                    : "text-muted hover:text-text hover:bg-surface-elevated/40"
                }`}
              >
                {label}
                {isActive && (
                  <span className="bg-azure absolute right-3 bottom-0 left-3 h-0.5 rounded-full" />
                )}
              </Link>
            );
          })}
        </nav>

        {/* Right cluster */}
        <div className="ml-auto flex items-center gap-2">
          <LanguageSwitcher className="hidden sm:flex" />

          <ThemeToggle toLight="Switch to light theme" toDark="Switch to dark theme" />

          {/* Merchant Auth / Dashboard CTA */}
          {!sessionPending &&
            (session ? (
              <Button
                variant="secondary"
                size="sm"
                asChild
                className="hidden items-center gap-1.5 xl:inline-flex [html:not([lang=en])_&]:max-2xl:hidden"
              >
                <Link href="/dashboard">
                  <LayoutDashboard className="size-3.5" />
                  <span>{t("dashboard")}</span>
                </Link>
              </Button>
            ) : (
              <Button
                variant="ghost"
                size="sm"
                asChild
                className="hidden xl:inline-flex [html:not([lang=en])_&]:max-2xl:hidden"
              >
                <Link href="/login">
                  <span>{t("signIn")}</span>
                </Link>
              </Button>
            ))}

          {/* Download CTA — hidden on mobile (nav drawer has it), hidden when hero CTA visible (Phase 5 IntersectionObserver) */}
          <Button
            variant="primary"
            size="sm"
            id="header-download-cta"
            className="hidden xl:inline-flex [html:not([lang=en])_&]:max-2xl:hidden"
            asChild
          >
            <a
              href={`/${locale}/download`}
              onClick={(e) => {
                e.preventDefault();
                openGate();
              }}
            >
              <Download strokeWidth={1.5} className="size-4" />
              {t("download")}
            </a>
          </Button>

          {/* Mobile hamburger */}
          <MobileNav navLinks={navLinks} />
        </div>
      </div>
    </header>
  );
}
