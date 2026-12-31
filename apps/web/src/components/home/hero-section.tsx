"use client";

import { TelemetryStrip } from "./telemetry-strip";
import Image from "next/image";
import { useRef, useState, type MouseEvent } from "react";
import { useLocale, useTranslations } from "next-intl";
import { Button } from "@/components/ui/button";
import { useGate } from "@/components/gate/gate-context";
import { Link } from "@/i18n/routing";
import { release } from "@/lib/constants";

const screens = [
  ["04_pos_checkout", "checkout", "assurance.3"],
  ["28_price_board", "prices", "priceBody"],
  ["20_expiring_batches", "expiry", "expiryBody"],
  ["32_warranty_claims", "claims", "claimBody"],
] as const;

export function HeroSection() {
  const t = useTranslations("home.hero");
  const locale = useLocale();
  const { openGate } = useGate();
  const [selected, select] = useState(0);
  const [file, label, description] = screens[selected] ?? screens[0];
  const [tour, back, next, restart] =
    locale === "si"
      ? ["CB POS හඳුනාගනිමු", "පෙර", "ඊළඟ", "නැවත බලන්න"]
      : locale === "ta"
        ? ["CB POS அறிமுகம்", "முந்தையது", "அடுத்து", "மீண்டும் பார்க்க"]
        : ["Explore CB POS", "Previous", "Next", "Start again"];
  const start = useRef<number | null>(null);
  const swiped = useRef(false);
  const preview = useRef<HTMLDialogElement>(null);
  const close = locale === "si" ? "වසන්න" : locale === "ta" ? "மூடு" : "Close";
  function enlarge(event: MouseEvent<HTMLAnchorElement>) {
    if (swiped.current && event.detail) {
      event.preventDefault();
      swiped.current = false;
      return;
    }
    const dialog = preview.current;
    if (!dialog?.showModal || event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
    event.preventDefault();
    const from = event.currentTarget.getBoundingClientRect();
    dialog.showModal();
    if (matchMedia("(prefers-reduced-motion: reduce)").matches) return;
    const to = dialog.getBoundingClientRect();
    dialog.animate(
      [
        {
          transformOrigin: "top left",
          transform: `translate(${from.x - to.x}px,${from.y - to.y}px) scale(${from.width / to.width})`,
        },
        { transformOrigin: "top left", transform: "none" },
      ],
      { duration: 240, easing: "cubic-bezier(.2,.8,.2,1)" },
    );
  }
  const src = `/pos/${locale}-${file}.png`;
  return (
    <section className="text-text mx-auto max-w-[1440px] px-5 py-12 sm:px-8 lg:px-12 lg:py-16">
      <div className="grid items-center gap-9 lg:grid-cols-[2fr_3fr] lg:gap-14">
        <div>
          <h1 className="text-[clamp(2.5rem,5vw,4.6rem)] leading-[1.08] font-bold tracking-tight text-balance [html:not([lang=en])_&]:leading-[1.35]">
            {t("title")}
          </h1>
          <p className="mt-8 max-w-lg text-lg leading-relaxed">{t("lead")}</p>
          <div className="mt-8 flex flex-wrap items-center gap-x-3">
            <Button
              asChild
              size="xl"
              variant="primary"
              id="hero-cta"
              className="max-w-full px-5 text-center whitespace-normal"
            >
              <a
                href={`/${locale}/download`}
                onClick={(event) => {
                  event.preventDefault();
                  openGate();
                }}
              >
                {t("cta")}
              </a>
            </Button>
            <Link
              href="/demo"
              className="text-azure-text inline-block py-3 underline underline-offset-4 sm:ml-4"
            >
              {t("trySale")}
            </Link>
          </div>
          <Link href="/releases" className="text-muted mt-4 block text-sm hover:underline">
            Windows 10+ / CB POS v{release.version}
            {release.exe_size ? ` / ${Math.round(release.exe_size / 1048576)} MB` : ""}
          </Link>
        </div>
        <figure className="min-w-0">
          <div className="mb-3 flex flex-wrap items-center justify-between gap-x-3">
            <strong>
              {tour} ({selected + 1}/{screens.length})
            </strong>
            <div className="flex gap-5">
              <button
                className="min-h-11 cursor-pointer disabled:opacity-40"
                disabled={!selected}
                onClick={() => select(selected - 1)}
              >
                {back}
              </button>
              <button
                className="text-azure-text min-h-11 cursor-pointer font-medium"
                onClick={() => select((selected + 1) % screens.length)}
              >
                {selected === screens.length - 1 ? restart : next}
              </button>
            </div>
          </div>
          <a
            href={src}
            onPointerDown={(e) => {
              swiped.current = false;
              if (e.pointerType !== "touch" || !e.isPrimary) return;
              start.current = e.clientX;
              e.currentTarget.setPointerCapture(e.pointerId);
            }}
            onPointerCancel={() => {
              start.current = null;
            }}
            onPointerUp={(e) => {
              if (start.current === null || !e.isPrimary) return;
              const dx = e.clientX - start.current;
              start.current = null;
              if (Math.abs(dx) < 44) return;
              swiped.current = true;
              const target = selected - Math.sign(dx);
              if (screens[target]) select(target);
              else if (!matchMedia("(prefers-reduced-motion: reduce)").matches) {
                e.currentTarget.animate(
                  [{ translate: "0" }, { translate: Math.sign(dx) * 10 + "px" }, { translate: "0" }],
                  { duration: 200, easing: "ease-out" },
                );
              }
            }}
            onClick={enlarge}
            aria-haspopup="dialog"
            aria-label={t("enlarge") + " — " + t(label)}
            className="bg-surface-elevated relative block aspect-[8/5] cursor-zoom-in touch-pan-y touch-pinch-zoom"
          >
            <Image
              key={src}
              src={src}
              unoptimized
              fill
              priority={selected === 0}
              alt={`CB POS — ${t(label)}`}
              className="tour-screen object-contain"
            />
          </a>
          <div role="group" aria-label="CB POS" className="mt-5 grid grid-cols-2 gap-4 sm:grid-cols-4">
            {screens.map(([image, key], index) => (
              <button
                key={key}
                type="button"
                aria-pressed={selected === index}
                onClick={() => select(index)}
                className="text-muted aria-pressed:text-text hover:text-text group min-h-11 cursor-pointer text-left text-base font-medium underline-offset-8 aria-pressed:underline"
              >
                <Image
                  src={`/pos/${locale}-${image}.png`}
                  alt=""
                  width={164}
                  height={102}
                  unoptimized
                  className="mb-3 hidden aspect-[8/5] w-full object-contain opacity-70 group-aria-pressed:opacity-100 motion-safe:transition-transform motion-safe:group-hover:-translate-y-1 sm:block"
                />
                {t(key)}
              </button>
            ))}
          </div>
          <figcaption aria-live="polite" className="mt-4 min-h-14 text-base">
            {t(description)}
          </figcaption>
          <dialog
            ref={preview}
            aria-label={t(label)}
            className="m-auto w-[96vw] max-w-[150vh] overflow-auto rounded-lg bg-black backdrop:bg-black/80"
            onClick={(e) => {
              if (e.target === e.currentTarget) preview.current?.close();
            }}
          >
            <button
              className="absolute top-2 right-2 z-10 grid size-11 place-items-center rounded-full bg-black/80 text-2xl text-white"
              aria-label={close}
              onClick={() => preview.current?.close()}
            >
              ×
            </button>
            <Image unoptimized src={src} width={1440} height={900} className="h-auto w-full" alt={t(label)} />
          </dialog>
        </figure>
      </div>
      <TelemetryStrip />
      <section className="mt-20 grid items-center gap-10 lg:mt-32 lg:grid-cols-2">
        <div className="lg:order-last">
          <h2 className="max-w-xl text-3xl font-semibold tracking-tight text-balance sm:text-4xl">
            {t("recovery")}
          </h2>
          <p className="mt-5 max-w-lg text-lg leading-relaxed">{t("recoveryBody")}</p>
        </div>
        <a
          href={`/pos/${locale}-recovery.png`}
          className="block cursor-zoom-in justify-self-center"
          aria-label={t("enlarge") + " — " + t("recovery")}
        >
          <Image
            width={480}
            height={260}
            unoptimized
            src={`/pos/${locale}-recovery.png`}
            alt={t("recovery")}
            className="h-auto max-w-full"
          />
        </a>
      </section>
    </section>
  );
}
