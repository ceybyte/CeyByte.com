import { expect, test } from "bun:test";
import React from "react";
import { renderToStaticMarkup } from "react-dom/server";
import { Community, districtTotals, ResourceUsage } from "./components/overview-insights";
test("district bars combine both uses and rank the busiest district first", () => {
  expect(
    districtTotals([
      { district: "kurunegala", kind: "personal", total: 1, opted: 1 },
      { district: "anuradhapura", kind: "personal", total: 1, opted: 1 },
      { district: "anuradhapura", kind: "business", total: 3, opted: 1 },
    ]),
  ).toEqual([
    { id: "anuradhapura", personal: 1, business: 3, total: 4 },
    { id: "kurunegala", personal: 1, business: 0, total: 1 },
  ]);
});
test("empty community data and small storage values remain readable", () => {
  const html = renderToStaticMarkup(
    <Community
      summary={{ daily: [0, 0], count: 0, start: 0, counts: { planned: 0, in_progress: 0, shipped: 0 } }}
    />,
  );
  expect(html).toContain("Rs. 0");
  expect(html).not.toContain("NaN");
  const meter = (bytes: number) =>
    renderToStaticMarkup(<ResourceUsage bytes={bytes} attempts={0} rowsRead={1} measuredAt={0} />);
  expect(meter(2020000)).toContain("0.4%");
  expect(meter(2020000)).not.toContain('role="alert"');
  expect(meter(400000000)).toContain('role="alert"');
});
