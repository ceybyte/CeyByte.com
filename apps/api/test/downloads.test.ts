import { env } from "cloudflare:test";
import { exports } from "cloudflare:workers";
import { afterEach, beforeEach, describe, expect, it } from "vitest";

let cookie = "";
let ipCounter = 30;

const authCall = (path: string, init: RequestInit & { cookie?: string; ip?: string } = {}) => {
  const headers = new Headers(init.headers);
  headers.set("origin", ORIGIN);
  headers.set("cf-connecting-ip", init.ip ?? `203.0.113.${ipCounter++}`);
  if (init.body) headers.set("content-type", "application/json");
  if (init.cookie) headers.set("cookie", init.cookie);
  return exports.default.fetch(`${ORIGIN}/api${path}`, { ...init, headers });
};

async function createMerchantUserSession(emailPrefix: string) {
  const email = `${emailPrefix}_${Date.now()}@example.com`;
  await authCall("/auth/email-otp/send-verification-otp", {
    method: "POST",
    body: JSON.stringify({ email, type: "sign-in" }),
  });

  const row = await env.DB.prepare(
    "SELECT value FROM verifications WHERE identifier LIKE ? ORDER BY created_at DESC",
  )
    .bind(`%${email}`)
    .first<{ value: string }>();
  const otp = row?.value.split(":")[0];

  const res = await authCall("/auth/sign-in/email-otp", {
    method: "POST",
    body: JSON.stringify({ email, otp }),
  });
  const cookie = res.headers.getSetCookie().find((c) => c.includes("better-auth.session_token"));
  if (!cookie) throw new Error("No session cookie returned");

  const user = await env.DB.prepare("SELECT id FROM users WHERE email = ?")
    .bind(email)
    .first<{ id: string }>();
  if (!user) throw new Error("User was not created");
  return { userId: user.id, cookie: cookie.split(";")[0] ?? "" };
}

const ORIGIN = "http://localhost:3000";

const call = (
  path: string,
  options: {
    method?: string;
    headers?: Record<string, string>;
    body?: string;
  } = {},
) => {
  return exports.default.fetch(`${ORIGIN}${path}`, {
    method: options.method ?? "GET",
    headers: { ...options.headers, cookie },
    body: options.body,
    redirect: "manual",
  });
};

type DownloadGateResponse = {
  ok: boolean;
  data: {
    downloadUrl: string;
    claimToken: string;
    release: unknown;
  };
};

describe("Download Gate API (POST /api/downloads)", () => {
  const originalFetch = globalThis.fetch;

  beforeEach(async () => {
    if (!cookie) cookie = (await createMerchantUserSession("download")).cookie;
    globalThis.fetch = async (input, init) => {
      const url = typeof input === "string" ? input : (input as Request).url;
      if (url.includes("challenges.cloudflare.com/turnstile/v0/siteverify")) {
        return new Response(JSON.stringify({ success: true }));
      }
      return originalFetch(input, init);
    };
  });

  afterEach(() => {
    globalThis.fetch = originalFetch;
  });

  it("processes valid JSON submission, creates an owned listing, records the signed-in account, and returns download URL", async () => {
    const payload = {
      turnstileToken: "cf-test-token",
      fullName: "Kasun Perera",
      shopName: "Kasun Grocery",
      category: "grocery",
      phone: "0771234567",
      whatsapp: "0771234567",
      district: "colombo",
      city: "Pettah",
      lat: 6.9344,
      lng: 79.8541,
      locationSource: "gps",
      isPublicOnMap: true,
      termsAccepted: true,
      termsVersion: "2026-09",
      preferredLocale: "en",
    };

    const res = await call("/api/downloads", {
      method: "POST",
      headers: {
        "content-type": "application/json",
        accept: "application/json",
      },
      body: JSON.stringify(payload),
    });

    expect(res.status).toBe(200);

    const json = (await res.json()) as DownloadGateResponse;
    expect(json.ok).toBe(true);
    expect(json.data.downloadUrl).toMatch(/^\/api\/download\/latest\?request=/);
    expect(json.data.claimToken).toBe("");
    expect(res.headers.get("set-cookie")).toBeNull();
    // Verify D1 database record
    const merchant = await env.DB.prepare(
      "SELECT id, public_id, full_name, shop_name, phone, status, is_public_on_map FROM merchants WHERE phone = '+94771234567'",
    ).first<{
      id: string;
      public_id: string;
      full_name: string;
      shop_name: string;
      phone: string;
      status: string;
      is_public_on_map: number;
    }>();

    expect(merchant).not.toBeNull();
    expect(merchant?.full_name).toBe("Kasun Perera");
    expect(merchant?.shop_name).toBe("Kasun Grocery");
    expect(merchant?.phone).toBe("+94771234567");
    expect(merchant?.status).toBe("listed");
    expect(merchant?.is_public_on_map).toBe(1);
    const redirect = await call(json.data.downloadUrl);
    expect(redirect.status).toBe(302);
    const history = await call("/api/me/downloads");
    expect(((await history.json()) as { data: { events: unknown[] } }).data.events.length).toBe(1);
    const other = await createMerchantUserSession("other");
    const forbidden = await authCall(json.data.downloadUrl.slice(4), {
      cookie: other.cookie,
      redirect: "manual",
    });
    expect(forbidden.headers.get("location")).toBe("/en/download/");
    expect(await env.DB.prepare("SELECT count(*) FROM installer_redirects").first("count(*)")).toBe(1);
  });

  it("does not overwrite a merchant or rotate claims on repeat download", async () => {
    // Second submission with same phone number formatted differently
    const payload = {
      turnstileToken: "cf-test-token",
      fullName: "Kasun P. Perera",
      shopName: "Kasun Mini Mart",
      category: "minimart",
      phone: "+94 77 123 4567",
      district: "colombo",
      city: "Colombo 01",
      lat: 6.935,
      lng: 79.855,
      locationSource: "pin",
      isPublicOnMap: true,
      termsAccepted: true,
      termsVersion: "2026-09",
      preferredLocale: "si",
    };

    const res = await call("/api/downloads", {
      method: "POST",
      headers: {
        "content-type": "application/json",
        accept: "application/json",
      },
      body: JSON.stringify(payload),
    });

    expect(res.status).toBe(200);

    // Verify only 1 record exists for +94771234567
    const countResult = await env.DB.prepare(
      "SELECT COUNT(*) as count FROM merchants WHERE phone = '+94771234567'",
    ).first<{ count: number }>();
    expect(countResult?.count).toBe(1);

    const updated = await env.DB.prepare(
      "SELECT shop_name, category, preferred_locale FROM merchants WHERE phone = '+94771234567'",
    ).first<{ shop_name: string; category: string; preferred_locale: string }>();
    expect(res.headers.get("set-cookie")).toBeNull();
    expect(updated?.shop_name).toBe("Kasun Grocery");
    expect(updated?.category).toBe("grocery");
    expect(updated?.preferred_locale).toBe("en");
  });

  it("rejects coordinates outside Sri Lanka bounding box with 422", async () => {
    const payload = {
      turnstileToken: "cf-test-token",
      fullName: "Out of Bounds Merchant",
      shopName: "Global Shop",
      category: "other",
      phone: "0719998877",
      district: "colombo",
      city: "London",
      lat: 51.5074,
      lng: -0.1278,
      locationSource: "gps",
      isPublicOnMap: false,
      termsAccepted: true,
      termsVersion: "2026-09",
      preferredLocale: "en",
    };

    const res = await call("/api/downloads", {
      method: "POST",
      headers: {
        "content-type": "application/json",
        accept: "application/json",
      },
      body: JSON.stringify(payload),
    });

    expect(res.status).toBe(422);
    const json = (await res.json()) as {
      ok: boolean;
      error: { code: string; fields?: Record<string, string> };
    };
    expect(json.ok).toBe(false);
    expect(json.error.code).toBe("VALIDATION_FAILED");
    expect(json.error.fields?.lat).toBeDefined();
  });

  it("redirects with 303 for no-JS HTML form submissions", async () => {
    const params = new URLSearchParams({
      turnstileToken: "cf-test-token",
      fullName: "No JS Merchant",
      shopName: "Simple Bakery",
      category: "bakery",
      phone: "0751112233",
      district: "kandy",
      city: "Kandy",
      lat: "7.2906",
      lng: "80.6337",
      locationSource: "city_centroid",
      isPublicOnMap: "0",
      termsAccepted: "true",
      termsVersion: "2026-09",
      preferredLocale: "ta",
    });

    const res = await call("/api/downloads", {
      method: "POST",
      headers: {
        "content-type": "application/x-www-form-urlencoded",
        accept: "text/html,application/xhtml+xml",
      },
      body: params.toString(),
    });

    expect(res.status).toBe(303);
    const location = res.headers.get("location");
    expect(location).toBe("/ta/download/?done=1");
  });
  it("requires personal phone and records consent without creating a listing", async () => {
    const submit = (phone: string) =>
      call("/api/downloads", {
        method: "POST",
        headers: { "content-type": "application/json" },
        body: JSON.stringify({
          turnstileToken: "cf-test-token",
          personal: true,
          phone,
          fullName: "Test User",
          district: "kandy",
          termsAccepted: true,
          marketingConsent: true,
          isPublicOnMap: true,
        }),
      });
    expect((await submit("")).ok).toBe(false);
    const result = await submit("0778881111");
    expect(result.status).toBe(200);
    expect(result.headers.get("set-cookie")).toBeNull();
    expect(await env.DB.prepare("SELECT id FROM merchants WHERE phone='+94778881111'").first()).toBeNull();
    expect(
      await env.DB.prepare(
        "SELECT marketing_consent FROM download_requests WHERE kind='personal' AND phone='+94778881111'",
      ).first("marketing_consent"),
    ).toBe(1);
  });
});
