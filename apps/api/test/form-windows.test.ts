import { env } from "cloudflare:test";
import { expect, it } from "vitest";
import { takeSlot } from "../src/lib/ratelimit";
it("enforces the shared hourly cap under concurrency and resets on the next hour", async () => {
  const attempts = await Promise.all(Array.from({ length: 12 }, () => takeSlot(env.DB, 10, "test", 10)));
  expect(attempts.filter(Boolean)).toHaveLength(10);
  expect(await takeSlot(env.DB, 11, "test", 10)).toBe(true);
  expect(await takeSlot(env.DB, 10, "other", 10)).toBe(true);
});
