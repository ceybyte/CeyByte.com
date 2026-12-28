import { env } from "cloudflare:test";
import { exports } from "cloudflare:workers";
import { describe, expect, it } from "vitest";

const ORIGIN = "http://localhost:3000";
const IP = "203.0.113.8";

const call = (path: string, init: RequestInit & { cookie?: string } = {}) => {
  const headers = new Headers(init.headers);
  headers.set("origin", ORIGIN);
  headers.set("cf-connecting-ip", IP);
  if (init.body) headers.set("content-type", "application/json");
  if (init.cookie) headers.set("cookie", init.cookie);
  return exports.default.fetch(`${ORIGIN}/api${path}`, { ...init, headers });
};

async function getAdminCookie(): Promise<string> {
  const email = `admin_${Date.now()}@example.com`;
  await call("/auth/email-otp/send-verification-otp", {
    method: "POST",
    body: JSON.stringify({ email, type: "sign-in" }),
  });

  const row = await env.DB.prepare(
    "SELECT value FROM verifications WHERE identifier LIKE ? ORDER BY created_at DESC",
  )
    .bind(`%${email}`)
    .first<{ value: string }>();
  const otp = row?.value.split(":")[0];

  const res = await call("/auth/sign-in/email-otp", {
    method: "POST",
    body: JSON.stringify({ email, otp }),
  });
  const cookie = res.headers.getSetCookie().find((c) => c.includes("better-auth.session_token"));
  if (!cookie) throw new Error("no session cookie");

  await env.DB.prepare("UPDATE users SET role = 'admin' WHERE email = ?").bind(email).run();
  return cookie.split(";")[0] ?? "";
}

describe("Admin Users API (F-08)", () => {
  it("enforces 404 for non-admin on /api/admin/users", async () => {
    const res = await call("/admin/users");
    expect(res.status).toBe(404);
  });

  it("lists users with pagination and search", async () => {
    const cookie = await getAdminCookie();
    const res = await call("/admin/users?limit=10", { cookie });
    expect(res.status).toBe(200);

    const json = (await res.json()) as {
      ok: boolean;
      data: { items: Array<{ id: string; email: string }>; total: number };
    };
    expect(json.ok).toBe(true);
    expect(Array.isArray(json.data.items)).toBe(true);
    expect(json.data.total).toBeGreaterThanOrEqual(1);
  });

  it("updates user role and ban status with audit logging", async () => {
    const cookie = await getAdminCookie();
    const targetId = `usr_${Date.now()}`;
    const targetEmail = `target_${Date.now()}@example.com`;
    await env.DB.prepare(
      "INSERT INTO users (id, name, email, role, banned, created_at, updated_at) VALUES (?, ?, ?, 'merchant', 0, ?, ?)",
    )
      .bind(targetId, "Test Target", targetEmail, Date.now(), Date.now())
      .run();

    for (const body of [{ role: "owner" }, { banned: "false" }, {}]) {
      const res = await call(`/admin/users/${targetId}`, {
        method: "PATCH",
        cookie,
        body: JSON.stringify(body),
      });
      expect(res.status).toBe(422);
    }
    // Promote to admin & ban
    const patchRes = await call(`/admin/users/${targetId}`, {
      method: "PATCH",
      cookie,
      body: JSON.stringify({ role: "admin", banned: true, banReason: "Test ban violation" }),
    });
    expect(patchRes.status).toBe(200);

    const patchJson = (await patchRes.json()) as {
      ok: boolean;
      data: { id: string; role: string; banned: boolean };
    };
    expect(patchJson.ok).toBe(true);
    expect(patchJson.data.role).toBe("admin");
    expect(patchJson.data.banned).toBe(true);

    // Verify audit log entry was created
    const audit = await env.DB.prepare(
      "SELECT action, entity_type, entity_id FROM admin_audit_log WHERE entity_id = ? ORDER BY created_at DESC",
    )
      .bind(targetId)
      .first<{ action: string; entity_type: string; entity_id: string }>();

    expect(audit).toBeDefined();
    expect(audit?.action).toBe("user.update");
    expect(audit?.entity_type).toBe("user");
  });
});
