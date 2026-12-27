"use client";

import { useState } from "react";
import Link from "next/link";
import { MapPin, Store, Award, Loader2, AlertTriangle } from "lucide-react";
import type { LatestRelease, MerchantListing } from "../types";
import { updateListing } from "../api";
import { toast } from "sonner";

interface OverviewTabProps {
  locale: string;
  listing: MerchantListing;
  latestRelease: LatestRelease | null;
  onListingUpdated: (updated: MerchantListing) => void;
  copy: {
    overviewTitle: string;
    statusListed: string;
    statusPrivate: string;
    statusHidden: string;
    statusHiddenBody: string;
    supporter: string;
    updateAvailable: string;
    updateCta: string;
  };
}

export function OverviewTab({ locale, listing, latestRelease, onListingUpdated, copy }: OverviewTabProps) {
  const labels =
    locale === "si"
      ? [
          "සිතියමෙන් සඟවන්න",
          "සිතියමේ පෙන්වන්න",
          "සම්බන්ධතා",
          "පිහිටීම",
          "සිතියමේ බලන්න",
          "විස්තර සංස්කරණය කරන්න",
        ]
      : locale === "ta"
        ? [
            "வரைபடத்தில் மறை",
            "வரைபடத்தில் காட்டு",
            "தொடர்பு",
            "இடம்",
            "வரைபடத்தில் காண்க",
            "விவரங்களைத் திருத்து",
          ]
        : [
            "Hide from map",
            "Show on map",
            "Contact",
            "Location pin",
            "View pin on live map",
            "Edit listing details",
          ];
  const [togglingVisibility, setTogglingVisibility] = useState(false);

  const handleToggleVisibility = async () => {
    setTogglingVisibility(true);
    const nextVal = !listing.isPublicOnMap;
    try {
      const updated = await updateListing({ isPublicOnMap: nextVal });
      onListingUpdated(updated);
      toast.success(nextVal ? copy.statusListed : copy.statusPrivate);
    } catch (err: unknown) {
      toast.error(err instanceof Error ? err.message : "Failed to update visibility");
    } finally {
      setTogglingVisibility(false);
    }
  };

  const formattedSupporterDate = listing.supporterSince
    ? new Date(listing.supporterSince).toLocaleDateString(locale === "en" ? "en-US" : locale, {
        month: "short",
        year: "numeric",
      })
    : "";

  return (
    <div className="max-w-4xl space-y-8 break-words">
      {/* Hidden Status Warning Banner */}
      {listing.status === "hidden" && (
        <div className="flex items-start gap-3 rounded-lg border border-amber-800/60 bg-amber-950/40 p-4">
          <AlertTriangle className="mt-0.5 h-5 w-5 shrink-0 text-amber-400" />
          <div>
            <h4 className="text-sm font-semibold text-amber-200">{copy.statusHidden}</h4>
            <p className="mt-0.5 text-sm leading-relaxed text-amber-300/80">{copy.statusHiddenBody}</p>
          </div>
        </div>
      )}

      <h1 className="text-3xl font-semibold tracking-tight">{copy.overviewTitle}</h1>
      <div className="py-2">
        <div className="border-border flex flex-col justify-between gap-4 border-b pb-5 lg:flex-row lg:items-center">
          <div>
            <div className="mb-1.5 flex flex-wrap items-center gap-2.5">
              <h2 className="text-foreground text-2xl font-bold tracking-tight">{listing.shopName}</h2>
              {listing.isSupporter && (
                <span className="inline-flex min-h-11 items-center gap-1.5 rounded border border-amber-500/30 bg-amber-500/10 px-2 py-0.5 text-[11px] font-semibold text-amber-400">
                  <Award className="h-3 w-3 text-amber-400" />
                  <span>{copy.supporter.replace("{monthYear}", formattedSupporterDate)}</span>
                </span>
              )}
            </div>

            <p className="text-muted-foreground flex items-center gap-2 text-sm capitalize">
              <span>{listing.category}</span>
              <span>/</span>
              <span>
                {listing.city}, {listing.district}
              </span>
            </p>
          </div>

          {/* Live Status Pill & Map Visibility Toggle */}
          <div className="flex flex-wrap items-center gap-3">
            <span className="font-medium" aria-live="polite">
              {listing.status === "hidden"
                ? copy.statusHidden
                : listing.isPublicOnMap
                  ? copy.statusListed
                  : copy.statusPrivate}
            </span>
            {listing.status !== "hidden" && (
              <button
                type="button"
                onClick={handleToggleVisibility}
                disabled={togglingVisibility}
                className="bg-secondary text-secondary-foreground hover:bg-secondary/80 border-border flex min-h-11 cursor-pointer items-center gap-1.5 rounded border px-3 text-sm font-medium transition disabled:opacity-50"
              >
                {togglingVisibility && <Loader2 className="h-3 w-3 animate-spin" />}
                <span>{listing.isPublicOnMap ? labels[0] : labels[1]}</span>
              </button>
            )}
          </div>
        </div>

        {/* Details & Quick Links */}
        <div className="grid grid-cols-1 gap-4 pt-5 text-sm sm:grid-cols-3">
          <div>
            <span className="text-muted-foreground mb-0.5 block">{labels[2]}</span>
            <span className="text-foreground tabular-nums">{listing.phone}</span>
            {listing.whatsapp && (
              <span className="text-muted-foreground block tabular-nums">WA: {listing.whatsapp}</span>
            )}
            {listing.telegram && (
              <span className="text-muted-foreground block tabular-nums">TG: {listing.telegram}</span>
            )}
          </div>

          <div>
            <span className="text-muted-foreground mb-0.5 block">{labels[3]}</span>
            <span className="text-foreground tabular-nums">
              {listing.lat.toFixed(4)}, {listing.lng.toFixed(4)}
            </span>
            <span className="text-muted-foreground block capitalize">Source: {listing.locationSource}</span>
          </div>

          <div className="flex flex-col justify-center gap-2 sm:items-end">
            {listing.status !== "hidden" && listing.isPublicOnMap && (
              <Link
                href={`/${locale}/map?q=${encodeURIComponent(listing.shopName)}`}
                className="text-azure-text inline-flex min-h-11 items-center gap-1.5 hover:underline"
              >
                <MapPin className="h-3.5 w-3.5" />
                <span>{labels[4]}</span>
              </Link>
            )}
            <Link
              href={`/${locale}/dashboard/listing`}
              className="text-muted-foreground hover:text-foreground inline-flex min-h-11 items-center gap-1.5"
            >
              <Store className="h-3.5 w-3.5" />
              <span>{labels[5]}</span>
            </Link>
          </div>
        </div>
      </div>

      {/* Release Notice Strip */}
      {latestRelease && (
        <div className="bg-surface flex flex-wrap items-center justify-between gap-4 p-5">
          <div className="flex items-center gap-3">
            <div>
              <p className="text-foreground text-sm font-medium">
                {copy.updateAvailable.replace("{version}", latestRelease.version)}
              </p>
            </div>
          </div>

          <Link
            href={`/${locale}/releases`}
            className="bg-secondary text-secondary-foreground hover:bg-secondary/80 border-border rounded border px-3 py-1.5 text-sm font-medium whitespace-nowrap transition"
          >
            {copy.updateCta}
          </Link>
        </div>
      )}
    </div>
  );
}
