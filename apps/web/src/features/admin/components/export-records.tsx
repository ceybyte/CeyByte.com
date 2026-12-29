import { useState } from "react";
import { Download } from "lucide-react";
import { toast } from "sonner";
import { exportRecords, type Report, type Format } from "../reports";
export function ExportRecords({
  type,
  filters,
  count,
}: {
  type: Report;
  filters: Record<string, string>;
  count: number;
}) {
  const [busy, update] = useState<number | null>(null);
  async function start(format: Format) {
    update(0);
    try {
      const n = await exportRecords(type, format, filters, update);
      toast.success(n.toLocaleString() + " " + type + " prepared");
    } catch (e) {
      toast.error(e instanceof Error ? e.message : "Export failed. Please retry.");
    } finally {
      update(null);
    }
  }
  return (
    <div className="flex flex-wrap items-center gap-2 text-sm">
      <span role="status" className="text-muted mr-1">
        {busy === null
          ? "Export matching rows (" + count.toLocaleString() + ")"
          : "Preparing " + busy.toLocaleString() + " rows…"}
      </span>
      {(["xlsx", "csv"] as const).map((f) => (
        <button
          key={f}
          type="button"
          disabled={!count || busy !== null}
          onClick={() => start(f)}
          className="border-hairline hover:bg-surface-elevated flex min-h-11 items-center gap-2 rounded-lg border px-3 disabled:opacity-50"
        >
          <Download size={15} />
          {f === "xlsx" ? "Excel" : "CSV"}
        </button>
      ))}
    </div>
  );
}
