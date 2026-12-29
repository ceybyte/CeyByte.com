"use client";
import { useSearchParams } from "next/navigation";
import { DownloadAccess } from "@/components/gate/download-access";
import { DownloadForm } from "./download-form";

export function DownloadView({ locale }: { locale: string }) {
  const create = useSearchParams().get("create") === "1";
  return (
    <DownloadAccess create={create}>
      <DownloadForm create={create} locale={locale} />
    </DownloadAccess>
  );
}
