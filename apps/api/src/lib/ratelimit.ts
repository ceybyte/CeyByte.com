import { createMiddleware } from "hono/factory";
import type { AppEnv } from "../types";
import { ApiError } from "./errors";
import { clientIp, ipHash } from "./iphash";

// 02-TRD §11. Second guard after Turnstile. The key is the session user, else the daily IP hash.
// Rate-limit bindings only allow 10 s or 60 s periods, so the hourly window is an atomic D1 counter.

type RateLimitBinding = "RL_FORMS" | "RL_UPLOADS" | "RL_VOTES" | "RL_AUTH" | "RL_READ";

export async function rateLimitKey(c: {
  env: Env;
  req: { raw: Request };
  get: (k: "session") => AppEnv["Variables"]["session"];
}) {
  const userId = c.get("session")?.user.id;
  return userId ? `u:${userId}` : `a:${await ipHash(c.env, clientIp(c.req.raw.headers))}`;
}

export const rateLimit = (binding: RateLimitBinding, opts: { perHour?: number } = {}) =>
  createMiddleware<AppEnv>(async (c, next) => {
    if (c.env.ENVIRONMENT !== "production") {
      return next();
    }

    const key = await rateLimitKey(c);
    const { success } = await c.env[binding].limit({ key });
    if (!success) throw new ApiError("RATE_LIMITED", { retryAfter: 60 });

    if (opts.perHour) {
      const hour = Math.floor(Date.now() / 3_600_000);
      if (!(await takeSlot(c.env.DB, hour, binding + ":" + key, opts.perHour))) {
        const retryAfter = Math.max(1, (hour + 1) * 3600 - Math.floor(Date.now() / 1000));
        throw new ApiError("RATE_LIMITED", { retryAfter });
      }
    }
    await next();
  });

export async function takeSlot(db: D1Database, hour: number, subject: string, limit: number) {
  const result = await db
    .prepare(
      `INSERT INTO form_windows(hour,subject,attempts) VALUES (?,?,1)
     ON CONFLICT(hour,subject) DO UPDATE SET attempts=attempts+1 WHERE attempts < ?`,
    )
    .bind(hour, subject, limit)
    .run();
  return result.meta.changes === 1;
}
