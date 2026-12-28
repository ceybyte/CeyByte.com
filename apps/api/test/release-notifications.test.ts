import { env } from "cloudflare:test";
import { afterEach, it, expect, vi } from "vitest";
import { alertReleaseFailure, notifyReporter } from "../src/lib/release-notifications";

afterEach(() => vi.unstubAllGlobals());
it("only dispatches configured alerts for actionable failures", async () => {
  const mock = vi.fn(async () => new Response(null, { status: 202 }));
  vi.stubGlobal("fetch", mock);
  const config = { ...env, RESEND_API_KEY: "fake", RELEASE_ALERT_EMAIL: "ops@example.com" };
  await alertReleaseFailure(config, { synced: false, reason: "not_modified" });
  await alertReleaseFailure(config, { synced: false, reason: "manifest_pending" });
  await alertReleaseFailure({ ...config, RELEASE_ALERT_EMAIL: "" }, { synced: false, reason: "fetch_error" });
  await notifyReporter(config, "missing", "none", "CB-0123");
  expect(mock).not.toHaveBeenCalled();
  await alertReleaseFailure(config, { synced: true, reason: "rebuild_pending" });
  expect(mock).toHaveBeenCalledOnce();
});
