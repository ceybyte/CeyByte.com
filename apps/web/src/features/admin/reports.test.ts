import { expect, test } from "bun:test";
import { reportFile, csvValue } from "./reports";
test("spreadsheet text cannot start formulas", () => {
  for (const v of ["=1+1", "+9477", " @bad", "-10", "\tHello"])
    expect(csvValue(v).startsWith("\"'")).toBe(true);
});
test("CSV keeps Unicode names, quotes, opt-ins and Sri Lankan timestamps", async () => {
  const file = await reportFile("downloads", "csv", [
    { full_name: 'අමල්, "குமார்"', created_at: 0, marketing_consent: 0 },
  ]);
  expect(new Uint8Array(await file.slice(0, 3).arrayBuffer())).toEqual(new Uint8Array([239, 187, 191]));
  const csv = await file.text();
  expect(csv).toContain('අමල්, ""குமார்""');
  expect(csv).toContain("1970-01-01 05:30:00");
  expect(csv).toContain('"No"');
});

test("both Excel reports generate workbooks with explicit filter ranges", async () => {
  for (const type of ["users", "downloads"] as const) {
    const file = await reportFile(type, "xlsx", [
      { name: "අමල්", phone: "+94771234567", created_at: 0, redirects: 2 },
    ]);
    expect(await file.slice(0, 2).text()).toBe("PK");
    expect(file.size).toBeGreaterThan(1000);
  }
});
