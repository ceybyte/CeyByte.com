import { useEffect, useState } from "react";
import Link from "next/link";
import type { OverviewData } from "../api";

type Day = { time: number; accounts: number; personal: number; business: number; redirects: number };
type Activity = { series: Day[]; total: number };
const metrics = ["requests", "accounts", "redirects"] as const;
const names = { requests: "Requests", accounts: "New accounts", redirects: "Installer redirects" };
const date = (time: number) =>
  new Date(time).toLocaleDateString("en-GB", { timeZone: "Asia/Colombo", day: "numeric", month: "short" });
const number = (n: number) => n.toLocaleString("en-LK");
export function ActivityPanel({ data }: { data: OverviewData }) {
  const [report, set] = useState<Activity | null>();
  const [revision, retry] = useState(0);
  const [period, range] = useState(7);
  const [metric, select] = useState<(typeof metrics)[number]>("requests");
  const [focus, inspect] = useState<number | null>(null);
  useEffect(() => {
    const ctrl = new AbortController();
    fetch("/api/admin/activity", { cache: "no-store", signal: ctrl.signal })
      .then(async (r) => {
        if (!r.ok) throw Error();
        const json = await r.json();
        if (!ctrl.signal.aborted) set(json.data);
      })
      .catch(() => {
        if (!ctrl.signal.aborted) set(null);
      });
    return () => ctrl.abort();
  }, [revision, data]);
  if (report === undefined)
    return (
      <p className="py-12" role="status">
        Loading activity…
      </p>
    );
  if (!report)
    return (
      <p role="alert">
        Activity unavailable.{" "}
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
    );
  const days = report.series.slice(-period).map((d) => ({ ...d, requests: d.personal + d.business }));
  const sum = (key: keyof Day | "requests") => days.reduce((v, d) => v + d[key], 0);
  const highest = Math.max(1, ...days.map((d) => d[metric]));
  const current = days[focus ?? period - 1] ?? days[period - 1];
  const total = sum("requests"),
    business = sum("business");
  const pct = total ? Math.round((business / total) * 100) : 0;
  return (
    <>
      <div className="border-hairline grid grid-cols-2 gap-y-5 border-y py-5 lg:grid-cols-4">
        {(
          [
            ["Accounts", number(report.total), "users"],
            ["Registered shops", number(data.merchants), "merchants"],
            ["Districts on map", data.districtsCovered + " / 25", "merchants"],
            ["Redirects today", number(data.todayDownloads), "downloads"],
          ] as const
        ).map(([title, value, path]) => (
          <Link
            key={title}
            href={"/admin/" + path}
            className="group border-hairline px-2 first:border-0 sm:border-l sm:px-5"
          >
            <span className="text-muted group-hover:text-azure-text text-sm">{title}</span>
            <strong className="mt-1 block text-3xl tracking-tight tabular-nums">{value}</strong>
          </Link>
        ))}
      </div>
      <section className="grid min-w-0 gap-7 xl:grid-cols-[minmax(0,1fr)_16rem]">
        <div className="min-w-0">
          <div className="flex flex-wrap items-center justify-between gap-3">
            <h2 className="text-xl font-semibold">Activity</h2>
            <div className="bg-surface flex rounded-lg p-1">
              {[7, 30].map((n) => (
                <button
                  key={n}
                  aria-pressed={period === n}
                  onClick={() => {
                    range(n);
                    inspect(null);
                  }}
                  className="aria-pressed:bg-surface-elevated aria-pressed:text-azure-text rounded-md px-3 py-2 text-sm transition-colors"
                >
                  {n} days
                </button>
              ))}
            </div>
          </div>
          <div className="mt-3 grid grid-cols-3 gap-2">
            {metrics.map((k) => (
              <button
                key={k}
                className="border-hairline aria-pressed:border-azure aria-pressed:text-azure-text flex flex-col justify-between border-b-2 py-3 text-left"
                aria-pressed={metric === k}
                onClick={() => select(k)}
              >
                <span className="text-sm">{names[k]}</span>
                <strong className="text-2xl tabular-nums">{number(sum(k))}</strong>
              </button>
            ))}
          </div>
          <div className="text-muted mt-5 flex justify-between gap-2 text-xs">
            <span>
              {date(days[0]?.time ?? 0)} – {date(days[period - 1]?.time ?? 0)} · Sri Lanka
            </span>
            <span>Peak {number(Math.max(...days.map((d) => d[metric])))}</span>
          </div>
          <div
            key={metric + period}
            className="activity-plot border-hairline relative mt-3 flex h-44 border-b"
            onMouseLeave={() => inspect(null)}
          >
            {days.map((d, i) => (
              <button
                key={d.time}
                type="button"
                aria-label={date(d.time) + ", " + names[metric] + ": " + d[metric]}
                className="hover:bg-surface-elevated relative flex flex-1 items-end justify-center"
                onFocus={() => inspect(i)}
                onMouseEnter={() => inspect(i)}
                onClick={() => inspect(i)}
              >
                {period === 7 && d[metric] > 0 && (
                  <span
                    className="absolute bottom-2 z-10 text-xs font-semibold tabular-nums"
                    style={{ bottom: "calc(" + (d[metric] / highest) * 85 + "% + 4px)" }}
                  >
                    {number(d[metric])}
                  </span>
                )}
                <span
                  className="activity-bar"
                  style={{
                    height: (d[metric] / highest) * (period === 7 ? 85 : 100) + "%",
                    animationDelay: i * 8 + "ms",
                    opacity: focus === null || focus === i ? 1 : 0.42,
                  }}
                />
              </button>
            ))}
            {!sum(metric) && (
              <p className="text-muted pointer-events-none absolute inset-0 grid place-items-center text-sm">
                No {names[metric].toLowerCase()} in this period
              </p>
            )}
          </div>
          <div
            className={
              period === 7
                ? "text-muted mt-2 grid grid-cols-7 text-center text-xs"
                : "text-muted mt-2 flex justify-between text-xs"
            }
          >
            {days
              .filter((_, i) => period === 7 || [0, 7, 14, 21, 29].includes(i))
              .map((d) => (
                <span key={d.time}>{period === 7 ? date(d.time).split(" ")[0] : date(d.time)}</span>
              ))}
          </div>
          <p className="mt-4 text-sm tabular-nums" aria-live="polite">
            {current && (
              <>
                <strong>{date(current.time)}</strong>　{number(current[metric])} {names[metric].toLowerCase()}
                {metric === "requests" &&
                  " (" + current.business + " business, " + current.personal + " personal)"}
              </>
            )}
          </p>
          <p className="text-muted mt-1 text-xs">
            Today is still in progress. Redirects include retries and don’t confirm installation.
          </p>
        </div>
        <div className="border-hairline border-t pt-5 xl:border-t-0 xl:border-l xl:pt-2 xl:pl-7">
          <h2 className="text-lg font-semibold">Request mix</h2>
          <p className="text-muted text-sm">Last {period} days</p>
          <div className="my-5 flex flex-wrap items-center gap-5 xl:flex-col">
            <div className="relative size-36 shrink-0">
              <svg viewBox="0 0 120 120" aria-hidden="true" className="-rotate-90">
                <circle
                  cx="60"
                  cy="60"
                  r="50"
                  fill="none"
                  stroke={total ? "var(--chart-personal)" : "var(--hairline)"}
                  strokeWidth="12"
                />
                <circle
                  cx="60"
                  cy="60"
                  r="50"
                  strokeWidth="12"
                  pathLength="100"
                  strokeDasharray="100"
                  strokeDashoffset={100 - pct}
                  stroke="var(--azure)"
                  fill="none"
                  className="duration-500 motion-safe:transition-[stroke-dashoffset]"
                />
              </svg>
              <div className="absolute inset-0 grid content-center text-center">
                <strong className="text-2xl">{number(total)}</strong>
                <span className="text-muted text-sm">requests</span>
              </div>
            </div>
            <dl className="grow space-y-3 text-sm xl:w-full">
              {(["business", "personal"] as const).map((k) => (
                <div key={k} className="flex justify-between gap-3">
                  <dt className="capitalize">
                    <span
                      className="mr-2 inline-block size-2.5 rounded-sm"
                      style={{ background: k === "business" ? "var(--azure)" : "var(--chart-personal)" }}
                    />
                    {k}
                  </dt>
                  <dd className="tabular-nums">
                    {number(sum(k))} {total ? "(" + (k === "business" ? pct : 100 - pct) + "%)" : ""}
                  </dd>
                </div>
              ))}
            </dl>
          </div>
          <Link href="/admin/downloads" className="text-azure-text text-sm underline underline-offset-4">
            View download records
          </Link>
        </div>
      </section>
    </>
  );
}
