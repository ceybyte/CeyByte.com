"use client";

import { AdminOverviewContext } from "@/features/admin/components/admin-shell";
import React, { useContext, useState } from "react";
import Link from "next/link";
import { RefreshCw, Layers } from "lucide-react";
import { syncReleases, triggerRebuild } from "@/features/admin/api";
import { fetchDonationSummary } from "@/features/donations/api";
import { fetchFeedbackList } from "@/features/feedback/api";
import { release } from "@/lib/constants";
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
  const [health, setHealth] = useState<{
    version: string | null;
    resources?: { bytes: number; attempts: number; rowsRead: number; measuredAt: number };
    check: { checkedAt: number; trigger: string; reason?: string; synced: boolean } | null;
  } | null>();
  const [revision, refreshHealth] = useState(0);
  React.useEffect(() => {
    let active = true;
    async function poll() {
      try {
        const response = await fetch("/api/admin/release-health", { cache: "no-store" });
        if (!response.ok) throw new Error();
        const json = await response.json();
        if (active) setHealth(json.data);
      } catch {
        if (active) setHealth(null);
      }
    }
    void poll();
    function visiblePoll() {
      if (!document.hidden) void poll();
    }
    document.addEventListener("visibilitychange", visiblePoll);
    const timer = setInterval(visiblePoll, 300000);
    return () => {
      active = false;
      clearInterval(timer);
      document.removeEventListener("visibilitychange", visiblePoll);
    };
  }, [revision]);
  const check = health?.check;
  const problem = check?.reason && check.reason !== "not_modified" ? check.reason.replaceAll("_", " ") : null;
  const stale = check && Date.now() - check.checkedAt > 45 * 60000;
  const mismatch = health?.version && health.version !== release.version;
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
      refreshHealth((n) => n + 1);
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
            <span>{problem || stale ? "Retry sync" : "Sync releases"}</span>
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

      {health?.resources && <ResourceUsage {...health.resources} />}
      <section className="border-hairline border-y py-5" aria-live="polite">
        <h2 className="text-xl font-semibold">Release health</h2>
        <p className="mt-2">
          Website v{release.version}
          {health?.version && " / Latest import v" + health.version}
        </p>
        {health === undefined ? (
          "Checking release history…"
        ) : health === null ? (
          <p role="alert">
            Cannot load release history.{" "}
            <button className="underline" onClick={() => refreshHealth((n) => n + 1)}>
              Try again
            </button>
          </p>
        ) : check ? (
          <p>
            Last check via {check.trigger} at {new Date(check.checkedAt).toLocaleString()}
          </p>
        ) : (
          <p>No recorded check yet. Run Sync releases.</p>
        )}
        {problem && (
          <p role="alert" className="font-semibold">
            Release needs attention ({problem}).{" "}
            {check?.reason === "rebuild_pending"
              ? "Rebuild the website."
              : "Review the release and retry sync."}
          </p>
        )}
        {stale && <p role="alert">No check in over 45 minutes. Retry sync and check the Worker schedule.</p>}
        {mismatch && (
          <p role="alert">The website and latest import differ. Check deployment before rebuilding.</p>
        )}
      </section>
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
                  ["Installer redirects today", data.todayDownloads],
                ] as const
              ).map(([label, value]) => (
                <div key={label}>
                  <dt className="text-muted text-sm">{label}</dt>
                  <dd className="mt-2 text-3xl font-semibold tabular-nums">{value}</dd>
                </div>
              ))}
            </dl>
            <details className="mt-6">
              <summary className="cursor-pointer">Download requests today</summary>
              <p className="my-3 text-sm">
                Personal{" "}
                {data.requests?.filter((r) => r.kind === "personal").reduce((n, r) => n + r.total, 0) ?? 0} /
                Business{" "}
                {data.requests?.filter((r) => r.kind === "business").reduce((n, r) => n + r.total, 0) ?? 0} /
                Marketing opt-ins {data.requests?.reduce((n, r) => n + r.opted, 0) ?? 0}
              </p>
              {data.requests?.map((r) => (
                <p key={r.district + r.kind} className="capitalize">
                  {r.district} — {r.kind} ({r.total})
                </p>
              ))}
            </details>
            <div className="text-azure-text mt-8 flex flex-wrap gap-6">
              <Link href="/admin/downloads">Download records</Link>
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

function ResourceUsage({
  bytes,
  attempts,
  rowsRead,
  measuredAt,
}: {
  bytes: number;
  attempts: number;
  rowsRead: number;
  measuredAt: number;
}) {
  const limit = 500_000_000;
  return (
    <section className="space-y-4 py-5">
      <div className="flex flex-wrap items-baseline justify-between gap-2">
        <h2 className="text-xl font-semibold">Cloudflare resources</h2>
        <a
          className="text-sm underline"
          href="https://dash.cloudflare.com/"
          target="_blank"
          rel="noopener noreferrer"
        >
          View account usage in Cloudflare
        </a>
      </div>
      <dl className="grid gap-5 sm:grid-cols-[2fr_1fr_1fr]">
        <div>
          <dt>D1 storage</dt>
          <dd className="tabular-nums">
            {(bytes / 1e6).toFixed(2)} MB of 500 MB
            <progress
              className={
                bytes >= limit * 0.8
                  ? "mt-2 block h-2 w-full accent-amber-500"
                  : "accent-azure mt-2 block h-2 w-full"
              }
              value={bytes}
              max={limit}
              aria-label="D1 storage"
            />
            {bytes >= limit * 0.8 && (
              <p className="mt-2 text-sm font-medium" role="alert">
                Storage is at least 80% full. Review database growth before the next release.
              </p>
            )}
          </dd>
        </div>
        <div>
          <dt>Form attempts this UTC hour</dt>
          <dd className="text-xl tabular-nums">{attempts}</dd>
        </div>
        <div>
          <dt>Rows read by this check</dt>
          <dd className="text-xl tabular-nums">{rowsRead}</dd>
        </div>
      </dl>
      <p className="text-muted text-sm">
        Checked at {new Date(measuredAt).toLocaleTimeString()}. This database only. See Cloudflare for daily
        quotas, Worker CPU, KV and R2.
      </p>
    </section>
  );
}
