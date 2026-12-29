import { Hono } from "hono";
import { requireSession } from "../middleware/session";
import stable from "../../../../packages/shared/src/stable.json";
import { PersonalDownloadSchema, DownloadGateSchema } from "@cbpos/shared/schemas/download-gate";

import { ApiError } from "../lib/errors";
import { bumpGeoVersion } from "../lib/geo-cache";
import { clientIp, ipHash } from "../lib/iphash";
import { log } from "../lib/log";
import { rateLimit } from "../lib/ratelimit";
import { turnstile } from "../lib/turnstile";
import type { AppEnv } from "../types";

const BASE58_ALPHABET = "123456789ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz";

function generatePublicId(prefix = "m_"): string {
  const bytes = new Uint8Array(6);
  crypto.getRandomValues(bytes);
  let res = prefix;
  for (let i = 0; i < 6; i++) {
    const byte = bytes[i] ?? 0;
    res += BASE58_ALPHABET[byte % BASE58_ALPHABET.length];
  }
  return res;
}

export const downloadsRoutes = new Hono<AppEnv>()
  /**
   * POST /api/downloads (01-PRD §F-03, 02-TRD §5.1)
   * Frictionless Download Gate: Turnstile → RL_FORMS → validation → account registration → redirect URL.
   */
  .post(
    "/downloads",
    turnstile("gate"),
    requireSession,
    rateLimit("RL_FORMS", { perHour: 10 }),
    async (c) => {
      let rawBody: unknown;
      const contentType = c.req.header("content-type") ?? "";
      if (contentType.includes("json")) {
        rawBody = await c.req.json().catch(() => null);
      } else {
        rawBody = await c.req.parseBody().catch(() => null);
      }

      if (!rawBody || typeof rawBody !== "object") {
        throw new ApiError("VALIDATION_FAILED");
      }

      // Convert booleans / numbers from form submissions if needed
      const normalizedInput: Record<string, unknown> = { ...(rawBody as Record<string, unknown>) };
      if (typeof normalizedInput.lat === "string") normalizedInput.lat = Number(normalizedInput.lat);
      if (typeof normalizedInput.lng === "string") normalizedInput.lng = Number(normalizedInput.lng);
      if (
        normalizedInput.isPublicOnMap === "true" ||
        normalizedInput.isPublicOnMap === "1" ||
        normalizedInput.isPublicOnMap === true
      ) {
        normalizedInput.isPublicOnMap = true;
      } else {
        normalizedInput.isPublicOnMap = false;
      }
      if (
        normalizedInput.termsAccepted === "true" ||
        normalizedInput.termsAccepted === "1" ||
        normalizedInput.termsAccepted === true
      ) {
        normalizedInput.termsAccepted = true;
      }

      const enabled = (v: unknown) => v === true || v === "true";
      const create = enabled(normalizedInput.createListing);
      const parse = enabled(normalizedInput.personal)
        ? PersonalDownloadSchema.safeParse({ ...normalizedInput, personal: true })
        : DownloadGateSchema.safeParse(normalizedInput);
      if (!parse.success) {
        const fieldErrors: Record<string, string> = {};
        for (const issue of parse.error.issues) {
          const path = issue.path.join(".");
          if (!fieldErrors[path]) {
            fieldErrors[path] = issue.message;
          }
        }
        throw new ApiError("VALIDATION_FAILED", { fields: fieldErrors });
      }

      const data = parse.data;
      const now = Date.now();
      const user = c.get("session")?.user;
      if (!user?.emailVerified) throw new ApiError("UNAUTHENTICATED");
      const owner = user.id;
      const db = c.env.DB;
      const latest = create
        ? null
        : await db
            .prepare(
              "SELECT version,exe_size,exe_sha256 AS sha256,exe_url AS download_url FROM releases WHERE channel='stable' AND is_latest=1 AND is_yanked=0 LIMIT 1",
            )
            .first<{ version: string; exe_size: number; sha256: string; download_url: string }>();
      const active =
        latest ??
        (c.env.ENVIRONMENT !== "production" &&
        !create &&
        !(await db.prepare("SELECT id FROM releases WHERE channel='stable' LIMIT 1").first())
          ? stable
          : null);
      if (!create && !active) throw new ApiError("RELEASE_UNAVAILABLE");
      const release = active
        ? {
            version: active.version,
            exe_name: active.download_url.split("/").pop()?.split("?")[0],
            exe_size: active.exe_size,
            exe_sha256: active.sha256,
          }
        : null;
      const requestId = crypto.randomUUID();
      const record = db
        .prepare(
          `INSERT INTO download_requests
      (id,kind,full_name,phone,district,city,marketing_consent,terms_version,version,created_at,user_id,shop_name,category,preferred_locale)
      VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?)`,
        )
        .bind(
          requestId,
          "personal" in data ? "personal" : "business",
          data.fullName,
          data.phone,
          data.district,
          data.city || null,
          enabled(normalizedInput.marketingConsent) ? 1 : 0,
          data.termsVersion,
          active?.version ?? null,
          now,
          owner,
          "shopName" in data ? data.shopName : null,
          "category" in data ? data.category : null,
          data.preferredLocale,
        );
      const finish = () => {
        c.header("Cache-Control", "private, no-store");
        if (contentType.includes("form") && !c.req.header("accept")?.includes("application/json"))
          return c.redirect("/" + data.preferredLocale + "/download/?done=1", 303);
        return c.json({
          ok: true,
          data: { downloadUrl: "/api/download/latest?request=" + requestId, claimToken: "", release },
        } as const);
      };
      if ("personal" in data) {
        if (create) throw new ApiError("VALIDATION_FAILED");
        await record.run();
        return finish();
      }
      // A shared phone number never grants ownership of a previous listing.
      const existing = await db
        .prepare("SELECT id FROM merchants WHERE (phone=? OR owner_user_id=?) AND deleted_at IS NULL LIMIT 1")
        .bind(data.phone, owner)
        .first();
      if (existing) {
        if (create) return c.redirect("/" + data.preferredLocale + "/dashboard/listing/?claim=1", 303);
        await record.run();
        return finish();
      }
      const shouldBumpGeo = data.isPublicOnMap;
      const merchantId = `m_${crypto.randomUUID().replace(/-/g, "").slice(0, 16)}`;
      const publicId = generatePublicId("m_");
      // Moderation and owner visibility are independent. The public projection requires both.
      const status = "listed";

      const insert = c.env.DB.prepare(
        `INSERT INTO merchants (
          id, public_id, full_name, phone, whatsapp, shop_name, category,
          district, city, lat, lng, location_source, is_public_on_map, status,
          terms_version, terms_accepted_at, claim_token_hash, preferred_locale,
          created_at, updated_at, owner_user_id
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      ).bind(
        merchantId,
        publicId,
        data.fullName,
        data.phone,
        data.whatsapp ?? null,
        data.shopName,
        data.category,
        data.district,
        data.city,
        data.lat,
        data.lng,
        data.locationSource,
        data.isPublicOnMap ? 1 : 0,
        status,
        data.termsVersion,
        now,
        null,
        data.preferredLocale,
        now,
        now,
        owner,
      );
      if (create) await insert.run();
      else await db.batch([insert, record]);

      // Asynchronously insert merchant log & update geo cache if public
      const ip = clientIp(c.req.raw.headers);
      const hashedIp = await ipHash(c.env, ip);
      const rawCf = c.req.raw as unknown as { cf?: { country?: string } };
      const country = rawCf.cf?.country ?? null;

      c.executionCtx.waitUntil(
        (async () => {
          try {
            await c.env.DB.prepare(
              `INSERT INTO merchant_logs (id, merchant_id, event, meta, ip_hash, country, created_at)
             VALUES (?, ?, 'download_gate_submitted', ?, ?, ?, ?)`,
            )
              .bind(
                `ml_${crypto.randomUUID().replace(/-/g, "").slice(0, 16)}`,
                merchantId,
                JSON.stringify({
                  category: data.category,
                  district: data.district,
                  isPublicOnMap: data.isPublicOnMap,
                  preferredLocale: data.preferredLocale,
                }),
                hashedIp,
                country,
                now,
              )
              .run();

            if (shouldBumpGeo) {
              await bumpGeoVersion(c.env.CACHE_KV, c.var.db);
            }
          } catch (e) {
            log.warn("download_gate_async_log_failed", { error: e });
          }
        })(),
      );

      if (create) return c.redirect("/" + data.preferredLocale + "/dashboard/listing/", 303);
      return finish();
    },
  );
