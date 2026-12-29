import { notifyReporter } from "../lib/release-notifications";
import { z } from "zod";
import type { District, DonationStatus, MerchantStatus } from "@cbpos/shared";
import {
  adminAuditLog,
  docsArticles,
  blogPosts,
  docsCategories,
  donations,
  feedbackTickets,
  merchantLogs,
  merchants,
  releases,
  users,
  sessions,
} from "@cbpos/shared/db/schema";
import { and, lte, asc, gte, count, desc, eq, inArray, isNull, like, or } from "drizzle-orm";
import { Hono } from "hono";
import { auditInsert } from "../lib/audit";
import { ApiError } from "../lib/errors";
import { bumpGeoVersion } from "../lib/geo-cache";
import { getRebuildStatus, triggerRebuild } from "../lib/rebuild";
import { syncReleases } from "../lib/releases-sync";
import { FeedbackAdminUpdateSchema, formatTicketNumber } from "@cbpos/shared/schemas/feedback";
import { DonationPaymentOptionsSchema } from "@cbpos/shared";
import { getDonationPaymentOptions } from "../lib/donation-settings";
import { recomputeSupporter } from "../lib/supporter";
import { presignGet } from "../lib/r2";
import { requireRole } from "../middleware/session";
import { adminBlogRoutes } from "./admin-blog";
import type { AppEnv } from "../types";

// /api/admin/* (02-TRD §5.2). requireRole runs first, so anyone who isn't an admin gets a plain 404 (AC-08.1).
export const adminRoutes = new Hono<AppEnv>()
  .use("/admin/*", requireRole("admin"))
  .route("/", adminBlogRoutes)

  .get("/admin/release-health", async (c) => {
    const [snapshot, latest] = await Promise.all([
      c.env.DB.prepare(
        `SELECT (SELECT payload FROM release_monitor WHERE id=1) AS payload,
       (SELECT coalesce(sum(attempts),0) FROM form_windows WHERE hour=?) AS attempts`,
      )
        .bind(Math.floor(Date.now() / 3600000))
        .all<{ payload: string | null; attempts: number }>(),
      c.env.CACHE_KV.get<{ version: string }>("release:latest", "json"),
    ]);
    c.header("Cache-Control", "no-store");
    const row = snapshot.results[0];
    const check = row?.payload ? JSON.parse(row.payload) : null;
    return c.json({
      ok: true,
      data: {
        check,
        version: latest?.version ?? null,
        resources: {
          bytes: snapshot.meta.size_after,
          attempts: row?.attempts,
          rowsRead: snapshot.meta.rows_read,
          measuredAt: Date.now(),
        },
      },
    });
  })

  .get("/admin/community", async (c) => {
    // Match the public summary's UTC submission month, including only approved gifts.
    const now = new Date();
    const start = Date.UTC(now.getUTCFullYear(), now.getUTCMonth(), 1);
    const [gifts, tickets] = await c.env.DB.batch<{
      day?: number;
      cents?: number;
      status?: string;
      n: number;
    }>([
      c.env.DB.prepare(
        `SELECT CAST((created_at-?1)/86400000 AS INTEGER) AS day, SUM(amount_cents) AS cents, count(*) AS n
      FROM donations WHERE status='approved' AND created_at BETWEEN ?1 AND ?2 GROUP BY day`,
      ).bind(start, now.getTime()),
      c.env.DB.prepare(
        "SELECT status,count(*) AS n FROM feedback_tickets WHERE is_public=1 AND status IN ('planned','in_progress','shipped') GROUP BY status",
      ),
    ]);
    const daily = Array<number>(now.getUTCDate()).fill(0);
    let count = 0;
    for (const row of gifts?.results ?? []) {
      if (row.day !== undefined) daily[row.day] = row.cents ?? 0;
      count += row.n;
    }
    const counts = { planned: 0, in_progress: 0, shipped: 0 };
    for (const { status, n } of tickets?.results ?? []) {
      if (status === "planned" || status === "in_progress" || status === "shipped") counts[status] = n;
    }
    c.header("Cache-Control", "private, no-store");
    return c.json({ ok: true, data: { daily, count, start, counts } });
  })

  .get("/admin/activity", async (c) => {
    c.header("Cache-Control", "private, no-store");
    const day = 86400000;
    const offset = 330 * 60000;
    const today = Math.floor((Date.now() + offset) / day) * day - offset;
    const start = today - 29 * day;
    // Return bounded daily aggregates only. Never send contact data to the chart.
    const [activity, accounts] = await c.env.DB.batch<{
      bucket: number;
      kind: string;
      n: number;
      total: number;
    }>([
      c.env.DB.prepare(
        `SELECT CAST((created_at-?1)/86400000 AS INTEGER) AS bucket,kind,count(*) AS n FROM download_requests WHERE created_at>=?1 GROUP BY bucket,kind
      UNION ALL SELECT CAST((created_at-?1)/86400000 AS INTEGER), 'accounts',count(*) FROM users WHERE created_at>=?1 GROUP BY 1
      UNION ALL SELECT CAST((created_at-?1)/86400000 AS INTEGER), 'redirects',count(*) FROM installer_redirects WHERE created_at>=?1 GROUP BY 1`,
      ).bind(start),
      c.env.DB.prepare("SELECT count(*) AS total FROM users"),
    ]);
    const series = Array.from({ length: 30 }, (_, i) => ({
      time: start + i * day,
      accounts: 0,
      personal: 0,
      business: 0,
      redirects: 0,
    }));
    for (const row of activity?.results ?? []) {
      const point = series[Number(row.bucket)];
      const key = row.kind;
      if (point && (key === "accounts" || key === "personal" || key === "business" || key === "redirects"))
        point[key] = Number(row.n);
    }
    return c.json({ ok: true, data: { series, total: accounts?.results[0]?.total } });
  })

  .get("/admin/downloads", async (c) => {
    c.header("Cache-Control", "private, no-store");
    const report = exportOptions(c.req.query());
    const page = Math.min(100000, Math.max(0, Math.floor(Number(c.req.query("page")) || 0)));
    const kind = c.req.query("kind") || "";
    const term = (c.req.query("q") || "").trim().slice(0, 120);
    const days = Number(c.req.query("days"));
    const since = days === 7 || days === 30 ? (report?.until ?? Date.now()) - days * 86400000 : 0;
    const join = " LEFT JOIN users u ON r.user_id=u.id";
    const where =
      " WHERE r.created_at>=?" +
      (kind ? " AND r.kind=?" : "") +
      (term
        ? " AND instr(lower(coalesce(u.email,'')||' '||r.full_name||' '||coalesce(r.shop_name,'')||' '||r.phone||' '||r.district||' '||coalesce(r.version,'')),lower(?))>0"
        : "");
    const args = [since, ...(kind ? [kind] : []), ...(term ? [term] : [])];
    const from = " FROM download_requests r";
    if (report) {
      const result = await c.env.DB.prepare(
        `SELECT r.id,r.user_id,u.email,r.kind,r.full_name,r.phone,r.shop_name,r.category,r.district,r.city,r.marketing_consent,r.preferred_locale,r.terms_version,r.version,r.created_at,
      (SELECT group_concat(DISTINCT version) FROM installer_redirects WHERE request_id=r.id AND created_at<=?) AS versions,
      (SELECT count(*) FROM installer_redirects WHERE request_id=r.id AND created_at<=?) AS redirects,
      (SELECT max(created_at) FROM installer_redirects WHERE request_id=r.id AND created_at<=?) AS last_start` +
          from +
          join +
          where +
          " AND r.created_at<=? ORDER BY r.created_at DESC,r.id LIMIT 250 OFFSET ?",
      )
        .bind(report.until, report.until, report.until, ...args, report.until, report.offset)
        .all();
      if (!report.offset)
        await auditInsert(c.get("db"), {
          actorUserId: c.get("session")?.user.id ?? null,
          action: "downloads.export_" + report.format,
          entityType: "user",
          diff: { note: "Started download request export" },
        });
      return c.json({ ok: true, data: { items: result.results, until: report.until } });
    }
    const [totals, records] = await c.env.DB.batch([
      c.env.DB.prepare(
        `SELECT count(*) AS requests,count(distinct r.user_id) AS accounts,
      coalesce(sum((SELECT count(*) FROM installer_redirects e WHERE e.request_id=r.id)),0) AS redirects,
      coalesce(sum(r.marketing_consent),0) AS opted` +
          from +
          (term ? join : "") +
          where,
      ).bind(...args),
      c.env.DB.prepare(
        `SELECT r.id,u.email,r.kind,r.full_name,r.phone,r.shop_name,r.category,r.district,r.city,r.marketing_consent,r.version,r.created_at,
      (SELECT group_concat(DISTINCT e.version) FROM installer_redirects e WHERE e.request_id=r.id) AS versions,
      (SELECT max(e.created_at) FROM installer_redirects e WHERE e.request_id=r.id) AS last_start` +
          from +
          join +
          where +
          " ORDER BY r.created_at DESC,r.id LIMIT 25 OFFSET ?",
      ).bind(...args, page * 25),
    ]);
    return c.json({ ok: true, data: { summary: totals?.results[0], items: records?.results } });
  })
  // 1. Overview KPIs
  .get("/admin/overview", async (c) => {
    const db = c.get("db");
    // Midnight in Sri Lanka (UTC+05:30).
    const offset = 330 * 60_000;
    const midnight = new Date(Math.floor((Date.now() + offset) / 86_400_000) * 86_400_000 - offset);
    const [shops, slips, tickets, covered, todayLogs, docs, blog] = await db.batch([
      db.select({ n: count() }).from(merchants).where(isNull(merchants.deletedAt)),
      db.select({ n: count() }).from(donations).where(eq(donations.status, "pending_review")),
      db
        .select({ n: count() })
        .from(feedbackTickets)
        .where(inArray(feedbackTickets.status, ["open", "triaged"])),
      db
        .select({ district: merchants.district })
        .from(merchants)
        .where(
          and(eq(merchants.status, "listed"), eq(merchants.isPublicOnMap, true), isNull(merchants.deletedAt)),
        ),
      db
        .select({ n: count() })
        .from(merchantLogs)
        .where(
          and(eq(merchantLogs.event, "installer_download_started"), gte(merchantLogs.createdAt, midnight)),
        ),
      db.select({ n: count() }).from(docsArticles),
      db.select({ n: count() }).from(blogPosts),
    ]);

    const requests = await c.env.DB.prepare(
      "SELECT kind,district,COUNT(*) AS total,SUM(marketing_consent) AS opted FROM download_requests WHERE created_at>=? GROUP BY kind,district ORDER BY district",
    )
      .bind(midnight.getTime())
      .all();
    const distinctDistricts = new Set(covered.map((r) => r.district)).size;

    return c.json({
      ok: true,
      data: {
        merchants: shops[0]?.n ?? 0,
        pendingSlips: slips[0]?.n ?? 0,
        openTickets: tickets[0]?.n ?? 0,
        districtsCovered: distinctDistricts,
        requests: requests.results,
        docs: docs[0]?.n ?? 0,
        blog: blog[0]?.n ?? 0,
        todayDownloads: todayLogs[0]?.n ?? 0,
      },
    } as const);
  })

  // 2. Merchants List (with contact masking)
  .get("/admin/merchants", async (c) => {
    const db = c.get("db");
    const status = c.req.query("status");
    const district = c.req.query("district");
    const search = c.req.query("search");
    const limit = Math.min(Number(c.req.query("limit") ?? 50), 100);
    const offset = Number(c.req.query("offset") ?? 0);

    const conditions = [isNull(merchants.deletedAt)];
    if (status) conditions.push(eq(merchants.status, status as MerchantStatus));
    if (district) conditions.push(eq(merchants.district, district as District));
    if (search) {
      const searchCond = or(like(merchants.shopName, `%${search}%`), like(merchants.city, `%${search}%`));
      if (searchCond) conditions.push(searchCond);
    }

    const rows = await db
      .select()
      .from(merchants)
      .where(and(...conditions))
      .orderBy(desc(merchants.createdAt))
      .limit(limit)
      .offset(offset);

    const items = rows.map((m) => ({
      ...m,
      phone: m.phone ? `${m.phone.slice(0, 3)}****${m.phone.slice(-2)}` : null,
      whatsapp: m.whatsapp ? `${m.whatsapp.slice(0, 3)}****${m.whatsapp.slice(-2)}` : null,
    }));

    return c.json({
      ok: true,
      data: { items },
    } as const);
  })

  // 3. Single Merchant Detail
  .get("/admin/merchants/:id", async (c) => {
    const db = c.get("db");
    const id = c.req.param("id");
    const row = await db
      .select()
      .from(merchants)
      .where(and(eq(merchants.id, id), isNull(merchants.deletedAt)))
      .get();

    if (!row) throw new ApiError("NOT_FOUND");

    return c.json({
      ok: true,
      data: {
        ...row,
        phone: row.phone ? `${row.phone.slice(0, 3)}****${row.phone.slice(-2)}` : null,
      },
    } as const);
  })

  // 4. Reveal Merchant Contacts (Audited)
  .post("/admin/merchants/:id/reveal", async (c) => {
    const db = c.get("db");
    const id = c.req.param("id");
    const row = await db.select().from(merchants).where(eq(merchants.id, id)).get();
    if (!row) throw new ApiError("NOT_FOUND");

    const user = c.get("session")?.user;
    await auditInsert(db, {
      actorUserId: user?.id ?? null,
      action: "merchant.reveal",
      entityType: "merchant",
      entityId: id,
      diff: { note: "Contact revealed by admin" },
    });

    return c.json({
      ok: true,
      data: {
        id: row.id,
        fullName: row.fullName,
        phone: row.phone,
        whatsapp: row.whatsapp,
        telegram: row.telegram,
      },
    } as const);
  })

  // 4b. Link Merchant to User Account (Audited)
  .post("/admin/merchants/:id/link-user", async (c) => {
    const db = c.get("db");
    const id = c.req.param("id");
    const body = (await c.req.json().catch(() => ({}))) as { userId?: string; email?: string };

    const merchant = await db
      .select()
      .from(merchants)
      .where(and(or(eq(merchants.id, id), eq(merchants.publicId, id)), isNull(merchants.deletedAt)))
      .get();
    if (!merchant) throw new ApiError("NOT_FOUND");

    let targetUser: typeof users.$inferSelect | undefined;
    if (body.email) {
      targetUser = await db.select().from(users).where(eq(users.email, body.email.trim())).get();
    } else if (body.userId) {
      targetUser = await db.select().from(users).where(eq(users.id, body.userId.trim())).get();
    }

    if (!targetUser) {
      throw new ApiError("NOT_FOUND");
    }

    const now = new Date();
    await db
      .update(merchants)
      .set({
        ownerUserId: targetUser.id,
        claimRedeemedAt: merchant.claimRedeemedAt ?? now,
        updatedAt: now,
      })
      .where(eq(merchants.id, merchant.id));

    const adminUser = c.get("session")?.user;
    await auditInsert(db, {
      actorUserId: adminUser?.id ?? null,
      action: "merchant.link_owner",
      entityType: "merchant",
      entityId: merchant.id,
      diff: {
        before: { ownerUserId: merchant.ownerUserId },
        after: { ownerUserId: targetUser.id, email: targetUser.email },
      },
    });

    await db.insert(merchantLogs).values({
      id: `ml_${crypto.randomUUID().replace(/-/g, "").slice(0, 16)}`,
      merchantId: merchant.id,
      event: "listing_claimed",
      meta: { claimedBy: targetUser.id, linkedByAdmin: adminUser?.id ?? null },
      createdAt: now,
    });

    return c.json({
      ok: true,
      data: {
        merchantId: merchant.id,
        ownerUserId: targetUser.id,
      },
    });
  })

  // 5. Update Merchant Status / Supporter
  .patch("/admin/merchants/:id", async (c) => {
    const db = c.get("db");
    const id = c.req.param("id");
    const existing = await db.select().from(merchants).where(eq(merchants.id, id)).get();
    if (!existing) throw new ApiError("NOT_FOUND");

    const body = await c.req.json<{
      status?: "listed" | "hidden" | "rejected";
      isPublicOnMap?: boolean;
      isSupporter?: boolean;
    }>();

    const updates: Partial<typeof merchants.$inferInsert> = { updatedAt: new Date() };
    if (body.status !== undefined) updates.status = body.status;
    if (body.isPublicOnMap !== undefined) updates.isPublicOnMap = body.isPublicOnMap;
    if (body.isSupporter !== undefined) {
      updates.isSupporter = body.isSupporter;
      if (body.isSupporter && !existing.supporterSince) {
        updates.supporterSince = new Date();
      }
    }

    await db.update(merchants).set(updates).where(eq(merchants.id, id));
    await bumpGeoVersion(c.env.CACHE_KV, db);

    const user = c.get("session")?.user;
    await auditInsert(db, {
      actorUserId: user?.id ?? null,
      action: "merchant.update",
      entityType: "merchant",
      entityId: id,
      diff: { before: existing, after: updates },
    });

    const updated = await db.select().from(merchants).where(eq(merchants.id, id)).get();
    return c.json({
      ok: true,
      data: updated,
    } as const);
  })

  // 6. Streamed Merchants CSV (Audited)
  .get("/admin/merchants.csv", async (c) => {
    const db = c.get("db");
    const rows = await db
      .select()
      .from(merchants)
      .where(isNull(merchants.deletedAt))
      .orderBy(desc(merchants.createdAt));

    const user = c.get("session")?.user;
    await auditInsert(db, {
      actorUserId: user?.id ?? null,
      action: "merchant.export_csv",
      entityType: "merchant",
      diff: { note: `Exported ${rows.length} merchants to CSV` },
    });

    let csv = "id,shop_name,category,district,city,lat,lng,status,is_supporter,is_public_on_map,created_at\n";
    for (const r of rows) {
      csv += `"${r.id}","${(r.shopName || "").replace(/"/g, '""')}","${r.category}","${r.district}","${(r.city || "").replace(/"/g, '""')}",${r.lat},${r.lng},"${r.status}",${r.isSupporter ? 1 : 0},${r.isPublicOnMap ? 1 : 0},${r.createdAt}\n`;
    }

    return new Response(csv, {
      headers: {
        "content-type": "text/csv; charset=utf-8",
        "content-disposition": `attachment; filename="merchants.csv"`,
      },
    });
  })

  // 7. Docs Categories
  .get("/admin/docs/categories", async (c) => {
    const db = c.get("db");
    const cats = await db.select().from(docsCategories).orderBy(docsCategories.sortOrder);
    return c.json({
      ok: true,
      data: { items: cats.map((c) => ({ ...c, nameEn: c.titleEn, nameSi: c.titleSi, nameTa: c.titleTa })) },
    } as const);
  })

  // 7b. Docs Articles List
  .get("/admin/docs/articles", async (c) => {
    const db = c.get("db");
    const category = c.req.query("category");
    const locale = c.req.query("locale");
    const search = c.req.query("search");

    const conditions = [];
    if (category && category !== "all") {
      conditions.push(eq(docsCategories.slug, category));
    }
    if (locale && locale !== "all") {
      conditions.push(eq(docsArticles.locale, locale as "en" | "si" | "ta"));
    }
    if (search && search.trim().length > 0) {
      const q = `%${search.trim()}%`;
      const sCond = or(like(docsArticles.title, q), like(docsArticles.slug, q));
      if (sCond) conditions.push(sCond);
    }

    const rows = await db
      .select({
        id: docsArticles.id,
        translationKey: docsArticles.translationKey,
        locale: docsArticles.locale,
        categoryId: docsArticles.categoryId,
        categorySlug: docsCategories.slug,
        slug: docsArticles.slug,
        title: docsArticles.title,
        summary: docsArticles.summary,
        bodyMd: docsArticles.bodyMd,
        status: docsArticles.status,
        sortOrder: docsArticles.sortOrder,
        publishedAt: docsArticles.publishedAt,
        createdAt: docsArticles.createdAt,
        updatedAt: docsArticles.updatedAt,
      })
      .from(docsArticles)
      .leftJoin(docsCategories, eq(docsArticles.categoryId, docsCategories.id))
      .where(conditions.length > 0 ? and(...conditions) : undefined)
      .orderBy(asc(docsArticles.sortOrder), desc(docsArticles.createdAt));

    return c.json({
      ok: true,
      data: { items: rows },
    } as const);
  })

  // 7c. Create Doc Article
  .post("/admin/docs/articles", async (c) => {
    const db = c.get("db");
    const parsed = z
      .object({
        categorySlug: z.string().min(1),
        slug: z
          .string()
          .trim()
          .toLowerCase()
          .regex(/^[a-z0-9]+(?:-[a-z0-9]+)*$/),
        locale: z.enum(["en", "si", "ta"]).optional(),
        title: z.string().trim().min(1),
        summary: z.string().optional(),
        bodyMd: z.string().trim().min(1),
        status: z.enum(["draft", "published"]).optional(),
        sortOrder: z.number().int().optional(),
      })
      .safeParse(await c.req.json().catch(() => null));
    if (!parsed.success) throw new ApiError("VALIDATION_FAILED");
    const body = parsed.data;
    const cat = await db
      .select()
      .from(docsCategories)
      .where(or(eq(docsCategories.slug, body.categorySlug), eq(docsCategories.id, body.categorySlug)))
      .get();
    if (!cat) throw new ApiError("NOT_FOUND");

    const id = `doc_${crypto.randomUUID().replace(/-/g, "").slice(0, 16)}`;
    const newDoc = {
      id,
      translationKey: `doc_grp_${body.slug.toLowerCase().replace(/[^a-z0-9-]/g, "")}`,
      locale: body.locale ?? "en",
      categoryId: cat.id,
      slug: body.slug.toLowerCase().replace(/[^a-z0-9-]/g, ""),
      title: body.title,
      summary: body.summary ?? "",
      bodyMd: body.bodyMd,
      status: body.status ?? "draft",
      sortOrder: Number(body.sortOrder ?? 0),
      publishedAt: body.status === "published" ? new Date() : null,
      createdAt: new Date(),
      updatedAt: new Date(),
    };

    await db.insert(docsArticles).values(newDoc);

    const user = c.get("session")?.user;
    await auditInsert(db, {
      actorUserId: user?.id ?? null,
      action: "doc.create",
      entityType: "doc",
      entityId: id,
      diff: { after: newDoc },
    });

    return c.json({ ok: true, data: { ...newDoc, categorySlug: cat.slug } } as const);
  })

  // 7d. Delete Doc Article
  .delete("/admin/docs/articles/:id", async (c) => {
    const db = c.get("db");
    const id = c.req.param("id");
    const existing = await db.select().from(docsArticles).where(eq(docsArticles.id, id)).get();
    if (!existing) throw new ApiError("NOT_FOUND");

    await db.delete(docsArticles).where(eq(docsArticles.id, id));
    if (existing.status === "published") c.executionCtx.waitUntil(triggerRebuild(c.env, "doc_deleted"));

    const user = c.get("session")?.user;
    await auditInsert(db, {
      actorUserId: user?.id ?? null,
      action: "doc.delete",
      entityType: "doc",
      entityId: id,
      diff: { before: existing },
    });

    return c.json({ ok: true, data: { deleted: true } } as const);
  })

  // 8. Single Doc Article
  .get("/admin/docs/articles/:id", async (c) => {
    const db = c.get("db");
    const id = c.req.param("id");
    const doc = await db.select().from(docsArticles).where(eq(docsArticles.id, id)).get();
    if (!doc) throw new ApiError("NOT_FOUND");
    return c.json({
      ok: true,
      data: doc,
    } as const);
  })

  // 9. Update Doc Article
  .put("/admin/docs/articles/:id", async (c) => {
    const db = c.get("db");
    const id = c.req.param("id");
    const body = await c.req.json<{
      title?: string;
      summary?: string;
      bodyMd?: string;
      status?: "draft" | "published";
    }>();

    const updates: Partial<typeof docsArticles.$inferInsert> = { updatedAt: new Date() };
    if (body.title !== undefined) updates.title = body.title;
    if (body.summary !== undefined) updates.summary = body.summary;
    if (body.bodyMd !== undefined) updates.bodyMd = body.bodyMd;
    if (body.status !== undefined) updates.status = body.status;

    await db.update(docsArticles).set(updates).where(eq(docsArticles.id, id));

    const user = c.get("session")?.user;
    await auditInsert(db, {
      actorUserId: user?.id ?? null,
      action: "doc.update",
      entityType: "doc",
      entityId: id,
      diff: { after: updates },
    });

    const updated = await db.select().from(docsArticles).where(eq(docsArticles.id, id)).get();
    return c.json({ ok: true, data: updated } as const);
  })

  // 10. Publish Doc Article
  .post("/admin/docs/articles/:id/publish", async (c) => {
    const db = c.get("db");
    const id = c.req.param("id");
    await db
      .update(docsArticles)
      .set({ status: "published", publishedAt: new Date(), updatedAt: new Date() })
      .where(eq(docsArticles.id, id));

    const result = await triggerRebuild(c.env, "doc_published");
    const user = c.get("session")?.user;
    await auditInsert(db, {
      actorUserId: user?.id ?? null,
      action: "doc.publish",
      entityType: "doc",
      entityId: id,
    });

    return c.json({ ok: true, data: { published: true, rebuild: result } } as const);
  })

  // 11. Releases List
  .get("/admin/releases", async (c) => {
    const db = c.get("db");
    const rels = await db.select().from(releases).orderBy(desc(releases.publishedAt));
    return c.json({
      ok: true,
      data: { items: rels },
    } as const);
  })

  // 12. Force Release Sync
  .post("/admin/releases/sync", async (c) => {
    const db = c.get("db");
    const result = await syncReleases(c.env, "admin");
    const user = c.get("session")?.user;
    await auditInsert(db, {
      actorUserId: user?.id ?? null,
      action: "release.sync",
      entityType: "release",
    });
    return c.json({ ok: true, data: result } as const);
  })

  // 12b. Manual Release Entry Fallback (01-PRD §F-08)
  .post("/admin/releases", async (c) => {
    const db = c.get("db");
    const parsed = z
      .object({
        version: z.string().regex(/^v?\d+\.\d+\.\d+$/),
        channel: z.enum(["stable", "beta"]).optional(),
        title: z.string().trim().min(1),
        notesMd: z.string().optional(),
        minOs: z.string().optional(),
        releaseDate: z.string().regex(/^\d{4}-\d{2}-\d{2}$/),
        exeName: z.string(),
        exeUrl: z.string(),
        exeSize: z.number().int().positive(),
        exeSha256: z.string().regex(/^[a-fA-F0-9]{64}$/),
      })
      .safeParse(await c.req.json().catch(() => null));
    if (!parsed.success) throw new ApiError("VALIDATION_FAILED");
    const body = parsed.data;
    const version = body.version.replace(/^v/, "");
    if (
      body.exeName !== `CBPOSSetup-${version}.exe` ||
      body.exeUrl !==
        `https://github.com/ceybyte/cbpos-releases/releases/download/v${version}/${body.exeName}`
    )
      throw new ApiError("VALIDATION_FAILED");
    const id = `rel_${crypto.randomUUID().replace(/-/g, "").slice(0, 16)}`;
    const newRelease = {
      id,
      version: body.version.replace(/^v/, ""),
      channel: body.channel ?? "stable",
      title: body.title,
      notesMd: body.notesMd ?? "",
      minOs: body.minOs ?? "Windows 10 or later",
      releaseDate: body.releaseDate,
      publishedAt: new Date(),
      exeName: body.exeName,
      exeUrl: body.exeUrl,
      exeSize: Number(body.exeSize),
      exeSha256: body.exeSha256,
      isLatest: false,
      isYanked: false,
      source: "manual" as const,
      createdAt: new Date(),
      updatedAt: new Date(),
    };

    await db.insert(releases).values(newRelease);

    const user = c.get("session")?.user;
    await auditInsert(db, {
      actorUserId: user?.id ?? null,
      action: "release.manual_create",
      entityType: "release",
      entityId: id,
      diff: { after: newRelease },
    });

    return c.json({ ok: true, data: newRelease } as const);
  })

  // 13. Update Release (Yank / Notes)
  .patch("/admin/releases/:id", async (c) => {
    const db = c.get("db");
    const id = c.req.param("id");
    const body = await c.req.json<{ isYanked?: boolean; notesMd?: string }>();
    const updates: Partial<typeof releases.$inferInsert> = { updatedAt: new Date() };
    if (body.isYanked !== undefined) updates.isYanked = body.isYanked;
    if (body.notesMd !== undefined) updates.notesMd = body.notesMd;
    if (body.isYanked) updates.isLatest = false;

    await db.update(releases).set(updates).where(eq(releases.id, id));
    const updated = await db.select().from(releases).where(eq(releases.id, id)).get();
    if (updated?.channel === "stable") {
      if (body.isYanked !== undefined) {
        await c.env.DB.prepare(
          `UPDATE releases SET is_latest=1 WHERE id=(
          SELECT id FROM releases WHERE channel='stable' AND is_yanked=0
          ORDER BY is_latest DESC, published_at DESC LIMIT 1)`,
        ).run();
      }
      await c.env.CACHE_KV.delete("release:latest");
      c.executionCtx.waitUntil(triggerRebuild(c.env, "admin_release_update"));
    }

    const user = c.get("session")?.user;
    await auditInsert(db, {
      actorUserId: user?.id ?? null,
      action: "release.update",
      entityType: "release",
      entityId: id,
      diff: { after: updates },
    });

    return c.json({ ok: true, data: updated } as const);
  })

  // 14. Audit Log
  .get("/admin/audit", async (c) => {
    const db = c.get("db");
    const logs = await db.select().from(adminAuditLog).orderBy(desc(adminAuditLog.createdAt)).limit(50);

    return c.json({
      ok: true,
      data: { items: logs },
    } as const);
  })

  // Rebuild Triggers
  .post("/admin/rebuild", async (c) => {
    let reason = "admin_manual";
    try {
      const body = await c.req.json<{ reason?: string }>();
      if (body?.reason) reason = body.reason;
    } catch {
      // Body is optional
    }

    const result = await triggerRebuild(c.env, reason);
    return c.json({
      ok: true,
      data: result,
    } as const);
  })
  .get("/admin/rebuild/status", async (c) => {
    const status = await getRebuildStatus(c.env);
    return c.json({
      ok: true,
      data: status,
    } as const);
  })

  // 15. Feedback Triage Queue (01-PRD §F-08, 07 §Phase 10)
  .get("/admin/feedback", async (c) => {
    const db = c.get("db");
    const status = c.req.query("status");
    const type = c.req.query("type");
    const search = c.req.query("search");
    const limit = Math.min(Number(c.req.query("limit") ?? 50), 100);
    const offset = Number(c.req.query("offset") ?? 0);

    const conditions = [];
    if (status && status !== "all") {
      conditions.push(eq(feedbackTickets.status, status as (typeof feedbackTickets.$inferSelect)["status"]));
    }
    if (type && type !== "all") {
      conditions.push(eq(feedbackTickets.type, type as (typeof feedbackTickets.$inferSelect)["type"]));
    }
    if (search && search.trim().length > 0) {
      conditions.push(like(feedbackTickets.title, `%${search.trim()}%`));
    }

    const rows = await db
      .select({
        id: feedbackTickets.id,
        publicNumber: feedbackTickets.publicNumber,
        draftId: feedbackTickets.draftId,
        type: feedbackTickets.type,
        title: feedbackTickets.title,
        bodyMd: feedbackTickets.bodyMd,
        appVersion: feedbackTickets.appVersion,
        windowsVersion: feedbackTickets.windowsVersion,
        severity: feedbackTickets.severity,
        status: feedbackTickets.status,
        isPublic: feedbackTickets.isPublic,
        voteCount: feedbackTickets.voteCount,
        crashLogKey: feedbackTickets.crashLogKey,
        screenshotKey: feedbackTickets.screenshotKey,
        contactPrivate: feedbackTickets.contactPrivate,
        screenshotPublicKey: feedbackTickets.screenshotPublicKey,
        reporterUserId: feedbackTickets.reporterUserId,
        reportedMerchantId: feedbackTickets.reportedMerchantId,
        duplicateOfId: feedbackTickets.duplicateOfId,
        resolvedInReleaseId: feedbackTickets.resolvedInReleaseId,
        releaseVersion: releases.version,
        adminResponseMd: feedbackTickets.adminResponseMd,
        adminRespondedAt: feedbackTickets.adminRespondedAt,
        createdAt: feedbackTickets.createdAt,
        updatedAt: feedbackTickets.updatedAt,
      })
      .from(feedbackTickets)
      .leftJoin(releases, eq(feedbackTickets.resolvedInReleaseId, releases.id))
      .where(conditions.length > 0 ? and(...conditions) : undefined)
      .orderBy(desc(feedbackTickets.createdAt))
      .limit(limit)
      .offset(offset);

    const items = await Promise.all(
      rows.map(async (ticket) => {
        let crashLogUrl: string | null = null;
        let screenshotPrivateUrl: string | null = null;
        if (ticket.crashLogKey) {
          crashLogUrl = await presignGet(c.env, ticket.crashLogKey, 120);
        }
        if (ticket.screenshotKey) {
          screenshotPrivateUrl = await presignGet(c.env, ticket.screenshotKey, 120);
        }
        return {
          ...ticket,
          formattedNumber: formatTicketNumber(ticket.publicNumber),
          crashLogUrl,
          screenshotPrivateUrl,
        };
      }),
    );

    return c.json({
      ok: true,
      data: { items },
    } as const);
  })

  .patch("/admin/feedback/:id", async (c) => {
    const db = c.get("db");
    const id = c.req.param("id");
    const ticket = await db.select().from(feedbackTickets).where(eq(feedbackTickets.id, id)).get();
    if (!ticket) throw new ApiError("NOT_FOUND");

    const raw = await c.req.json().catch(() => null);
    const parsed = FeedbackAdminUpdateSchema.safeParse(raw);
    if (!parsed.success) throw new ApiError("VALIDATION_FAILED");

    const updates: Partial<typeof feedbackTickets.$inferInsert> = {
      updatedAt: new Date(),
    };

    const d = parsed.data;
    if (d.status !== undefined) updates.status = d.status;
    if (d.severity !== undefined) updates.severity = d.severity;
    if (d.adminResponseMd !== undefined) {
      updates.adminResponseMd = d.adminResponseMd;
      updates.adminRespondedAt = new Date();
    }
    if (d.duplicateOfId !== undefined) updates.duplicateOfId = d.duplicateOfId;
    if (d.resolvedInReleaseId !== undefined) updates.resolvedInReleaseId = d.resolvedInReleaseId;
    if (d.isPublic !== undefined)
      updates.isPublic = d.isPublic && !["question", "listing_report"].includes(ticket.type);

    // Approve screenshot: copy object to public bucket
    if (d.approveScreenshot && ticket.screenshotKey && !ticket.screenshotPublicKey) {
      const ext = ticket.screenshotKey.split(".").pop() ?? "png";
      const publicKey = `media/screenshots/${ticket.id}/${crypto.randomUUID()}.${ext}`;
      if (c.env.UPLOADS && c.env.PUBLIC) {
        const obj = await c.env.UPLOADS.get(ticket.screenshotKey);
        if (obj) {
          await c.env.PUBLIC.put(publicKey, obj.body, {
            httpMetadata: obj.httpMetadata,
          });
          updates.screenshotPublicKey = publicKey;
        }
      } else {
        updates.screenshotPublicKey = publicKey;
      }
    }

    await db.update(feedbackTickets).set(updates).where(eq(feedbackTickets.id, id));

    const user = c.get("session")?.user;
    await auditInsert(db, {
      actorUserId: user?.id ?? null,
      action: "feedback.update",
      entityType: "ticket",
      entityId: id,
      diff: { after: d },
    });

    const updated = await db
      .select({
        id: feedbackTickets.id,
        publicNumber: feedbackTickets.publicNumber,
        status: feedbackTickets.status,
        severity: feedbackTickets.severity,
        isPublic: feedbackTickets.isPublic,
        screenshotPublicKey: feedbackTickets.screenshotPublicKey,
        adminResponseMd: feedbackTickets.adminResponseMd,
        adminRespondedAt: feedbackTickets.adminRespondedAt,
        duplicateOfId: feedbackTickets.duplicateOfId,
        resolvedInReleaseId: feedbackTickets.resolvedInReleaseId,
        updatedAt: feedbackTickets.updatedAt,
      })
      .from(feedbackTickets)
      .where(eq(feedbackTickets.id, id))
      .get();

    if (
      updated?.status === "shipped" &&
      updated.resolvedInReleaseId &&
      ticket.reporterUserId &&
      ticket.type === "bug" &&
      (ticket.status !== "shipped" || ticket.resolvedInReleaseId !== updated.resolvedInReleaseId)
    ) {
      c.executionCtx.waitUntil(
        notifyReporter(
          c.env,
          ticket.reporterUserId,
          updated.resolvedInReleaseId,
          formatTicketNumber(ticket.publicNumber),
        ),
      );
    }
    return c.json({
      ok: true,
      data: {
        ...updated,
        formattedNumber: updated ? formatTicketNumber(updated.publicNumber) : null,
      },
    } as const);
  })

  // 12. Donation Payment Settings
  .get("/admin/donations/settings", async (c) => {
    const options = await getDonationPaymentOptions(c.env.CACHE_KV, c.env);
    return c.json({ ok: true, data: options });
  })
  .put("/admin/donations/settings", async (c) => {
    const body = await c.req.json().catch(() => null);
    const parsed = DonationPaymentOptionsSchema.safeParse(body);
    if (!parsed.success) {
      return c.json({ ok: false, error: "INVALID_BODY", details: parsed.error.issues }, 400);
    }

    const previous = await c.env.CACHE_KV.get("settings:donation_payment_options", "json");
    await c.env.CACHE_KV.put("settings:donation_payment_options", JSON.stringify(parsed.data));

    const db = c.get("db");
    const user = c.get("session")?.user;
    await auditInsert(db, {
      actorUserId: user?.id ?? null,
      action: "update_payment_settings",
      entityType: "donation",
      diff: { before: previous, after: parsed.data },
    });

    return c.json({ ok: true, data: parsed.data });
  })

  // 13. Admin Donations Queue
  .get("/admin/donations", async (c) => {
    const db = c.get("db");
    const statusParam = c.req.query("status") ?? "pending_review";
    const page = Math.max(1, Number(c.req.query("page") ?? 1));
    const pageSize = Math.max(1, Math.min(100, Number(c.req.query("pageSize") ?? 20)));

    const whereClause =
      statusParam && statusParam !== "all" ? eq(donations.status, statusParam as DonationStatus) : undefined;

    const orderClause =
      statusParam === "pending_review" ? asc(donations.createdAt) : desc(donations.createdAt);

    const [items, totalResult] = await Promise.all([
      db
        .select({
          id: donations.id,
          referenceCode: donations.referenceCode,
          method: donations.method,
          amountCents: donations.amountCents,
          currency: donations.currency,
          displayName: donations.displayName,
          isAnonymous: donations.isAnonymous,
          publicMessage: donations.publicMessage,
          messageApproved: donations.messageApproved,
          showAmountPublicly: donations.showAmountPublicly,
          contactPrivate: donations.contactPrivate,
          slipKey: donations.slipKey,
          slipMime: donations.slipMime,
          slipSize: donations.slipSize,
          txnReference: donations.txnReference,
          merchantId: donations.merchantId,
          shopName: merchants.shopName,
          status: donations.status,
          reviewedBy: donations.reviewedBy,
          reviewedAt: donations.reviewedAt,
          rejectionReason: donations.rejectionReason,
          createdAt: donations.createdAt,
          updatedAt: donations.updatedAt,
        })
        .from(donations)
        .leftJoin(merchants, eq(donations.merchantId, merchants.id))
        .where(whereClause)
        .orderBy(orderClause)
        .limit(pageSize)
        .offset((page - 1) * pageSize),
      db.select({ n: count() }).from(donations).where(whereClause),
    ]);

    return c.json({
      ok: true,
      data: {
        items,
        total: totalResult[0]?.n ?? 0,
        page,
        pageSize,
      },
    });
  })

  // 14. Admin Presigned Slip Preview
  .get("/admin/donations/:id/slip-url", async (c) => {
    const id = c.req.param("id");
    const db = c.get("db");

    const donation = await db
      .select({
        slipKey: donations.slipKey,
        slipMime: donations.slipMime,
        slipSize: donations.slipSize,
      })
      .from(donations)
      .where(or(eq(donations.id, id), eq(donations.referenceCode, id)))
      .get();

    if (!donation || !donation.slipKey) {
      throw new ApiError("NOT_FOUND");
    }

    const url = await presignGet(c.env, donation.slipKey, 120);
    return c.json({
      ok: true,
      data: {
        url,
        mime: donation.slipMime,
        size: donation.slipSize,
      },
    });
  })

  // 15. Approve Donation & Activate Gold Supporter
  .post("/admin/donations/:id/approve", async (c) => {
    const id = c.req.param("id");
    const body = (await c.req.json().catch(() => ({}))) as { messageApproved?: boolean };
    const db = c.get("db");
    const user = c.get("session")?.user;

    const donation = await db
      .select()
      .from(donations)
      .where(or(eq(donations.id, id), eq(donations.referenceCode, id)))
      .get();

    if (!donation) {
      throw new ApiError("NOT_FOUND");
    }

    const messageApproved = Boolean(body.messageApproved);
    const now = new Date();

    await db
      .update(donations)
      .set({
        status: "approved",
        messageApproved,
        reviewedBy: user?.id ?? null,
        reviewedAt: now,
        updatedAt: now,
      })
      .where(eq(donations.id, donation.id));

    if (donation.merchantId) {
      await recomputeSupporter(db, donation.merchantId);
      await bumpGeoVersion(c.env.CACHE_KV, db);
    }

    await c.env.CACHE_KV.delete("donations:summary");

    await auditInsert(db, {
      actorUserId: user?.id ?? null,
      action: "approve",
      entityType: "donation",
      entityId: donation.id,
      diff: {
        before: { status: donation.status },
        after: { status: "approved", messageApproved },
      },
    });

    return c.json({
      ok: true,
      data: {
        id: donation.id,
        status: "approved",
      },
    });
  })

  // 16. Reject Donation
  .post("/admin/donations/:id/reject", async (c) => {
    const id = c.req.param("id");
    const body = (await c.req.json().catch(() => null)) as { reason?: string } | null;
    const reason = typeof body?.reason === "string" ? body.reason.trim() : "";
    if (!reason) {
      return c.json({ ok: false, error: "REASON_REQUIRED" }, 400);
    }

    const db = c.get("db");
    const user = c.get("session")?.user;

    const donation = await db
      .select()
      .from(donations)
      .where(or(eq(donations.id, id), eq(donations.referenceCode, id)))
      .get();

    if (!donation) {
      throw new ApiError("NOT_FOUND");
    }

    const now = new Date();

    await db
      .update(donations)
      .set({
        status: "rejected",
        rejectionReason: reason,
        reviewedBy: user?.id ?? null,
        reviewedAt: now,
        updatedAt: now,
      })
      .where(eq(donations.id, donation.id));

    if (donation.merchantId) {
      const stillSupporter = await recomputeSupporter(db, donation.merchantId);
      if (!stillSupporter) {
        await bumpGeoVersion(c.env.CACHE_KV, db);
      }
    }

    await c.env.CACHE_KV.delete("donations:summary");

    await auditInsert(db, {
      actorUserId: user?.id ?? null,
      action: "reject",
      entityType: "donation",
      entityId: donation.id,
      diff: {
        before: { status: donation.status },
        after: { status: "rejected", reason },
      },
    });

    return c.json({
      ok: true,
      data: {
        id: donation.id,
        status: "rejected",
      },
    });
  })

  // 17. Users Management (01-PRD §F-08, S14)
  .get("/admin/users", async (c) => {
    const db = c.get("db");
    c.header("Cache-Control", "private, no-store");
    const report = exportOptions(c.req.query());
    const search = c.req.query("search");
    const role = c.req.query("role");
    const banned = c.req.query("banned");
    const limit = Math.min(Number(c.req.query("limit") ?? 50), 100);
    const offset = Number(c.req.query("offset") ?? 0);

    const conditions = [];
    if (role && role !== "all") {
      conditions.push(eq(users.role, role as "merchant" | "admin"));
    }
    if (banned && banned !== "all") {
      conditions.push(eq(users.banned, banned === "true"));
    }
    if (search && search.trim().length > 0) {
      const q = `%${search.trim()}%`;
      const sCond = or(like(users.name, q), like(users.email, q));
      if (sCond) conditions.push(sCond);
    }

    if (report) {
      conditions.push(lte(users.createdAt, new Date(report.until)));
      const items = await db
        .select({
          id: users.id,
          name: users.name,
          email: users.email,
          emailVerified: users.emailVerified,
          role: users.role,
          banned: users.banned,
          locale: users.locale,
          createdAt: users.createdAt,
          updatedAt: users.updatedAt,
        })
        .from(users)
        .where(and(...conditions))
        .orderBy(desc(users.createdAt), desc(users.id))
        .limit(250)
        .offset(report.offset);
      if (!report.offset)
        await auditInsert(db, {
          actorUserId: c.get("session")?.user.id ?? null,
          action: "users.export_" + report.format,
          entityType: "user",
          diff: { note: "Started account export" },
        });
      return c.json({ ok: true, data: { items, until: report.until } });
    }
    const whereClause = conditions.length > 0 ? and(...conditions) : undefined;

    const [items, totalResult] = await Promise.all([
      db
        .select({
          id: users.id,
          name: users.name,
          email: users.email,
          emailVerified: users.emailVerified,
          image: users.image,
          role: users.role,
          banned: users.banned,
          banReason: users.banReason,
          banExpires: users.banExpires,
          locale: users.locale,
          createdAt: users.createdAt,
          updatedAt: users.updatedAt,
        })
        .from(users)
        .where(whereClause)
        .orderBy(desc(users.createdAt), desc(users.id))
        .limit(limit)
        .offset(offset),
      db.select({ n: count() }).from(users).where(whereClause),
    ]);

    return c.json({
      ok: true,
      data: {
        items,
        total: totalResult[0]?.n ?? 0,
      },
    } as const);
  })

  // 18. Update User (Role, Ban/Unban) (Audited)
  .patch("/admin/users/:id", async (c) => {
    const db = c.get("db");
    const id = c.req.param("id");
    const existing = await db.select().from(users).where(eq(users.id, id)).get();
    if (!existing) throw new ApiError("NOT_FOUND");

    const currentUser = c.get("session")?.user;
    const input = z
      .object({
        role: z.enum(["merchant", "admin"]).optional(),
        banned: z.boolean().optional(),
        banReason: z.string().trim().max(500).nullable().optional(),
        banExpires: z.number().int().positive().max(8640000000000000).nullable().optional(),
      })
      .strict()
      .safeParse(await c.req.json().catch(() => null));
    if (!input.success || (input.data.banned === undefined && input.data.role === undefined))
      throw new ApiError("VALIDATION_FAILED");
    const body = input.data;
    // Prevent demoting or banning oneself
    if (currentUser?.id === id) {
      if (body.role && body.role !== "admin") {
        return c.json({ ok: false, error: "CANNOT_DEMOTE_SELF" }, 400);
      }
      if (body.banned === true) {
        return c.json({ ok: false, error: "CANNOT_BAN_SELF" }, 400);
      }
    }

    const updates: Partial<typeof users.$inferInsert> = { updatedAt: new Date() };
    if (body.role !== undefined) updates.role = body.role;
    if (body.banned !== undefined) {
      updates.banned = body.banned;
      updates.banReason = body.banned ? (body.banReason ?? null) : null;
      updates.banExpires = body.banned && body.banExpires ? new Date(body.banExpires) : null;
    }

    const save = db.update(users).set(updates).where(eq(users.id, id));
    if (body.banned || (body.role && body.role !== existing.role)) {
      await db.batch([save, db.delete(sessions).where(eq(sessions.userId, id))]);
    } else await save;

    await auditInsert(db, {
      actorUserId: currentUser?.id ?? null,
      action: "user.update",
      entityType: "user",
      entityId: id,
      diff: {
        before: { role: existing.role, banned: existing.banned },
        after: { role: updates.role, banned: updates.banned },
      },
    });

    const updated = await db
      .select({
        id: users.id,
        name: users.name,
        email: users.email,
        emailVerified: users.emailVerified,
        image: users.image,
        role: users.role,
        banned: users.banned,
        banReason: users.banReason,
        banExpires: users.banExpires,
        locale: users.locale,
        createdAt: users.createdAt,
        updatedAt: users.updatedAt,
      })
      .from(users)
      .where(eq(users.id, id))
      .get();

    return c.json({
      ok: true,
      data: updated,
    } as const);
  });

function exportOptions(query: Record<string, string>) {
  if (!query.export) return null;
  const format = query.export;
  const offset = Number(query.offset ?? 0);
  const until = Number(query.until ?? Date.now());
  if (
    (format !== "csv" && format !== "xlsx") ||
    !Number.isSafeInteger(offset) ||
    offset < 0 ||
    !Number.isSafeInteger(until) ||
    until <= 0 ||
    until > Date.now()
  )
    throw new ApiError("VALIDATION_FAILED");
  return { offset, until, format };
}
