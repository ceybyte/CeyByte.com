"use client";

import { ActivityPanel } from "@/features/admin/components/activity";
import { AdminOverviewContext } from "@/features/admin/components/admin-shell";
import React, { useContext, useState } from "react";
import { OverviewInsights, ResourceUsage } from "@/features/admin/components/overview-insights";
import { RefreshCw, Layers } from "lucide-react";
import { syncReleases, triggerRebuild } from "@/features/admin/api";
import { release } from "@/lib/constants";
import { toast } from "sonner";

export default function AdminOverviewPage() {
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
      {(problem || stale || mismatch) && (
        <a role="alert" href="#release-health" className="block text-amber-600 underline">
          Review release health before publishing
        </a>
      )}
      {data && <ActivityPanel data={data} />}
      {data ? <OverviewInsights data={data} /> : <p role="status">Loading overview…</p>}
      {health?.resources && <ResourceUsage {...health.resources} />}
      <section id="release-health" className="border-hairline border-y py-5" aria-live="polite">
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
    </div>
  );
}
