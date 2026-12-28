"use client";

import { release } from "@/lib/constants";
import React from "react";
import { useSearchParams } from "next/navigation";
import { WhatNextView } from "@/components/gate/what-next-view";
import { DownloadForm } from "./download-form";

export function DownloadView({ locale }: { locale: string }) {
  const searchParams = useSearchParams();
  const isDone = searchParams.get("done") === "1";
  const ref = searchParams.get("ref");

  if (isDone) {
    return (
      <div className="border-hairline bg-surface rounded-lg border p-6 shadow-xl sm:p-8">
        <WhatNextView
          data={{
            downloadUrl: `/api/download/latest${ref ? `?ref=${encodeURIComponent(ref)}` : ""}`,
            claimToken: "",
            release: {
              version: release.version,
              exe_name: `CBPOSSetup-${release.version}.exe`,
              exe_size: release.exe_size,
              exe_sha256: release.sha256,
            },
          }}
        />
      </div>
    );
  }

  return <DownloadForm create={searchParams.get("create") === "1"} locale={locale} />;
}
