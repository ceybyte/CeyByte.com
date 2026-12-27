"use client";

import { useId, useState } from "react";
import { useTranslations } from "next-intl";

import { taxFromMrp } from "@cbpos/shared/tax";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { cn } from "@/lib/utils";

function formatRupees(cents: number): string {
  const rs = (cents / 100).toFixed(2);
  const [whole, frac] = rs.split(".");
  const formattedWhole = (whole ?? "0").replace(/\B(?=(\d{3})+(?!\d))/g, ",");
  return `Rs. ${formattedWhole}.${frac}`;
}

export function TaxCard({ className }: { className?: string }) {
  const t = useTranslations("home.bento.tax");
  const inputId = useId();

  // Default MRP 1,180.00 per PRD [C1] [C2]
  const [mrpInput, setMrpInput] = useState<string>("1180.00");

  const parseMrpCents = (val: string): number => {
    const clean = val.replace(/[^0-9.]/g, "");
    const num = parseFloat(clean);
    if (isNaN(num) || num < 0) return 0;
    return Math.round(num * 100);
  };

  const mrpCents = parseMrpCents(mrpInput);
  const breakdown = taxFromMrp(Number.isSafeInteger(mrpCents) ? mrpCents : 0);
  return (
    <div className={cn("grid items-center gap-8 lg:grid-cols-2 lg:gap-16", className)}>
      <div>
        <h3 className="text-text mb-3 text-xl font-bold sm:text-2xl">{t("title")}</h3>

        <p className="text-muted mb-6 text-sm leading-relaxed sm:text-base">{t("body")}</p>
      </div>

      {/* Interactive Calculator Module */}
      <div className="bg-canvas space-y-5 p-5 sm:p-8">
        {/* MRP Input */}
        <div className="space-y-1.5">
          <div className="flex items-center justify-between">
            <Label htmlFor={inputId} className="text-muted text-xs tabular-nums">
              {t("inputLabel")}
            </Label>
          </div>
          <div className="relative">
            <span className="text-muted absolute top-1/2 left-3 -translate-y-1/2 text-sm tabular-nums">
              Rs.
            </span>
            <Input
              id={inputId}
              type="text"
              inputMode="decimal"
              maxLength={12}
              value={mrpInput}
              onChange={(e) => setMrpInput(e.target.value)}
              className="bg-canvas border-hairline text-text focus-visible:ring-azure/50 rounded-[--radius-sm] pl-10 text-base font-bold tabular-nums"
              placeholder="1,180.00"
            />
          </div>
        </div>

        {/* Calculation Breakdown Cards */}
        <div className="grid grid-cols-1 gap-3 sm:grid-cols-3">
          <div className="tabular-nums">
            <span className="text-muted mb-1 block text-sm">{t("base")}</span>
            <span className="text-text text-sm font-bold">{formatRupees(breakdown.baseCents)}</span>
          </div>

          <div className="tabular-nums">
            <span className="text-muted mb-1 block text-sm">{t("vat")}</span>
            <span className="text-azure-text text-sm font-bold">{formatRupees(breakdown.vatCents)}</span>
          </div>

          <div className="tabular-nums">
            <span className="text-muted mb-1 block text-sm">{t("sscl")}</span>
            <span className="text-azure-text text-sm font-bold">{formatRupees(breakdown.ssclCents)}</span>
          </div>
        </div>

        {/* Formula & IRD Disclaimer Note */}
        <div className="text-muted/80 space-y-1 pt-1 text-[11px] tabular-nums">
          <p className="text-muted text-sm">{t("formula")}</p>
          <p className="text-muted text-sm italic">{t("note")}</p>
        </div>
      </div>
    </div>
  );
}
