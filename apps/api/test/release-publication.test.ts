import { env } from "cloudflare:test";
import { afterEach, expect, it, vi } from "vitest";
import { syncReleases } from "../src/lib/releases-sync";
import { FALLBACK_RELEASE as release } from "../src/lib/fallback-release";

afterEach(() => {
  vi.unstubAllGlobals();
});

it("retries a failed website dispatch before marking the manifest seen", async () => {
  const config = { ...env, DB: env.DB, CACHE_KV: env.CACHE_KV, GITHUB_DISPATCH_TOKEN: "test" };
  await env.CACHE_KV.delete("release:etag");
  let attempts = 0;
  vi.stubGlobal("fetch", async (url: string, init: RequestInit) => {
    if (url.endsWith("/dispatches")) return new Response(null, { status: ++attempts === 1 ? 503 : 204 });
    if (url.includes("/releases/tags/"))
      return Response.json({
        id: 123,
        published_at: "2026-12-26T10:00:00Z",
        assets: [
          {
            name: "setup.exe",
            browser_download_url: release.download_url,
            size: 94483050,
            digest: "sha256:" + release.sha256,
          },
        ],
      });
    if (new Headers(init.headers).get("if-none-match") === '"sample"')
      return new Response(null, { status: 304 });
    return Response.json(
      { ...release, published_at: new Date(release.published_at).toISOString() },
      { headers: { etag: '"sample"' } },
    );
  });
  expect((await syncReleases(config)).reason).toBe("rebuild_pending");
  expect(
    JSON.parse(
      (await env.DB.prepare("SELECT payload FROM release_monitor WHERE id=1").first<string>("payload")) ??
        "null",
    ),
  ).toMatchObject({
    trigger: "cron",
    reason: "rebuild_pending",
  });
  expect(await env.CACHE_KV.get("release:etag")).toBeNull();
  expect(await syncReleases(config)).toEqual({ synced: true, version: release.version });
  expect((await syncReleases(config)).reason).toBe("not_modified");
  expect(attempts).toBe(2);
});

it("does not import an older manifest when a publication webhook arrives early", async () => {
  vi.stubGlobal("fetch", async () =>
    Response.json({ ...release, published_at: new Date(release.published_at).toISOString() }),
  );
  expect((await syncReleases(env, "webhook", "9.0.0")).reason).toBe("manifest_pending");
});
