"use client";

import { AdminOverviewContext } from "@/features/admin/components/admin-shell";
import React, { useContext, useState } from "react";
import Link from "next/link";
import { RefreshCw, Layers } from "lucide-react";
import { syncReleases, triggerRebuild } from "@/features/admin/api";
import { fetchDonationSummary } from "@/features/donations/api";
import { fetchFeedbackList } from "@/features/feedback/api";
import { toast } from "sonner";

export default function AdminOverviewPage() {
  const [community, setCommunity] = useState<number[] | null>(null);
  React.useEffect(() => {
    let active = true;
    Promise.all([
      fetchDonationSummary().then((d) => d.monthlyTotalCents / 100),
      ...["planned", "in_progress", "shipped"].map((status) =>
        fetchFeedbackList({ status, pageSize: 1 }).then((r) => r.total),
      ),
    ])
      .then((values) => {
        if (active) setCommunity(values);
      })
      .catch(() => {
        if (active) setCommunity([]);
      });
    return () => {
      active = false;
    };
  }, []);
  const overview = useContext(AdminOverviewContext);
  const data = overview?.data;
  const [syncing, setSyncing] = useState(false);
  const [rebuilding, setRebuilding] = useState(false);

  async function handleSyncReleases() {
    setSyncing(true);
    try {
      const result = await syncReleases();
      if (result.reason === "not_modified") toast.info("Releases are up to date");
      else if (result.reason === "rebuild_pending")
        toast.warning("Release imported. Website rebuild is pending.");
      else if (!result.synced) toast.error("Sync failed: " + result.reason);
      else toast.success("Release imported. Website rebuild requested.");
      await overview?.refresh();
    } catch (err: unknown) {
      const msg = err instanceof Error ? err.message : "Failed to sync releases";
      toast.error(msg);
    } finally {
      setSyncing(false);
    }
  }

  async function handleTriggerRebuild() {
    setRebuilding(true);
    try {
      await triggerRebuild("admin_overview");
      toast.success("Site rebuild triggered on GitHub Actions");
    } catch (err: unknown) {
      const msg = err instanceof Error ? err.message : "Failed to trigger rebuild";
      toast.error(msg);
    } finally {
      setRebuilding(false);
    }
  }

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
        <div>
          <h1 className="text-text text-3xl font-semibold tracking-tight">Overview</h1>
        </div>
        <div className="flex flex-wrap items-center gap-2">
          <button
            type="button"
            onClick={handleSyncReleases}
            disabled={syncing}
            className="border-hairline bg-surface-elevated text-text-muted hover:border-azure/40 hover:text-text-primary inline-flex min-h-11 items-center gap-1.5 rounded-md border px-3 text-sm font-medium"
          >
            <RefreshCw className={`h-3 w-3 ${syncing ? "text-azure animate-spin" : ""}`} />
            <span>Sync releases</span>
          </button>
          <button
            type="button"
            onClick={handleTriggerRebuild}
            disabled={rebuilding}
            className="border-hairline bg-surface-elevated text-text-muted inline-flex min-h-11 items-center gap-1.5 rounded-md border px-3 text-sm font-medium sm:hidden"
          >
            <Layers className={`h-3 w-3 ${rebuilding ? "text-azure animate-spin" : ""}`} />
            <span>Rebuild website</span>
          </button>
        </div>
      </div>

      {!data ? (
        <p role="status">Loading overview…</p>
      ) : (
        <div className="space-y-10 pt-5">
          <section>
            <h2 className="mb-4 text-xl font-semibold">Needs review</h2>
            <div className="bg-surface divide-hairline divide-y">
              {(
                [
                  ["Donation slips", data.pendingSlips, "donations"],
                  ["Open and triaged tickets", data.openTickets, "feedback"],
                ] as const
              ).map(([title, count, path]) => (
                <Link
                  key={path}
                  href={"/admin/" + path}
                  className="hover:bg-surface-elevated flex items-center justify-between gap-4 p-5"
                >
                  <span className="text-azure-text font-medium">{title}</span>
                  <strong className="text-2xl tabular-nums">{count}</strong>
                </Link>
              ))}
            </div>
          </section>
          <section>
            <h2 className="mb-4 text-xl font-semibold">Community</h2>
            {community === null ? (
              <p>Loading totals…</p>
            ) : community.length === 0 ? (
              <p>Community totals unavailable.</p>
            ) : (
              <dl className="grid grid-cols-2 gap-5 lg:grid-cols-4">
                {["Approved this month (Rs.)", "Public tickets planned", "In progress", "Shipped"].map(
                  (label, i) => (
                    <div key={label}>
                      <dt className="text-muted text-sm">{label}</dt>
                      <dd className="mt-1 text-xl tabular-nums">{community[i]?.toLocaleString("en-LK")}</dd>
                    </div>
                  ),
                )}
              </dl>
            )}
          </section>
          <section>
            <h2 className="mb-5 text-xl font-semibold">Shop activity</h2>
            <dl className="grid gap-6 sm:grid-cols-3">
              {(
                [
                  ["Registered shops", data.merchants],
                  ["Districts with public listings", data.districtsCovered + " / 25"],
                  ["Downloads started today", data.todayDownloads],
                ] as const
              ).map(([label, value]) => (
                <div key={label}>
                  <dt className="text-muted text-sm">{label}</dt>
                  <dd className="mt-2 text-3xl font-semibold tabular-nums">{value}</dd>
                </div>
              ))}
            </dl>
            <div className="text-azure-text mt-8 flex flex-wrap gap-6">
              <Link href="/admin/merchants">Manage shops</Link>
              <Link href="/admin/releases">Review releases</Link>
              <Link href="/admin/docs">Edit help articles</Link>
              <Link href="/en/feedback">Public roadmap</Link>
            </div>
          </section>
        </div>
      )}
    </div>
  );
}
