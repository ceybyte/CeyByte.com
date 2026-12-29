"use client";

import React, { useState, useCallback } from "react";
import { release as stable } from "@/lib/constants";
import { useLocale, useTranslations } from "next-intl";
import {
  Check,
  Copy,
  ChevronDown,
  ChevronUp,
  AlertTriangle,
  MessageCircle,
  Share2,
  Download,
  ShieldCheck,
  Terminal,
} from "lucide-react";
import { Button } from "@/components/ui/button";
import type { GateDownloadResult } from "./gate-context";

const WHATSAPP_COMMUNITY_URL = "https://chat.whatsapp.com/BS73D23VD74BbseKuoC1BM";

interface WhatNextViewProps {
  data: GateDownloadResult | null;
  onClose?: () => void;
}

export function WhatNextView({ data, onClose }: WhatNextViewProps) {
  const t = useTranslations("gate");
  const [copiedHash, setCopiedHash] = useState(false);
  const [showVerify, setShowVerify] = useState(false);
  const [shared, setShared] = useState(false);

  const locale = useLocale();
  const sharePath = "/" + locale + "/download/";
  const release = data?.release ?? {
    exe_name: "CBPOSSetup-" + stable.version + ".exe",
    exe_size: stable.exe_size,
    exe_sha256: stable.sha256,
  };
  const fileName = release?.exe_name ?? "CBPOSSetup-latest.exe";
  const sizeMb = release?.exe_size ? Math.round(release.exe_size / (1024 * 1024)) : null;
  const sha256 = release?.exe_sha256 ?? "";
  const downloadUrl = data?.downloadUrl ?? "/api/download/latest";

  const handleCopyHash = useCallback(async () => {
    try {
      await navigator.clipboard.writeText(sha256);
      setCopiedHash(true);
      setTimeout(() => setCopiedHash(false), 2000);
    } catch {
      // ignore clipboard error
    }
  }, [sha256]);

  const handleShare = useCallback(async () => {
    if (typeof navigator !== "undefined" && navigator.share) {
      try {
        await navigator.share({
          title: "CB POS Download",
          text: "Free point-of-sale software for Sri Lankan shops",
          url: window.location.origin + sharePath,
        });
        setShared(true);
        setTimeout(() => setShared(false), 2000);
      } catch {
        // ignore share abort
      }
    } else if (typeof navigator !== "undefined") {
      try {
        await navigator.clipboard.writeText(window.location.origin + sharePath);
        setShared(true);
        setTimeout(() => setShared(false), 2000);
      } catch {
        // ignore clipboard error
      }
    }
  }, [sharePath]);

  return (
    <div className="flex min-w-0 flex-col gap-5 py-1">
      {onClose && (
        <button type="button" className="size-11 self-end text-xl" aria-label="Close" onClick={onClose}>
          ×
        </button>
      )}
      <div className="flex items-start gap-3">
        <div className="bg-azure/10 border-azure/30 flex size-10 shrink-0 items-center justify-center rounded-full border">
          <Check className="confirm-mark text-azure-text size-5 stroke-[2.5]" />
        </div>
        <div>
          <h3 role="status" className="text-text text-lg font-bold sm:text-xl">
            {t("ready")}
          </h3>
          <p className="text-text-muted font-mono text-xs">
            {sizeMb ? t("done.file", { fileName, sizeMb }) : fileName}
          </p>
        </div>
      </div>

      {data && <p className="text-muted text-sm">{t("waiting")}</p>}
      <Button asChild size="lg" className="w-full whitespace-normal">
        <a href={downloadUrl}>
          <Download className="size-5" />
          {t("installer")}
        </a>
      </Button>
      <p className="text-muted text-sm sm:hidden">{t("sendPC")}</p>
      <div className="flex flex-wrap items-center justify-between">
        <a className="text-azure-text underline" href={`/${locale}/dashboard/`}>
          {t("history")}
        </a>{" "}
        <Button
          type="button"
          variant="ghost"
          size="sm"
          onClick={handleShare}
          className="text-text-muted hover:text-text text-xs"
        >
          <Share2 className="size-3.5" />
          <span>{shared ? t("done.copied") : t("done.mobileShare")}</span>
        </Button>
      </div>
      {/* SHA-256 Hash Box with Copy Icon */}
      {sha256 && (
        <div className="border-hairline bg-surface-elevated rounded-md border p-3">
          <div className="mb-1.5 flex items-center justify-between text-xs">
            <span className="text-text-muted flex items-center gap-1.5 font-medium">
              <ShieldCheck className="text-azure-text size-3.5" />
              {t("done.hashLabel")}
            </span>
            <button
              type="button"
              onClick={handleCopyHash}
              className="text-azure-text hover:text-text inline-flex cursor-pointer items-center gap-1 text-xs transition-colors"
              aria-label={t("done.copyHash")}
            >
              {copiedHash ? (
                <>
                  <Check className="size-3.5" />
                  <span>{t("done.copied")}</span>
                </>
              ) : (
                <>
                  <Copy className="size-3.5" />
                  <span>{t("done.copyHash")}</span>
                </>
              )}
            </button>
          </div>
          <p className="text-text font-mono text-xs leading-relaxed break-all select-all">{sha256}</p>

          {/* Collapsible File Verification Commands */}
          <div className="border-hairline-grid mt-2 border-t pt-2">
            <button
              type="button"
              onClick={() => setShowVerify((prev) => !prev)}
              className="text-text-muted hover:text-text flex w-full items-center justify-between text-xs transition-colors"
            >
              <span className="flex items-center gap-1">
                <Terminal className="size-3.5" />
                {t("done.verify")}
              </span>
              {showVerify ? <ChevronUp className="size-3.5" /> : <ChevronDown className="size-3.5" />}
            </button>

            {showVerify && (
              <div className="mt-2 space-y-2 font-mono text-[11px]">
                <div>
                  <span className="text-text-muted text-[10px]">PowerShell:</span>
                  <pre className="border-hairline bg-canvas text-text mt-0.5 overflow-x-auto rounded p-2">
                    Get-FileHash .\{fileName} -Algorithm SHA256
                  </pre>
                </div>
                <div>
                  <span className="text-text-muted text-[10px]">Command Prompt (CMD):</span>
                  <pre className="border-hairline bg-canvas text-text mt-0.5 overflow-x-auto rounded p-2">
                    certutil -hashfile {fileName} SHA256
                  </pre>
                </div>
              </div>
            )}
          </div>
        </div>
      )}

      {/* Windows SmartScreen Warning Card [A5] */}
      <div className="border-warning/40 bg-surface-elevated rounded-md border p-3">
        <div className="flex items-start gap-2.5">
          <AlertTriangle className="text-warning mt-0.5 size-5 shrink-0" />
          <div className="text-xs">
            <h4 className="text-text font-semibold">{t("done.smartscreen.title")}</h4>
            <p className="text-text-muted mt-1 leading-relaxed">{t("done.smartscreen.body")}</p>
          </div>
        </div>
      </div>

      {/* Numbered Next Steps [A4], [I1], [B1] */}
      <div className="space-y-2">
        <h4 className="text-text text-xs font-semibold tracking-wider uppercase">{t("done.steps.title")}</h4>
        <div className="space-y-2">
          <div className="border-hairline bg-surface-elevated flex items-start gap-3 rounded-md border p-2.5 text-xs">
            <span className="bg-surface text-azure-text border-hairline flex size-5 shrink-0 items-center justify-center rounded-full border font-mono text-[10px] font-bold">
              1
            </span>
            <span className="text-text-muted leading-relaxed">{t("done.steps.1")}</span>
          </div>
          <div className="border-hairline bg-surface-elevated flex items-start gap-3 rounded-md border p-2.5 text-xs">
            <span className="bg-surface text-azure-text border-hairline flex size-5 shrink-0 items-center justify-center rounded-full border font-mono text-[10px] font-bold">
              2
            </span>
            <span className="text-text-muted leading-relaxed">{t("done.steps.2")}</span>
          </div>
          <div className="border-hairline bg-surface-elevated flex items-start gap-3 rounded-md border p-2.5 text-xs">
            <span className="bg-surface text-azure-text border-hairline flex size-5 shrink-0 items-center justify-center rounded-full border font-mono text-[10px] font-bold">
              3
            </span>
            <span className="text-text-muted leading-relaxed">{t("done.steps.3")}</span>
          </div>
        </div>
      </div>

      {/* WhatsApp Community Link */}
      <a
        href={WHATSAPP_COMMUNITY_URL}
        target="_blank"
        rel="noopener noreferrer"
        className="border-hairline bg-surface-elevated hover:border-azure/40 flex items-center justify-between rounded-md border p-3 text-xs transition-colors"
      >
        <span className="text-text flex items-center gap-2 font-medium">
          <MessageCircle className="text-azure-text size-4" />
          {t("done.whatsapp")}
        </span>
        <span className="text-azure-text font-mono text-[11px]">→</span>
      </a>

      {/* Save Listing / Claim Account Secondary Card */}
      {data?.claimToken && (
        <div className="border-hairline bg-surface-elevated flex flex-col items-start justify-between gap-3 rounded-md border p-3 sm:flex-row sm:items-center">
          <div className="text-xs">
            <h5 className="text-text font-semibold">{t("done.claim.title")}</h5>
            <p className="text-text-muted mt-0.5">{t("done.claim.body")}</p>
          </div>
          <Button asChild variant="secondary" size="sm" className="w-full shrink-0 sm:w-auto">
            <a href={`/auth/claim?token=${encodeURIComponent(data.claimToken)}`}>{t("done.claim.cta")}</a>
          </Button>
        </div>
      )}
    </div>
  );
}
