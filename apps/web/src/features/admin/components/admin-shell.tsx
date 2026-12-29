"use client";

import React, { useEffect, useState } from "react";
import { notFound } from "next/navigation";
import { AdminTopbar } from "./admin-topbar";
import { AdminNav } from "./admin-nav";
import { fetchOverview, OverviewData } from "../api";
import { Toaster } from "@/components/ui/sonner";
import { Loader2 } from "lucide-react";

interface AdminShellProps {
  children: React.ReactNode;
}

export const AdminOverviewContext = React.createContext<{
  data: OverviewData | null;
  refresh: () => Promise<void>;
} | null>(null);

export function AdminShell({ children }: AdminShellProps) {
  const [loading, setLoading] = useState(true);
  const [overview, setOverview] = useState<OverviewData | null>(null);

  const [unauthorized, setUnauthorized] = useState(false);
  const [failed, setFailed] = useState(false);
  const refresh = React.useCallback(async () => {
    try {
      setOverview(await fetchOverview());
      setFailed(false);
    } catch (error) {
      if ([401, 403, 404].includes((error as { status: number }).status)) setUnauthorized(true);
      else setFailed(true);
    } finally {
      setLoading(false);
    }
  }, []);
  useEffect(() => {
    void refresh();
  }, [refresh]);
  if (unauthorized) notFound();
  if (failed && !overview)
    return (
      <main className="mx-auto max-w-xl p-8" role="alert">
        Unable to load the admin console.{" "}
        <button onClick={refresh} className="underline">
          Retry
        </button>
      </main>
    );
  if (loading) {
    return (
      <div className="bg-canvas text-text-muted flex min-h-screen items-center justify-center">
        <div className="flex flex-col items-center gap-3">
          <Loader2 className="text-azure h-6 w-6 animate-spin" />
          <span className="font-mono text-xs">Authenticating admin session...</span>
        </div>
      </div>
    );
  }

  return (
    <div className="bg-canvas text-text-primary flex min-h-screen flex-col antialiased">
      <AdminTopbar />
      <div className="flex flex-1 flex-col md:flex-row">
        <AdminNav
          counts={{
            merchants: overview?.merchants,
            donations: overview?.pendingSlips,
            docs: overview?.docs,
            blog: overview?.blog,
            feedback: overview?.openTickets,
          }}
        />
        <main className="admin-content min-w-0 flex-1 overflow-x-auto p-4 sm:p-6 lg:p-10">
          <AdminOverviewContext.Provider value={{ data: overview, refresh }}>
            {failed && (
              <p role="alert">
                Refresh failed. Showing previous results.{" "}
                <button onClick={refresh} className="underline">
                  Retry
                </button>
              </p>
            )}
            {children}
          </AdminOverviewContext.Provider>
        </main>
      </div>
      <Toaster position="bottom-right" />
    </div>
  );
}
