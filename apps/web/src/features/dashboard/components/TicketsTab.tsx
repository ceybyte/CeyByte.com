"use client";

import { useEffect, useState } from "react";
import { FeedbackSubmitForm } from "@/features/feedback/components/FeedbackSubmitForm";
import { MessageSquare, Plus, Loader2 } from "lucide-react";
import type { DashboardTicket } from "../types";
import { fetchMyTickets } from "../api";

interface TicketsTabProps {
  locale: string;
  copy: {
    ticketsTitle: string;
  };
}

export function TicketsTab({ locale, copy }: TicketsTabProps) {
  const [tickets, setTickets] = useState<DashboardTicket[]>([]);
  const [loading, setLoading] = useState(true);

  const [failed, setFailed] = useState(false);
  const [revision, retry] = useState(0);
  const [writing, compose] = useState(false);
  const [query, search] = useState("");
  const [status, filter] = useState("");
  useEffect(() => {
    let active = true;
    if (writing) return;
    fetchMyTickets()
      .then((t) => {
        if (active) setTickets(t);
      })
      .catch(() => {
        if (active) setFailed(true);
      })
      .finally(() => {
        if (active) setLoading(false);
      });
    return () => {
      active = false;
    };
  }, [revision, writing]);
  if (writing)
    return (
      <FeedbackSubmitForm
        locale={locale}
        onReturn={() => {
          compose(false);
          search("");
          filter("");
          setLoading(true);
          setFailed(false);
        }}
      />
    );
  const filtered = tickets.filter(
    (t) =>
      (!status || t.status === status) &&
      [t.title, t.bodyMd, t.adminResponseMd, "CB-" + String(t.publicNumber).padStart(4, "0")]
        .join(" ")
        .toLowerCase()
        .includes(query.trim().toLowerCase()),
  );
  const getStatusBadge = (status: string) => {
    switch (status) {
      case "shipped":
        return "bg-emerald-500/10 text-emerald-400 border-emerald-500/20";
      case "planned":
      case "in_progress":
        return "bg-amber-500/10 text-amber-400 border-amber-500/20";
      case "closed":
      case "wont_fix":
      case "duplicate":
        return "bg-muted text-muted-foreground border-border";
      default:
        return "bg-cyan-500/10 text-cyan-400 border-cyan-500/20";
    }
  };

  return (
    <div className="w-full min-w-0 space-y-6">
      <div className="flex flex-col justify-between gap-4 sm:flex-row sm:items-center">
        <div>
          <h2 className="text-foreground text-xl font-bold tracking-tight">{copy.ticketsTitle}</h2>
          <p className="text-muted-foreground mt-1 text-xs">
            Bug reports, questions, and feature suggestions submitted by you.
          </p>
        </div>

        <button
          onClick={() => compose(true)}
          className="bg-secondary text-secondary-foreground hover:bg-secondary/80 border-border inline-flex shrink-0 items-center gap-2 rounded border px-4 py-2 text-xs font-medium transition"
        >
          <Plus className="h-3.5 w-3.5" />
          <span>Report a problem</span>
        </button>
      </div>

      {loading ? (
        <div className="text-muted-foreground flex items-center justify-center gap-2 p-12 text-center">
          <Loader2 className="h-4 w-4 animate-spin text-cyan-400" />
          <span className="text-xs">Loading tickets...</span>
        </div>
      ) : failed ? (
        <div role="alert">
          Couldn’t load your tickets.{" "}
          <button
            className="underline"
            onClick={() => {
              setLoading(true);
              setFailed(false);
              retry((n) => n + 1);
            }}
          >
            Try again
          </button>
        </div>
      ) : tickets.length === 0 ? (
        <div className="bg-card border-border rounded-lg border p-12 text-center">
          <MessageSquare className="text-muted-foreground/60 mx-auto mb-3 h-8 w-8" />
          <p className="text-foreground mb-1 text-sm font-medium">No tickets yet</p>
          <p className="text-muted-foreground mx-auto mb-5 max-w-sm text-xs">
            If you encounter an issue with billing, receipt printing, or Windows setup, let us know here.
          </p>
          <button className="text-azure-text min-h-11 underline" onClick={() => compose(true)}>
            Open your first ticket
          </button>
        </div>
      ) : (
        <div className="bg-card border-border divide-border divide-y overflow-hidden rounded-lg border">
          <div className="flex flex-wrap gap-3 p-4">
            <input
              className="bg-background min-h-11 min-w-0 flex-auto rounded border px-3"
              type="search"
              aria-label="Search tickets"
              placeholder="Search tickets"
              value={query}
              onChange={(e) => search(e.target.value)}
            />
            <select
              aria-label="Ticket status"
              className="bg-background min-h-11 rounded border px-3"
              value={status}
              onChange={(e) => filter(e.target.value)}
            >
              <option value="">All statuses</option>
              {Array.from(new Set(tickets.map((t) => t.status))).map((x) => (
                <option key={x} value={x}>
                  {x.replaceAll("_", " ")}
                </option>
              ))}
            </select>
          </div>
          {!filtered.length && <p className="p-4">No matching tickets</p>}
          {filtered.map((t) => {
            const formattedNum = `CB-${String(t.publicNumber).padStart(4, "0")}`;
            return (
              <div
                key={t.id}
                className="hover:bg-secondary/30 flex flex-col justify-between gap-3 p-4 transition sm:flex-row sm:items-center"
              >
                <div className="min-w-0 space-y-1 [overflow-wrap:anywhere]">
                  <div className="flex flex-wrap items-center gap-2">
                    <span className="font-mono text-xs font-semibold text-cyan-400">{formattedNum}</span>
                    <span className="text-muted-foreground bg-muted border-border rounded border px-1.5 py-0.5 font-mono text-[10px] tracking-wider uppercase">
                      {t.type}
                    </span>
                    <span
                      className={`rounded border px-1.5 py-0.5 font-mono text-[10px] tracking-wider uppercase ${getStatusBadge(t.status)}`}
                    >
                      {t.status.replace("_", " ")}
                    </span>
                  </div>
                  <h3 className="text-foreground text-sm font-medium">{t.title}</h3>
                  <details>
                    <summary className="cursor-pointer py-2 text-sm">View ticket</summary>
                    <p className="text-sm whitespace-pre-wrap">{t.bodyMd}</p>
                  </details>
                  {t.adminResponseMd && (
                    <p className="bg-muted mt-1.5 rounded p-3 text-sm whitespace-pre-wrap">
                      {t.adminResponseMd}
                    </p>
                  )}
                </div>

                <div className="text-muted-foreground flex shrink-0 items-center justify-between gap-1 text-xs sm:flex-col sm:items-end">
                  <span className="font-mono text-[11px]">
                    {new Date(t.createdAt).toLocaleDateString(locale === "en" ? "en-US" : locale)}
                  </span>
                  <span>{t.isPublic ? "Public" : "Private"}</span>
                </div>
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
}
