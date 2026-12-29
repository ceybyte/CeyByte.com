"use client";
import { useEffect, useState, type ReactNode } from "react";
import { useLocale, useTranslations } from "next-intl";
import { X } from "lucide-react";
import { authClient } from "@/lib/auth-client";
import { release } from "@/lib/constants";
import { AuthView } from "@/features/auth/components/AuthView";
import { WhatNextView } from "./what-next-view";

type History = {
  latest: { kind: string } | null;
  events: { kind: string; version: string; created_at: number }[];
};
function useHistory(user?: string) {
  const [state, set] = useState<{ user: string; data: History | null }>();
  useEffect(() => {
    if (!user) return;
    const controller = new AbortController();
    fetch("/api/me/downloads", { cache: "no-store", signal: controller.signal })
      .then(async (r) => {
        if (!r.ok) throw Error();
        const json = await r.json();
        if (!controller.signal.aborted) set({ user, data: json.data ?? null });
      })
      .catch(() => {
        if (!controller.signal.aborted) set({ user, data: null });
      });
    return () => controller.abort();
  }, [user]);
  return user && state?.user === user ? state.data : undefined;
}

export function DownloadAccess({
  children,
  onClose,
  create = false,
}: {
  children: ReactNode;
  onClose?: () => void;
  create?: boolean;
}) {
  const { data, isPending } = authClient.useSession();
  const user = data?.user;
  const t = useTranslations("gate");
  const locale = useLocale();
  const history = useHistory(create ? undefined : user?.id);
  const [edit, setEdit] = useState(false);
  const loading = isPending || (!create && user && history === undefined);
  const form = user && !loading && (create || edit || !history?.latest);
  if (form && onClose) return <>{children}</>;
  return (
    <div className="mx-auto w-full max-w-xl space-y-5 pb-5" data-lenis-prevent>
      <div className="flex items-start justify-between gap-4">
        <div>
          <h2 className="text-text text-xl leading-tight font-bold">
            {create ? t("addShop") : t("windows")}
          </h2>
          {!create && (
            <p className="text-muted mt-1 text-sm">
              v{release.version} · {Math.ceil(release.exe_size / 1048576)} MB
            </p>
          )}
          {user && (
            <p data-ph-no-capture="true" className="text-muted mt-1 text-sm break-all">
              {user.email}
            </p>
          )}
        </div>
        {onClose && (
          <button
            type="button"
            aria-label="Close"
            className="grid size-11 shrink-0 place-items-center"
            onClick={onClose}
          >
            <X />
          </button>
        )}
      </div>
      {loading ? (
        <p role="status">{t("checking")}</p>
      ) : !user ? (
        <>
          <p className="text-muted text-sm leading-relaxed">{t("account")}</p>
          <AuthView locale={locale} destination={`/${locale}/download/${create ? "?create=1" : ""}`} />
        </>
      ) : form ? (
        children
      ) : (
        <>
          <WhatNextView data={null} />
          <button className="min-h-11 text-sm underline" onClick={() => setEdit(true)}>
            {t("change")}
          </button>
        </>
      )}
    </div>
  );
}

export function DownloadHistory() {
  const { data } = authClient.useSession();
  const history = useHistory(data?.user.id);
  const t = useTranslations("gate");
  const locale = useLocale();
  if (!history?.latest) return null;
  return (
    <section className="border-hairline mb-6 border-b pb-5">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <h2 className="text-lg font-semibold">{t("history")}</h2>
        <a
          download
          href="/api/download/latest"
          className="bg-primary text-primary-foreground inline-flex min-h-11 items-center rounded-lg px-4 text-sm font-semibold"
        >
          {t("installer")} v{release.version}
        </a>
      </div>
      <ul className="divide-border mt-3 divide-y">
        {history.events.map((e, i) => (
          <li key={e.created_at + "-" + i} className="flex flex-wrap justify-between gap-2 py-3 text-sm">
            <span>
              CB POS {e.version} · {t(e.kind === "personal" ? "personalKind" : "businessKind")}
            </span>
            <time>{new Date(e.created_at).toLocaleString(locale + "-LK")}</time>
          </li>
        ))}
      </ul>
    </section>
  );
}
