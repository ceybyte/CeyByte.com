"use client";
import { ExportRecords } from "@/features/admin/components/export-records";
import { useEffect, useState } from "react";
type Entry = {
  id: string;
  email: string | null;
  full_name: string;
  phone: string;
  district: string;
  city: string | null;
  category: string | null;
  shop_name: string | null;
  kind: string;
  version: string | null;
  versions: string | null;
  last_start: number | null;
  marketing_consent: number;
  created_at: number;
};
type Result = {
  summary: { accounts: number; requests: number; redirects: number; opted: number };
  items: Entry[];
};
const date = (time: number) =>
  new Date(time).toLocaleString("en-LK", {
    timeZone: "Asia/Colombo",
    dateStyle: "medium",
    timeStyle: "short",
  });
export default function Downloads() {
  const [page, move] = useState(0);
  const [term, search] = useState("");
  const [kind, choose] = useState("");
  const [days, period] = useState("30");
  const [revision, retry] = useState(0);
  const [result, set] = useState<Result | null>();
  useEffect(() => {
    const abort = new AbortController();
    const timer = setTimeout(async () => {
      try {
        const query = new URLSearchParams({ page: String(page), kind, days, q: term });
        const response = await fetch("/api/admin/downloads?" + query, {
          signal: abort.signal,
          cache: "no-store",
        });
        if (!response.ok) throw Error();
        const json = await response.json();
        if (!abort.signal.aborted) set(json.data);
      } catch {
        if (!abort.signal.aborted) set(null);
      }
    }, 200);
    return () => {
      clearTimeout(timer);
      abort.abort();
    };
  }, [term, kind, page, days, revision]);
  function reset() {
    move(0);
    set(undefined);
  }
  return (
    <div data-ph-no-capture="true" className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <h1 className="text-2xl font-bold">Downloads</h1>
        <ExportRecords
          type="downloads"
          filters={{ q: term, days, kind }}
          count={result?.summary.requests ?? 0}
        />
      </div>
      <p className="text-muted max-w-3xl text-sm">
        Filter requests by submission date. Redirects include retries for these requests. They don’t confirm a
        completed install. Older requests without an account remain unlinked.
      </p>
      <div className="flex flex-wrap gap-3 [&>*]:min-h-11 [&>*]:rounded-lg [&>*]:border [&>*]:px-3">
        <input
          aria-label="Find downloads"
          type="search"
          value={term}
          className="bg-surface min-w-0 flex-auto"
          placeholder="Search email, phone, shop, district or version"
          onChange={(e) => {
            reset();
            search(e.target.value);
          }}
        />
        <select
          aria-label="Use"
          className="bg-surface"
          value={kind}
          onChange={(e) => {
            reset();
            choose(e.target.value);
          }}
        >
          <option value="">All uses</option>
          <option value="personal">Personal</option>
          <option value="business">Business</option>
        </select>
        <select
          aria-label="Period"
          className="bg-surface"
          value={days}
          onChange={(e) => {
            reset();
            period(e.target.value);
          }}
        >
          <option value="7">Past 7 days</option>
          <option value="30">Past 30 days</option>
          <option value="0">All time</option>
        </select>
      </div>
      {result === undefined ? (
        <p role="status">Loading downloads…</p>
      ) : result === null ? (
        <p role="alert">
          Couldn’t load downloads.{" "}
          <button
            className="underline"
            onClick={() => {
              set(undefined);
              retry((n) => n + 1);
            }}
          >
            Retry
          </button>
        </p>
      ) : (
        <>
          <dl className="border-hairline grid grid-cols-2 gap-5 border-y py-5 lg:grid-cols-4">
            {Object.entries({
              Requests: result.summary.requests,
              "Unique accounts": result.summary.accounts,
              "Installer redirects": result.summary.redirects,
              "Opt-in submissions": result.summary.opted,
            }).map(([name, value]) => (
              <div key={name}>
                <dt className="text-muted text-sm">{name}</dt>
                <dd className="text-2xl font-semibold tabular-nums">{value}</dd>
              </div>
            ))}
          </dl>
          {!result.items.length && <p>No matching requests.</p>}
          <ul className="divide-border divide-y">
            {result.items.map((row) => (
              <li
                key={row.id}
                className="grid gap-3 py-5 text-sm [overflow-wrap:anywhere] md:grid-cols-[1.25fr_1fr_1fr]"
              >
                <div>
                  <strong>{row.full_name}</strong>
                  <p>{row.email ?? "Unlinked"}</p>
                  <p>{row.phone}</p>
                </div>
                <div>
                  <strong>{row.shop_name || row.kind}</strong>
                  <p>{[row.category, row.city, row.district].filter(Boolean).join(", ")}</p>
                  <p className="text-muted">
                    {row.marketing_consent ? "Opted in at submission" : "No marketing consent"}
                  </p>
                </div>
                <div>
                  <p>{date(row.created_at)} (LK)</p>
                  <p>Requested {row.version || "unknown version"}</p>
                  <p className="text-muted">
                    {row.last_start
                      ? "Sent to " + row.versions + " · " + date(row.last_start)
                      : "No recorded redirect"}
                  </p>
                </div>
              </li>
            ))}
          </ul>
          <div className="flex items-center gap-4">
            {["Previous", "Next"].map((label, i) => (
              <button
                className="min-h-11 rounded border px-4 disabled:opacity-40"
                key={label}
                disabled={i ? (page + 1) * 25 >= result.summary.requests : !page}
                onClick={() => {
                  set(undefined);
                  move(page + (i ? 1 : -1));
                }}
              >
                {label}
              </button>
            ))}
            <span>Page {page + 1}</span>
          </div>
        </>
      )}
    </div>
  );
}
