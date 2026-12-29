import { useEffect, useState } from "react";
import Link from "next/link";
import {
  BookOpen,
  Users,
  Download,
  Store,
  MapPinned,
  Tags,
  CheckCheck,
  Inbox,
  ReceiptText,
  MessagesSquare,
  Database,
  Activity,
  Rows3,
  ExternalLink,
  HeartHandshake,
} from "lucide-react";
import { SRI_LANKA_DISTRICTS } from "@/components/map/district-constants";
import type { OverviewData } from "../api";
import styles from "./overview-insights.module.css";

const blue = "var(--azure)",
  violet = "var(--chart-personal)",
  mint = "var(--insight-mint)";
const num = (n: number) => n.toLocaleString("en-LK");
const money = (cents: number) => "Rs. " + (cents / 100).toLocaleString("en-LK", { maximumFractionDigits: 2 });
const nameOf = (id: string) => id.replaceAll("-", " ").replace(/\b\w/g, (c) => c.toUpperCase());
function Split({ values, scale }: { values: number[]; scale?: number }) {
  const total = scale ?? values.reduce((a, b) => a + b, 0);
  return (
    <div className={styles.track} aria-hidden>
      {values.map((v, i) => (
        <span
          key={i}
          style={{ width: total ? (v / total) * 100 + "%" : 0, background: [blue, violet, mint][i] }}
        />
      ))}
    </div>
  );
}
function Review({ data }: { data: OverviewData }) {
  const total = data.pendingSlips + data.openTickets;
  const Icon = total ? Inbox : CheckCheck;
  return (
    <section>
      <h2>Needs review</h2>
      <div className="mb-4 flex items-center gap-3">
        <Icon className={total ? "text-azure-text" : styles.clear} size={30} />
        <strong className="text-xl">
          {total ? num(total) + (total === 1 ? " item waiting" : " items waiting") : "All caught up"}
        </strong>
      </div>
      <Split values={[data.pendingSlips, data.openTickets]} />
      <div className="divide-hairline mt-2 divide-y">
        {(
          [
            ["Donation slips", data.pendingSlips, "donations", ReceiptText],
            ["Open and triaged tickets", data.openTickets, "feedback", MessagesSquare],
          ] as const
        ).map(([label, n, path, Symbol], i) => (
          <Link key={label} href={"/admin/" + path} className={styles.row}>
            <Symbol size={18} style={{ color: i ? violet : "var(--azure-text)" }} />
            {label}
            <strong className="ml-auto text-xl">{num(n)}</strong>
          </Link>
        ))}
      </div>
    </section>
  );
}
type Summary = {
  daily: number[];
  start: number;
  count: number;
  counts: { planned: number; in_progress: number; shipped: number };
};
export function Community({ summary }: { summary: Summary }) {
  const { daily, start, count, counts } = summary;
  const [day, show] = useState<number | null>(null);
  const amount = daily.reduce((a, b) => a + b, 0);
  const peak = Math.max(...daily, 1);
  const month = new Date(start).toLocaleString("en-GB", { timeZone: "UTC", month: "short" });
  const activeDay = day ?? daily.length - 1;
  const stages = [counts.planned, counts.in_progress, counts.shipped];
  return (
    <>
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div>
          <div className="text-muted flex items-center gap-2 text-sm">
            <HeartHandshake size={17} />
            Approved this month
          </div>
          <strong className="text-2xl">{money(amount)}</strong>
          <div className="text-muted mt-1 text-xs" aria-live="polite">
            {day === null
              ? num(count) + (count === 1 ? " donation" : " donations") + " in " + month + " (UTC)"
              : day + 1 + " " + month + " · " + money(daily[day] ?? 0)}
          </div>
        </div>
        <div className={styles.spark} onMouseLeave={() => show(null)}>
          {count > 0 && (
            <input
              type="range"
              min={0}
              max={daily.length - 1}
              value={activeDay}
              aria-label="Approved donations by submission day"
              aria-valuetext={activeDay + 1 + " " + month + ", " + money(daily[activeDay] ?? 0)}
              onFocus={() => show(activeDay)}
              onBlur={() => show(null)}
              onPointerMove={(e) => {
                if (e.pointerType !== "mouse") return;
                const bounds = e.currentTarget.getBoundingClientRect();
                show(
                  Math.max(
                    0,
                    Math.min(
                      daily.length - 1,
                      Math.floor(((e.clientX - bounds.left) / bounds.width) * daily.length),
                    ),
                  ),
                );
              }}
              onChange={(e) => show(Number(e.target.value))}
            />
          )}
          {daily.map((v, i) => (
            <span
              key={i}
              aria-hidden="true"
              data-active={day === i}
              style={{ height: (v / peak) * 100 + "%", background: v ? mint : "var(--hairline)" }}
            />
          ))}
        </div>
      </div>
      <div className="mt-5 mb-2 flex items-center justify-between">
        <h3 className="text-sm font-medium">Public roadmap</h3>
        <Link href="/en/feedback" className="text-azure-text text-sm hover:underline">
          View tickets
        </Link>
      </div>
      <Split values={stages} />
      <dl className="mt-3 grid grid-cols-3 gap-2">
        {["Planned", "In progress", "Shipped"].map((label, i) => (
          <div key={label}>
            <dt className="text-muted text-sm">
              <i className={styles.key} style={{ background: [blue, violet, mint][i] }} />
              {label}
            </dt>
            <dd className="text-xl font-semibold">{num(stages[i] ?? 0)}</dd>
          </div>
        ))}
      </dl>
    </>
  );
}
function CommunityPanel() {
  const [summary, set] = useState<Summary | null>();
  const [revision, retry] = useState(0);
  useEffect(() => {
    const ctrl = new AbortController();
    fetch("/api/admin/community", { cache: "no-store", signal: ctrl.signal })
      .then(async (r) => {
        if (!r.ok) throw Error();
        const { data } = await r.json();
        if (!ctrl.signal.aborted) set(data);
      })
      .catch(() => {
        if (!ctrl.signal.aborted) set(null);
      });
    return () => ctrl.abort();
  }, [revision]);
  return (
    <section>
      <h2>Community</h2>
      {summary ? (
        <Community summary={summary} />
      ) : summary === null ? (
        <p role="alert">
          Community totals unavailable.{" "}
          <button
            className="underline"
            onClick={() => {
              set(undefined);
              retry((v) => v + 1);
            }}
          >
            Retry
          </button>
        </p>
      ) : (
        <p role="status">Loading community totals…</p>
      )}
    </section>
  );
}
export function districtTotals(rows: NonNullable<OverviewData["requests"]>) {
  const groups = new Map<string, { id: string; business: number; personal: number; total: number }>();
  for (const r of rows) {
    const d = groups.get(r.district) ?? { id: r.district, business: 0, personal: 0, total: 0 };
    if (r.kind === "business") d.business += r.total;
    else d.personal += r.total;
    d.total += r.total;
    groups.set(r.district, d);
  }
  return Array.from(groups.values()).sort((a, b) => b.total - a.total || a.id.localeCompare(b.id));
}
function Requests({ rows }: { rows: NonNullable<OverviewData["requests"]> }) {
  const districts = districtTotals(rows);
  const [selected, choose] = useState("");
  const picked = districts.find((d) => d.id === selected);
  const total = districts.reduce((n, d) => n + d.total, 0);
  const business = districts.reduce((n, d) => n + d.business, 0);
  const opted = rows.reduce((n, d) => n + d.opted, 0);
  const max = districts[0]?.total ?? 1;
  return (
    <section className={styles.section}>
      <div className="flex flex-wrap items-baseline justify-between gap-2">
        <h2>Download requests today</h2>
        <span className="text-muted text-sm">Sri Lanka time</span>
      </div>
      <div className={styles.geography}>
        <div>
          <strong className="text-4xl tracking-tight">{num(total)}</strong>
          <p className="text-muted mb-5 text-sm">{districts.length} of 25 districts</p>
          <Split values={[business, total - business]} />
          <dl className="mt-3 space-y-2 text-sm">
            {(
              [
                ["Business", business, blue],
                ["Personal", total - business, violet],
              ] as const
            ).map(([label, n, color]) => (
              <div key={label} className="flex justify-between">
                <dt>
                  <i className={styles.key} style={{ background: color }} />
                  {label}
                </dt>
                <dd>{num(n)}</dd>
              </div>
            ))}
          </dl>
          <div className="border-hairline mt-5 border-t pt-4">
            <div className="mb-2 flex items-center justify-between gap-2 text-sm">
              Marketing opt-ins
              <strong>
                {num(opted)} of {num(total)}
              </strong>
            </div>
            <Split values={[0, 0, opted]} scale={total} />
          </div>
        </div>
        <div className={styles.matrix} role="group" aria-label="Filter requests by district">
          {SRI_LANKA_DISTRICTS.map(({ id, code }) => {
            const n = districts.find((d) => d.id === id)?.total ?? 0;
            const label = nameOf(id) + " (" + num(n) + ")";
            return (
              <button
                key={id}
                aria-label={label}
                title={label}
                disabled={!n}
                aria-pressed={picked?.id === id}
                onClick={() => choose(selected === id ? "" : id)}
                style={
                  n
                    ? {
                        background:
                          "color-mix(in srgb,var(--azure) " + (12 + (n / max) * 26) + "%,var(--surface))",
                      }
                    : undefined
                }
              >
                {code}
              </button>
            );
          })}
        </div>
        <div className="min-w-0">
          <div className="mb-2 flex items-center justify-between">
            <h3 className="font-medium">Requests by district</h3>
            {picked && (
              <button className="text-azure-text text-sm" onClick={() => choose("")}>
                Show all
              </button>
            )}
          </div>
          <div className={styles.ranks} aria-live="polite">
            {!total ? (
              <p className="text-muted text-sm">No requests yet today.</p>
            ) : (
              (picked ? [picked] : districts).map((d) => (
                <button
                  key={d.id}
                  aria-pressed={picked?.id === d.id}
                  className="w-full py-2 text-left"
                  onClick={() => choose(picked ? "" : d.id)}
                >
                  <span className="mb-2 flex justify-between gap-2 text-sm">
                    {nameOf(d.id)}
                    <strong>{num(d.total)}</strong>
                  </span>
                  <Split values={[d.business, d.personal]} scale={max} />
                  <span className="text-muted text-xs">
                    {num(d.business)} business, {num(d.personal)} personal
                  </span>
                </button>
              ))
            )}
          </div>
        </div>
      </div>
    </section>
  );
}
const links = [
  ["User directory", "/admin/users", Users],
  ["Download records", "/admin/downloads", Download],
  ["Manage shops", "/admin/merchants", Store],
  ["Review releases", "/admin/releases", Tags],
  ["Edit help articles", "/admin/docs", BookOpen],
  ["Public roadmap", "/en/feedback", MapPinned],
] as const;
export function OverviewInsights({ data }: { data: OverviewData }) {
  return (
    <div className={styles.insights}>
      <div className={styles.pair}>
        <Review data={data} />
        <CommunityPanel />
      </div>
      <Requests rows={data.requests ?? []} />
      <nav aria-label="Quick links" className={styles.shortcuts}>
        {links.map(([label, href, Icon]) => (
          <Link key={href} href={href}>
            <Icon size={18} />
            {label}
          </Link>
        ))}
      </nav>
    </div>
  );
}
export function ResourceUsage({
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
  const ratio = bytes / 500000000;
  const warn = ratio >= 0.8;
  return (
    <section className={styles.resources}>
      <div className="flex flex-wrap items-baseline justify-between gap-2">
        <h2>Cloudflare resources</h2>
        <a
          className="text-azure-text inline-flex items-center gap-2 text-sm hover:underline"
          href="https://dash.cloudflare.com/"
          target="_blank"
          rel="noopener noreferrer"
        >
          View account usage in Cloudflare <ExternalLink size={14} />
        </a>
      </div>
      <div className={styles.meters}>
        <div className="flex items-center gap-4">
          <svg width="92" height="92" className="shrink-0" viewBox="0 0 100 100" aria-hidden>
            <circle cx="50" cy="50" r="41" fill="none" stroke="var(--hairline)" strokeWidth="8" />
            <circle
              className={styles.arc}
              cx="50"
              cy="50"
              r="41"
              fill="none"
              stroke={warn ? "var(--warning-text)" : blue}
              strokeWidth="8"
              transform="rotate(-90 50 50)"
              strokeDasharray="100"
              pathLength="100"
              strokeDashoffset={100 - Math.min(100, ratio * 100)}
            />
            <text x="50" y="55" fontSize="16" fontWeight="600" textAnchor="middle" fill="currentColor">
              {ratio > 0 && ratio < 0.001 ? "<0.1" : (ratio * 100).toFixed(1)}%
            </text>
          </svg>
          <div>
            <h3 className="text-muted flex items-center gap-2 text-sm">
              <Database size={16} />
              D1 storage
            </h3>
            <strong className="block text-xl">{(bytes / 1e6).toFixed(2)} MB</strong>
            <p className="text-muted text-xs">of 500 MB</p>
          </div>
        </div>
        {(
          [
            ["Form attempts this UTC hour", attempts, Activity],
            ["Rows read by this check", rowsRead, Rows3],
          ] as const
        ).map(([label, n, Icon]) => (
          <div key={label}>
            <Icon size={20} className="text-azure-text" />
            <strong key={n} className={styles.number}>
              {num(n)}
            </strong>
            <p className="text-muted text-sm">{label}</p>
          </div>
        ))}
      </div>
      {warn && (
        <p role="alert" className="text-sm font-medium">
          Storage is at least 80% full. Review database growth before the next release.
        </p>
      )}
      <p className="text-muted mt-4 text-xs">
        Checked at {new Date(measuredAt).toLocaleTimeString()}. This database only. See Cloudflare for daily
        quotas, Worker CPU, KV and R2.
      </p>
    </section>
  );
}
