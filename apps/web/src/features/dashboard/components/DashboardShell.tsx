"use client";

import { createContext, useContext, useCallback, useEffect, useState } from "react";
import { useRouter } from "next/navigation";
import { authClient } from "@/lib/auth-client";
import { DashboardNav } from "./DashboardNav";
import { fetchDashboardListing } from "../api";
import type { LatestRelease, MerchantListing } from "../types";
import { Loader2 } from "lucide-react";

export interface DashboardContextValue {
  listing: MerchantListing | null;
  latestRelease: LatestRelease | null;
  emptyCopy: {
    emptyTitle: string;
    emptyBody: string;
    addShop?: string;
  };
  onListingUpdated: (updated: MerchantListing) => void;
  refreshListing: () => Promise<void>;
}

const DashboardContext = createContext<DashboardContextValue | null>(null);

export function useDashboard(): DashboardContextValue {
  const ctx = useContext(DashboardContext);
  if (!ctx) {
    throw new Error("useDashboard must be used within DashboardShell");
  }
  return ctx;
}

interface DashboardShellProps {
  locale: string;
  children: React.ReactNode;
  copy: {
    emptyTitle: string;
    emptyBody: string;
    addShop?: string;
  };
}

export function DashboardShell({ locale, children, copy }: DashboardShellProps) {
  const router = useRouter();
  const { data: session, isPending: sessionPending } = authClient.useSession();
  const [listing, setListing] = useState<MerchantListing | null>(null);
  const [latestRelease, setLatestRelease] = useState<LatestRelease | null>(null);
  const [loadFailed, setLoadFailed] = useState(false);
  const [loadingListing, setLoadingListing] = useState(true);

  const loadListing = useCallback(async () => {
    try {
      setLoadFailed(false);
      setLoadingListing(true);
      const res = await fetchDashboardListing();
      setListing(res.listing);
      setLatestRelease(res.latestRelease);
    } catch (err: unknown) {
      if (err instanceof Error && err.message === "UNAUTHENTICATED") {
        router.push(`/${locale}/login`);
      } else setLoadFailed(true);
    } finally {
      setLoadingListing(false);
    }
  }, [locale, router]);

  useEffect(() => {
    if (!sessionPending && !session) {
      router.push(`/${locale}/login`);
      return;
    }

    if (session) {
      void loadListing();
    }
  }, [session, sessionPending, locale, router, loadListing]);

  if (loadFailed)
    return (
      <p className="p-6" role="alert">
        Couldn’t load your shop.{" "}
        <button className="underline" onClick={loadListing}>
          Try again
        </button>
      </p>
    );
  if (sessionPending || loadingListing) {
    return (
      <div className="bg-canvas flex min-h-[calc(100vh-var(--header-h))] items-center justify-center">
        <div className="text-muted-foreground flex flex-col items-center gap-3">
          <Loader2 className="h-6 w-6 animate-spin text-cyan-400" />
          <span className="font-mono text-xs tracking-widest uppercase">Loading dashboard...</span>
        </div>
      </div>
    );
  }

  return (
    <div className="bg-canvas flex min-h-[calc(100vh-var(--header-h))] flex-col md:flex-row">
      <DashboardNav locale={locale} listing={listing} />

      <main className="min-w-0 flex-1 overflow-y-auto p-4 sm:p-6 lg:p-8">
        <DashboardContext.Provider
          value={{
            listing,
            latestRelease,
            emptyCopy: copy,
            onListingUpdated: (updated) => setListing(updated),
            refreshListing: loadListing,
          }}
        >
          {children}
        </DashboardContext.Provider>
      </main>
    </div>
  );
}
