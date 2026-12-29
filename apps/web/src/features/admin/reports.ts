import type { Row } from "write-excel-file/browser";

export type Report = "users" | "downloads";
export type Format = "csv" | "xlsx";
type RecordData = Record<string, string | number | boolean | null>;
type Column = readonly [string, string, number];
const columns: Record<Report, Column[]> = {
  users: [
    ["name", "Name", 28],
    ["email", "Email", 38],
    ["role", "Role", 16],
    ["emailVerified", "Email verified", 20],
    ["banned", "Banned", 15],
    ["locale", "Language", 15],
    ["createdAt", "Registered (SLST)", 26],
    ["updatedAt", "Updated (SLST)", 26],
    ["id", "Account ID", 42],
  ],
  downloads: [
    ["created_at", "Requested (SLST)", 26],
    ["kind", "Use", 17],
    ["full_name", "Full name", 29],
    ["email", "Account email", 38],
    ["phone", "Phone", 20],
    ["marketing_consent", "Marketing opt-in", 23],
    ["shop_name", "Shop", 31],
    ["category", "Category", 23],
    ["district", "District", 19],
    ["city", "Town", 22],
    ["preferred_locale", "Language", 16],
    ["version", "Requested version", 24],
    ["redirects", "Redirects", 16],
    ["versions", "Redirect versions", 28],
    ["last_start", "Last redirect (SLST)", 27],
    ["terms_version", "Terms version", 20],
    ["user_id", "Account ID", 42],
    ["id", "Request ID", 42],
  ],
};
function localTime(value: string | number) {
  const time = new Date(value).getTime() + 330 * 60000;
  return new Date(time).toISOString().slice(0, 19).replace("T", " ");
}
function cell(record: RecordData, key: string) {
  const v = record[key];
  if (v == null) return "";
  if (typeof v === "boolean" || key === "marketing_consent") return v ? "Yes" : "No";
  if (["created_at", "createdAt", "updatedAt", "last_start"].includes(key)) return localTime(v);
  if (key === "redirects") return Number(v);
  return String(v).replace(/[\x00-\x08\x0B\x0C\x0E-\x1F]/g, "");
}
export function csvValue(value: string | number) {
  const s = String(value);
  const safe = /^[\s\u200B]*[=+@\-＝＋＠－]|^[\t\r\n]/u.test(s) ? "'" + s : s;
  return '"' + safe.replaceAll('"', '""') + '"';
}
export async function reportFile(type: Report, format: Format, items: RecordData[]) {
  const fields = columns[type];
  const labels = fields.map(([, label]) => label);
  if (format === "csv") {
    const rows = [labels, ...items.map((r) => fields.map(([key]) => cell(r, key)))];
    return new Blob(["\uFEFF", rows.map((r) => r.map(csvValue).join(",")).join("\r\n"), "\r\n"], {
      type: "text/csv;charset=utf-8",
    });
  }
  const { default: write } = await import("write-excel-file/browser");
  // XLSX requires literal RGB values and cannot resolve CSS variables.
  // eslint-disable-next-line no-restricted-syntax
  const ink = { header: "#103752", paper: "#FFFFFF", stripe: "#EDF6FC" };
  const rows: Row[] = [
    labels.map((value) => ({ value, fontWeight: "bold", backgroundColor: ink.header, color: ink.paper })),
  ];
  items.forEach((r, i) =>
    rows.push(
      fields.map(([key]) => {
        const value = cell(r, key);
        const backgroundColor = i % 2 ? ink.stripe : ink.paper;
        if (value && ["created_at", "createdAt", "updatedAt", "last_start"].includes(key)) {
          // Excel serial dates have no time zone. Store Sri Lankan wall time.
          return {
            value: Date.parse(value + "Z") / 86400000 + 25569,
            type: Number,
            format: "yyyy-mm-dd hh:mm:ss",
            backgroundColor,
          };
        }
        if (typeof value === "number") return { value, type: Number, backgroundColor };
        return { type: String, value, backgroundColor };
      }),
    ),
  );
  return write(rows, {
    sheet: type === "users" ? "Users" : "Download requests",
    autoFilter: { from: { row: 1, column: 1 }, to: { row: rows.length, column: fields.length } },
    stickyRowsCount: 1,
    stickyColumnsCount: 1,
    showGridLines: false,
    orientation: "landscape",
    columns: fields.map(([, , width]) => ({ width })),
  }).toBlob();
}

export async function exportRecords(
  type: Report,
  format: Format,
  filters: Record<string, string>,
  progress: (count: number) => void,
) {
  const query = new URLSearchParams({ ...filters, export: format });
  const rows: RecordData[] = [];
  const ids = new Set<string>();
  for (;;) {
    query.set("offset", String(rows.length));
    const res = await fetch("/api/admin/" + type + "?" + query, { cache: "no-store" });
    if (!res.ok) throw Error("Export failed. Check your connection and admin session.");
    const { data } = await res.json();
    if (!Array.isArray(data?.items) || !data.until) throw Error("Export unavailable. Refresh and retry.");
    query.set("until", String(data.until));
    for (const item of data.items) {
      if (ids.has(item.id)) throw Error("Records changed. Retry the export.");
      ids.add(item.id);
      rows.push(item);
    }
    progress(rows.length);
    if (data.items.length < 250) break;
  }
  if (!rows.length) throw Error("No matching records.");
  const url = URL.createObjectURL(await reportFile(type, format, rows));
  const link = document.createElement("a");
  link.href = url;
  link.download = "CB-POS-" + type + "-" + localTime(Date.now()).slice(0, 10) + "." + format;
  document.body.appendChild(link);
  link.click();
  link.remove();
  setTimeout(() => URL.revokeObjectURL(url), 60000);
  return rows.length;
}
