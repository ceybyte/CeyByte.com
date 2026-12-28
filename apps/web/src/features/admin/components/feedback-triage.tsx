"use client";

import React, { useState, useEffect } from "react";
import {
  fetchReleases,
  type AdminRelease,
  fetchAdminFeedback,
  updateAdminFeedback,
  type AdminFeedbackTicket,
} from "../api";

export function FeedbackTriage() {
  const [releases, setReleases] = useState<AdminRelease[]>([]);
  const [failed, setFailed] = useState(false);
  useEffect(() => {
    fetchReleases()
      .then((r) => setReleases(r.items.filter((x) => !x.isYanked)))
      .catch(() => setReleases([]));
  }, []);
  const [tickets, setTickets] = useState<AdminFeedbackTicket[]>([]);
  const [loading, setLoading] = useState(true);
  const [selectedTicket, setSelectedTicket] = useState<AdminFeedbackTicket | null>(null);

  // Filters
  const [statusFilter, setStatusFilter] = useState("all");
  const [typeFilter, setTypeFilter] = useState("all");
  const [search, setSearch] = useState("");

  // Triage update form state
  const [status, setStatus] = useState("");
  const [severity, setSeverity] = useState("");
  const [resolvedReleaseId, setResolvedReleaseId] = useState("");
  const [adminResponse, setAdminResponse] = useState("");
  const [isPublic, setIsPublic] = useState(true);
  const [saving, setSaving] = useState(false);
  const [message, setMessage] = useState<{ text: string; type: "success" | "error" } | null>(null);

  const loadTickets = async () => {
    setLoading(true);
    setFailed(false);
    try {
      const res = await fetchAdminFeedback({
        status: statusFilter,
        type: typeFilter,
        search,
      });
      setTickets(res.items);
      const next = res.items.find((t) => t.id === selectedTicket?.id) ?? res.items[0];
      if (next) selectTicket(next);
      else setSelectedTicket(null);
    } catch {
      setFailed(true);
      setSelectedTicket(null);
      setTickets([]);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    loadTickets();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [statusFilter, typeFilter]);

  const selectTicket = (ticket: AdminFeedbackTicket) => {
    setSelectedTicket(ticket);
    setStatus(ticket.status);
    setSeverity(ticket.severity || "");
    setResolvedReleaseId(ticket.resolvedInReleaseId || "");
    setAdminResponse(ticket.adminResponseMd || "");
    setIsPublic(ticket.isPublic);
    setMessage(null);
  };

  const handleSave = async (approveScreenshot = false) => {
    if (!selectedTicket) return;
    setSaving(true);
    setMessage(null);

    try {
      const updated = await updateAdminFeedback(selectedTicket.id, {
        status,
        severity: severity || null,
        resolvedInReleaseId: resolvedReleaseId.trim() || null,
        adminResponseMd: adminResponse.trim() || null,
        isPublic,
        approveScreenshot,
      });

      setMessage({ text: "Ticket updated successfully", type: "success" });
      setSelectedTicket((prev) => (prev ? { ...prev, ...updated } : updated));
      setTickets((prev) => prev.map((t) => (t.id === updated.id ? { ...t, ...updated } : t)));
    } catch {
      setMessage({ text: "Failed to update ticket", type: "error" });
    } finally {
      setSaving(false);
    }
  };

  return (
    <div className="border-hairline bg-surface text-text-primary flex flex-col overflow-hidden rounded-xl border xl:h-[calc(100dvh-8rem)]">
      {/* Header Bar */}
      <div className="border-hairline bg-surface-elevated/40 flex flex-wrap items-center justify-between gap-3 border-b p-3">
        <div>
          <h1 className="text-text-primary text-xl font-bold tracking-tight">Feedback Triage</h1>
          <p className="text-text-muted text-xs">
            Review user reports, crash logs, approve screenshots, and link releases.
          </p>
        </div>
        <div className="flex min-w-0 flex-wrap items-center gap-3">
          <input
            type="text"
            placeholder="Search tickets..."
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            onKeyDown={(e) => e.key === "Enter" && loadTickets()}
            className="border-hairline bg-canvas text-text-primary placeholder:text-text-muted focus:border-azure w-full rounded-md border px-3 py-1.5 text-xs focus:outline-none sm:w-48"
          />
          <select
            value={typeFilter}
            onChange={(e) => setTypeFilter(e.target.value)}
            className="border-hairline bg-canvas text-text-primary focus:border-azure rounded-md border px-2.5 py-1.5 text-xs focus:outline-none"
          >
            <option value="all">All Types</option>
            <option value="bug">Bugs</option>
            <option value="feature">Features</option>
            <option value="question">Questions</option>
            <option value="listing_report">Map Reports</option>
          </select>
          <select
            value={statusFilter}
            onChange={(e) => setStatusFilter(e.target.value)}
            className="border-hairline bg-canvas text-text-primary focus:border-azure rounded-md border px-2.5 py-1.5 text-xs focus:outline-none"
          >
            <option value="all">All Statuses</option>
            <option value="open">Open</option>
            <option value="triaged">Triaged</option>
            <option value="planned">Planned</option>
            <option value="in_progress">In Progress</option>
            <option value="shipped">Shipped</option>
            <option value="closed">Closed</option>
            <option value="duplicate">Duplicate</option>
            <option value="wont_fix">Won&apos;t Fix</option>
          </select>
          <button
            onClick={() => loadTickets()}
            className="border-hairline bg-surface-elevated text-text-muted hover:border-azure/40 hover:text-text-primary rounded-md border px-3 py-1.5 text-xs font-medium transition-colors"
          >
            Refresh
          </button>
        </div>
      </div>

      {failed && (
        <p role="alert" className="p-3">
          Could not load feedback. Use Refresh to retry.
        </p>
      )}
      <div className="flex flex-1 flex-col overflow-hidden xl:flex-row">
        {/* Left: Queue List */}
        <div className="border-hairline bg-canvas/30 flex max-h-64 w-full flex-col overflow-y-auto border-r xl:max-h-none xl:w-96">
          {loading ? (
            <div className="text-text-muted p-8 text-center text-xs">Loading queue...</div>
          ) : tickets.length === 0 ? (
            <div className="text-text-muted p-8 text-center text-xs">No tickets found in queue.</div>
          ) : (
            tickets.map((t) => (
              <button
                key={t.id}
                onClick={() => selectTicket(t)}
                className={`border-hairline flex flex-col border-b p-4 text-left transition-colors ${
                  selectedTicket?.id === t.id
                    ? "border-azure bg-surface-elevated border-l-2 pl-3.5 font-semibold"
                    : "hover:bg-surface-elevated/50"
                }`}
              >
                <div className="mb-1 flex w-full items-center justify-between">
                  <span className="text-azure font-mono text-xs font-semibold">{t.formattedNumber}</span>
                  <span
                    className={`rounded-full px-2 py-0.5 text-[10px] font-semibold tracking-wider uppercase ${
                      t.status === "shipped"
                        ? "border border-emerald-500/30 bg-emerald-500/10 text-emerald-400"
                        : t.status === "planned"
                          ? "border border-amber-500/30 bg-amber-500/10 text-amber-400"
                          : "border-hairline bg-surface-elevated text-text-muted border"
                    }`}
                  >
                    {t.status}
                  </span>
                </div>
                <div className="text-text-primary mb-2 line-clamp-2 text-sm font-medium">{t.title}</div>
                <div className="text-text-muted flex items-center gap-2 text-[11px]">
                  <span className="capitalize">{t.type.replace("_", " ")}</span>
                  <span>•</span>
                  <span>{t.voteCount} votes</span>
                  {t.crashLogKey && (
                    <>
                      <span>•</span>
                      <span className="font-medium text-rose-400">Crash Log</span>
                    </>
                  )}
                </div>
              </button>
            ))
          )}
        </div>

        {/* Right: Ticket Detail & Edit Controls */}
        {selectedTicket ? (
          <div className="flex min-w-0 flex-1 flex-col space-y-6 overflow-y-auto p-3 break-words sm:p-6">
            {message && (
              <div
                className={`rounded-md p-3 text-xs font-medium ${
                  message.type === "success"
                    ? "border border-emerald-500/30 bg-emerald-500/10 text-emerald-400"
                    : "border border-rose-500/30 bg-rose-500/10 text-rose-400"
                }`}
              >
                {message.text}
              </div>
            )}

            {/* Top metadata row */}
            <div className="flex items-start justify-between">
              <div>
                <div className="mb-1 flex items-center gap-2">
                  <span className="text-azure font-mono text-sm font-bold">
                    {selectedTicket.formattedNumber}
                  </span>
                  <span className="border-hairline bg-surface-elevated text-text-muted rounded border px-2 py-0.5 text-xs font-medium uppercase">
                    {selectedTicket.type}
                  </span>
                  {selectedTicket.severity && (
                    <span className="rounded border border-rose-500/30 bg-rose-500/10 px-2 py-0.5 text-xs font-medium text-rose-400">
                      {selectedTicket.severity}
                    </span>
                  )}
                  {!selectedTicket.isPublic && (
                    <span className="rounded border border-purple-500/30 bg-purple-500/10 px-2 py-0.5 text-xs font-medium text-purple-400">
                      Private Ticket
                    </span>
                  )}
                </div>
                <h2 className="text-text-primary text-xl font-bold">{selectedTicket.title}</h2>
              </div>
              <div className="text-text-muted text-right text-xs">
                <div>Created: {new Date(selectedTicket.createdAt).toLocaleDateString()}</div>
                <div>Votes: {selectedTicket.voteCount}</div>
              </div>
            </div>

            {/* Description Body */}
            <div className="border-hairline bg-canvas rounded-lg border p-4">
              <h3 className="text-text-muted mb-2 text-xs font-semibold tracking-wider uppercase">
                Description
              </h3>
              <p className="text-text-primary font-sans text-sm whitespace-pre-wrap">
                {selectedTicket.bodyMd}
              </p>
            </div>

            {/* Versions & Private Details */}
            <div className="grid gap-4 sm:grid-cols-2">
              <div className="border-hairline bg-canvas space-y-2 rounded-lg border p-4">
                <h3 className="text-text-muted text-xs font-semibold tracking-wider uppercase">
                  Environment
                </h3>
                <div className="text-text-primary text-xs">
                  <span className="text-text-muted">App Version:</span>{" "}
                  {selectedTicket.appVersion || "Not specified"}
                </div>
                <div className="text-text-primary text-xs">
                  <span className="text-text-muted">Windows OS:</span>{" "}
                  {selectedTicket.windowsVersion || "Not specified"}
                </div>
              </div>

              <div className="border-hairline bg-canvas space-y-2 rounded-lg border p-4">
                <h3 className="text-text-muted text-xs font-semibold tracking-wider uppercase">
                  Private Reporter Info (Admin Only)
                </h3>
                <div className="text-text-primary text-xs">
                  <span className="text-text-muted">Contact:</span>{" "}
                  {selectedTicket.contactPrivate || "Anonymous (No contact provided)"}
                </div>
                {selectedTicket.crashLogUrl ? (
                  <div className="text-xs">
                    <span className="text-text-muted">Crash Log:</span>{" "}
                    <a
                      href={selectedTicket.crashLogUrl}
                      target="_blank"
                      rel="noreferrer"
                      className="text-azure hover:underline"
                    >
                      Download cbpos_logs.txt
                    </a>
                  </div>
                ) : (
                  <div className="text-text-muted text-xs">No crash log attached</div>
                )}
              </div>
            </div>

            {/* Screenshots section */}
            {(selectedTicket.screenshotPrivateUrl || selectedTicket.screenshotPublicKey) && (
              <div className="border-hairline bg-canvas space-y-3 rounded-lg border p-4">
                <div className="flex items-center justify-between">
                  <h3 className="text-text-muted text-xs font-semibold tracking-wider uppercase">
                    Screenshot Attachment
                  </h3>
                  {selectedTicket.screenshotPublicKey ? (
                    <span className="text-xs font-medium text-emerald-400">✓ Approved for Public</span>
                  ) : (
                    <button
                      onClick={() => handleSave(true)}
                      disabled={saving}
                      className="rounded border border-amber-500/30 bg-amber-500/10 px-3 py-1 text-xs font-medium text-amber-400 transition-colors hover:bg-amber-500/20"
                    >
                      Approve & Publish Screenshot
                    </button>
                  )}
                </div>
                {selectedTicket.screenshotPrivateUrl && (
                  <div className="mt-2">
                    <a
                      href={selectedTicket.screenshotPrivateUrl}
                      target="_blank"
                      rel="noreferrer"
                      className="text-azure text-xs underline"
                    >
                      View Full Attached Screenshot
                    </a>
                  </div>
                )}
              </div>
            )}

            {/* Triage controls */}
            <div className="border-hairline bg-surface space-y-4 rounded-lg border p-4">
              <h3 className="text-text-primary text-xs font-semibold tracking-wider uppercase">
                Triage & Status Transitions
              </h3>

              <div className="grid gap-4 sm:grid-cols-3">
                <div>
                  <label htmlFor="triage-status-select" className="text-text-muted mb-1 block text-xs">
                    Status
                  </label>
                  <select
                    id="triage-status-select"
                    value={status}
                    onChange={(e) => setStatus(e.target.value)}
                    className="border-hairline bg-canvas text-text-primary focus:border-azure w-full rounded border px-3 py-1.5 text-xs focus:outline-none"
                  >
                    <option value="open">Open</option>
                    <option value="triaged">Triaged</option>
                    <option value="planned">Planned</option>
                    <option value="in_progress">In Progress</option>
                    <option value="shipped">Shipped</option>
                    <option value="closed">Closed</option>
                    <option value="duplicate">Duplicate</option>
                    <option value="wont_fix">Won&apos;t Fix</option>
                  </select>
                </div>

                <div>
                  <label htmlFor="triage-severity-select" className="text-text-muted mb-1 block text-xs">
                    Severity
                  </label>
                  <select
                    id="triage-severity-select"
                    value={severity}
                    onChange={(e) => setSeverity(e.target.value)}
                    className="border-hairline bg-canvas text-text-primary focus:border-azure w-full rounded border px-3 py-1.5 text-xs focus:outline-none"
                  >
                    <option value="">None</option>
                    <option value="crash">Crash</option>
                    <option value="blocks_billing">Blocks Billing</option>
                    <option value="wrong_output">Wrong Output</option>
                    <option value="cosmetic">Cosmetic</option>
                  </select>
                </div>

                <div>
                  <label htmlFor="triage-release-input" className="text-text-muted mb-1 block text-xs">
                    Fixed in release
                  </label>
                  <select
                    id="triage-release-input"
                    value={resolvedReleaseId}
                    onChange={(e) => setResolvedReleaseId(e.target.value)}
                    className="bg-canvas w-full rounded border p-2"
                  >
                    <option value="">No release linked</option>
                    {resolvedReleaseId && !releases.some((r) => r.id === resolvedReleaseId) && (
                      <option value={resolvedReleaseId}>Current release</option>
                    )}
                    {releases.map((r) => (
                      <option key={r.id} value={r.id}>
                        v{r.version} ({r.channel})
                      </option>
                    ))}
                  </select>
                </div>
              </div>

              <div>
                <label htmlFor="triage-response-input" className="text-text-muted mb-1 block text-xs">
                  Official Team Response (Markdown)
                </label>
                <textarea
                  id="triage-response-input"
                  rows={3}
                  value={adminResponse}
                  onChange={(e) => setAdminResponse(e.target.value)}
                  placeholder="Official Ceybyte team comment displayed on the public ticket detail..."
                  className="border-hairline bg-canvas text-text-primary focus:border-azure w-full rounded border p-2.5 text-xs focus:outline-none"
                />
              </div>

              <div className="border-hairline flex items-center justify-between border-t pt-3">
                <label className="text-text-primary flex cursor-pointer items-center gap-2 text-xs">
                  <input
                    type="checkbox"
                    disabled={["question", "listing_report"].includes(selectedTicket.type)}
                    checked={isPublic}
                    onChange={(e) => setIsPublic(e.target.checked)}
                    className="accent-azure h-4 w-4 rounded"
                  />
                  <span>Visible on Public Board</span>
                </label>

                <button
                  onClick={() => handleSave(false)}
                  disabled={saving}
                  className="border-azure/40 bg-azure/10 text-azure hover:bg-azure/20 inline-flex items-center gap-1.5 rounded-md border px-5 py-2 text-xs font-semibold transition-colors disabled:opacity-50"
                >
                  {saving ? "Saving..." : "Save Changes"}
                </button>
              </div>
            </div>
          </div>
        ) : (
          <div className="text-text-muted flex flex-1 items-center justify-center text-sm">
            Select a ticket from the left queue to view details and triage.
          </div>
        )}
      </div>
    </div>
  );
}
