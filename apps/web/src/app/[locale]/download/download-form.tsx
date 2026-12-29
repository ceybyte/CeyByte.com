"use client";

import React, { useState } from "react";
import { useTranslations } from "next-intl";
import { WhatNextView } from "@/components/gate/what-next-view";
import type { GateDownloadResult } from "@/components/gate/gate-context";
import { TurnstileWidget } from "@/components/gate/turnstile-widget";
import { Download } from "lucide-react";
import { BUSINESS_CATEGORIES, DISTRICTS, type District } from "@cbpos/shared/enums";
import { DISTRICT_CENTROIDS } from "@/components/gate/mini-map";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";

interface DownloadFormProps {
  locale: string;
  create?: boolean;
}

export function DownloadForm({ locale, create = false }: DownloadFormProps) {
  const t = useTranslations("gate");
  const [personal, setPersonal] = useState(false);
  const [marketingConsent, setMarketing] = useState(false);
  const tCat = useTranslations("categories");
  const tDist = useTranslations("districts");

  const [selectedDistrict, setSelectedDistrict] = useState<District | "">("");
  const [phone, setPhone] = useState("");
  const [whatsapp, setWhatsapp] = useState("");
  const [sameAsPhone, setSameAsPhone] = useState(false);

  const [token, setToken] = useState("");
  const centroid = (selectedDistrict ? DISTRICT_CENTROIDS[selectedDistrict] : null) ?? {
    lat: 6.9271,
    lng: 79.8612,
  };

  const [pending, submit] = useState(false);
  const [result, finish] = useState<GateDownloadResult | null>(null);
  const [error, showError] = useState("");
  const [attempt, retry] = useState(0);
  async function send(event: React.FormEvent<HTMLFormElement>) {
    if (create) return;
    event.preventDefault();
    const form = event.currentTarget;
    if (pending) return;
    submit(true);
    showError("");
    try {
      const body = new FormData(form);
      if (!personal && sameAsPhone) body.set("whatsapp", phone);
      const response = await fetch("/api/downloads", {
        method: "POST",
        headers: { accept: "application/json" },
        body,
      });
      if (response.status === 401) {
        location.reload();
        return;
      }
      const json = await response.json();
      if (!response.ok || !json.ok) {
        const fields = json.error?.fields ?? {};
        const field = form.elements.namedItem(Object.keys(fields)[0] ?? "");
        if (field instanceof HTMLElement) {
          field.focus();
          field.setAttribute("aria-invalid", "true");
        }
        showError(
          fields.phone || fields.whatsapp
            ? tErrors("INVALID_PHONE")
            : response.status === 422
              ? t("fields")
              : t("retry"),
        );
        return;
      }
      finish(json.data);
      window.scrollTo(0, 0);
      const link = document.createElement("a");
      link.href = json.data.downloadUrl;
      link.download = "";
      document.body.appendChild(link);
      link.click();
      link.remove();
    } catch {
      showError(t("retry"));
    } finally {
      submit(false);
      setToken("");
      retry((n) => n + 1);
    }
  }
  const tErrors = useTranslations("errors");
  if (result) return <WhatNextView data={result} />;
  return (
    <form
      onSubmit={send}
      onInput={(e) => (e.target as HTMLElement).removeAttribute("aria-invalid")}
      action="/api/downloads"
      method="POST"
      className="mx-auto max-w-xl space-y-6 sm:px-6"
    >
      {create && <input type="hidden" name="createListing" value="true" />}
      {/* Hidden Fields for No-JS Processing */}
      <input type="hidden" name="preferredLocale" value={locale} />
      <input type="hidden" name="termsVersion" value="2026-10-01" />
      <input type="hidden" name="locationSource" value="city_centroid" />
      <input type="hidden" name="lat" value={centroid.lat} />
      <input type="hidden" name="lng" value={centroid.lng} />
      <input type="hidden" name="turnstileToken" value={token} />

      <div>
        <h1 className="text-display text-text mt-1 text-2xl font-bold sm:text-3xl">
          {create ? t("addShop") : personal ? t("personalTitle") : t("s1.title")}
        </h1>
        <p className="text-text-muted mt-2 text-sm leading-relaxed">
          {personal ? t("personalLead") : t("s1.lead")}
        </p>
      </div>

      <div className="space-y-4">
        {!create && (
          <label className="flex min-h-11 items-center gap-3 text-sm">
            <input
              type="checkbox"
              className="size-5 shrink-0"
              name="personal"
              value="true"
              checked={personal}
              onChange={(e) => {
                setPersonal(e.target.checked);
                setSelectedDistrict("");
              }}
            />
            {t("personal")}
          </label>
        )}
        {/* Full Name */}
        <div className="space-y-1.5">
          <Label htmlFor="nojs-fullName" className="text-xs font-medium">
            {t("fullName.label")}
          </Label>
          <Input
            id="nojs-fullName"
            autoComplete="name"
            name="fullName"
            required
            data-ph-no-capture="true"
            placeholder="Kasun Perera"
          />
        </div>

        {!personal && (
          <>
            {/* Shop Name */}
            <div className="space-y-1.5">
              <Label htmlFor="nojs-shopName" className="text-xs font-medium">
                {t("shopName.label")}
              </Label>
              <Input id="nojs-shopName" name="shopName" required placeholder={t("shopName.placeholder")} />
            </div>

            {/* Category */}
            <div className="space-y-1.5">
              <Label htmlFor="nojs-category" className="text-xs font-medium">
                {t("category.label")}
              </Label>
              <select
                id="nojs-category"
                name="category"
                required
                defaultValue="grocery"
                className="border-hairline bg-surface-elevated text-text focus-visible:outline-text h-10 w-full rounded-md border px-3 text-sm"
              >
                {BUSINESS_CATEGORIES.map((cat) => (
                  <option key={cat} value={cat}>
                    {tCat(cat)}
                  </option>
                ))}
              </select>
            </div>
          </>
        )}
        {/* Phone Number */}
        <div className="space-y-1.5">
          <Label htmlFor="nojs-phone" className="text-xs font-medium">
            {t("phone.label")}
          </Label>
          <div className="relative flex rounded-md">
            <span className="border-hairline bg-surface-elevated text-text-muted inline-flex items-center rounded-l-md border border-r-0 px-3 font-mono text-xs select-none">
              +94
            </span>
            <Input
              id="nojs-phone"
              autoComplete="tel"
              name="phone"
              type="tel"
              required
              data-ph-no-capture="true"
              value={phone}
              onChange={(e) => {
                setPhone(e.target.value);
                if (sameAsPhone) setWhatsapp(e.target.value);
              }}
              placeholder="77 123 4567"
              className="rounded-l-none"
            />
          </div>
          <p className="text-text-muted text-[11px]">{t("phone.help")}</p>
        </div>

        {!personal && (
          <>
            {/* WhatsApp Number */}
            <div className="space-y-1.5">
              <div className="flex items-center justify-between">
                <Label htmlFor="nojs-whatsapp" className="text-xs font-medium">
                  {t("whatsapp.label")}
                </Label>
                <label className="text-text-muted hover:text-text flex cursor-pointer items-center gap-1.5 text-xs">
                  <input
                    type="checkbox"
                    checked={sameAsPhone}
                    onChange={(e) => {
                      setSameAsPhone(e.target.checked);
                      if (e.target.checked) setWhatsapp(phone);
                    }}
                    className="accent-primary size-3.5 rounded"
                  />
                  <span>{t("whatsapp.same")}</span>
                </label>
              </div>
              <div className="relative flex rounded-md">
                <span className="border-hairline bg-surface-elevated text-text-muted inline-flex items-center rounded-l-md border border-r-0 px-3 font-mono text-xs select-none">
                  +94
                </span>
                <Input
                  id="nojs-whatsapp"
                  name="whatsapp"
                  type="tel"
                  data-ph-no-capture="true"
                  value={sameAsPhone ? phone : whatsapp}
                  onChange={(e) => setWhatsapp(e.target.value)}
                  placeholder="77 123 4567"
                  disabled={sameAsPhone}
                  className="rounded-l-none"
                />
              </div>
            </div>
          </>
        )}
        <div className="border-hairline-grid border-t pt-4">
          <h2 className="text-display text-text text-lg font-bold sm:text-xl">
            {personal ? t("region") : t("s2.title")}
          </h2>
        </div>

        {/* District & City */}
        <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
          <div className="space-y-1.5">
            <Label htmlFor="nojs-district" className="text-xs font-medium">
              {t("district.label")}
            </Label>
            <select
              id="nojs-district"
              name="district"
              required
              value={selectedDistrict}
              onChange={(e) => setSelectedDistrict(e.target.value as District)}
              className="border-hairline bg-surface-elevated text-text focus-visible:outline-text h-10 w-full rounded-md border px-3 text-sm"
            >
              <option value="" disabled>
                {t("district.label")}
              </option>
              {DISTRICTS.map((d) => (
                <option key={d} value={d}>
                  {tDist(d)}
                </option>
              ))}
            </select>
          </div>

          <div className="space-y-1.5">
            <Label htmlFor="nojs-city" className="text-xs font-medium">
              {t("city.label")} {personal && "(" + t("optionalTown") + ")"}
            </Label>
            <Input id="nojs-city" name="city" required={!personal} placeholder="e.g. Pettah" />
          </div>
        </div>

        {!personal && (
          <>
            {/* Public Map Opt-in */}
            <div className="border-hairline bg-surface-elevated rounded-md border p-3.5">
              <label className="flex cursor-pointer items-start gap-2.5">
                <input
                  type="checkbox"
                  name="isPublicOnMap"
                  value="true"
                  className="accent-primary mt-0.5 size-4 rounded"
                />
                <div className="text-xs">
                  <span className="text-text block font-semibold">{t("public.label")}</span>
                  <span className="text-text-muted mt-1 block leading-relaxed">{t("public.help")}</span>
                </div>
              </label>
            </div>
          </>
        )}
        {!create && (
          <label className="flex min-h-11 items-center gap-3 text-sm">
            <input
              type="checkbox"
              className="size-5 shrink-0"
              name="marketingConsent"
              value="true"
              checked={marketingConsent}
              onChange={(e) => {
                setMarketing(e.target.checked);
              }}
            />
            {t("marketing")}
          </label>
        )}
        {/* Terms Acceptance */}
        <div className="border-hairline bg-surface-elevated rounded-md border p-3.5">
          <label className="flex cursor-pointer items-start gap-2.5">
            <input
              type="checkbox"
              name="termsAccepted"
              value="true"
              required
              className="accent-primary mt-0.5 size-4 rounded"
            />
            <div className="text-xs">
              <span className="text-text block leading-relaxed">{t("terms.label")}</span>
            </div>
          </label>
        </div>
      </div>

      {error && (
        <p role="alert" className="text-error">
          {error}
        </p>
      )}
      <TurnstileWidget key={attempt} onToken={setToken} />
      <div className="pt-2">
        <Button
          type="submit"
          loading={pending}
          disabled={!token || pending}
          variant="primary"
          size="xl"
          className="w-full whitespace-normal"
        >
          <Download className="mr-1.5 size-5" />
          <span>
            {pending ? t("s2.submitting") : !token ? t("verifying") : create ? t("addShop") : t("s2.cta")}
          </span>
        </Button>
      </div>
    </form>
  );
}
