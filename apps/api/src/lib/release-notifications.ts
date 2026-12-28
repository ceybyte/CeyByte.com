import { log } from "./log";
import type { SyncResult } from "./releases-sync";

type NotificationEnv = Env & { RELEASE_ALERT_EMAIL?: string; REPORTER_FIX_EMAILS?: string };

async function send(env: NotificationEnv, to: string, subject: string, text: string, key: string) {
  if (!env.RESEND_API_KEY) return;
  try {
    const response = await fetch("https://api.resend.com/emails", {
      method: "POST",
      headers: {
        authorization: "Bearer " + env.RESEND_API_KEY,
        "content-type": "application/json",
        "Idempotency-Key": key,
      },
      body: JSON.stringify({ from: env.EMAIL_FROM, to, subject, text }),
      signal: AbortSignal.timeout(5000),
    });
    if (!response.ok) log.warn("release_email_failed", { status: response.status });
  } catch {
    log.warn("release_email_unavailable", {});
  }
}

export async function alertReleaseFailure(env: NotificationEnv, result: SyncResult) {
  if (
    !env.RELEASE_ALERT_EMAIL ||
    !result.reason ||
    result.reason === "not_modified" ||
    result.reason === "manifest_pending"
  )
    return;
  await send(
    env,
    env.RELEASE_ALERT_EMAIL,
    "CB POS release needs attention",
    `Release synchronization reported ${result.reason}. Review the last check and retry at ${env.SITE_URL}/admin/.`,
    `release-${result.reason}-${Math.floor(Date.now() / 3600000)}`,
  );
}

export async function notifyReporter(
  env: NotificationEnv,
  userId: string,
  releaseId: string,
  number: string,
) {
  if (env.REPORTER_FIX_EMAILS !== "enabled" || !env.RESEND_API_KEY) return;
  const row = await env.DB.prepare(
    "SELECT u.email,r.version FROM users u CROSS JOIN releases r WHERE u.id=? AND u.email_verified=1 AND u.banned=0 AND r.id=? AND r.is_yanked=0 AND r.channel='stable' AND r.published_at<=?",
  )
    .bind(userId, releaseId, Date.now())
    .first<{ email: string; version: string }>();
  if (!row) return;
  await send(
    env,
    row.email,
    `CB POS update for ${number}`,
    `Your report ${number} was marked fixed in CB POS v${row.version}. Read the release notes at ${env.SITE_URL}/en/releases/.`,
    `fixed-${number}-${releaseId}`,
  );
}
