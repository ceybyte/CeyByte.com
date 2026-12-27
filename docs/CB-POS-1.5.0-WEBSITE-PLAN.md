# CeyByte.com for CB POS v1.5.0

Planning draft • 27 December 2026

A shop owner should be able to see the current Windows app, check what changed, download the right installer and decide whether to list their shop. An operator should be able to tell which release is live and recover from a missed update.

Keep the existing Next.js site, Workers API, D1, KV, brand and English, Sinhala and Tamil routes. Preserve the in-progress admin changes on the free branch. Treat the map as the existing opt-in Sri Lanka merchant directory. Record any reported device-specific symptom before changing its UI.

## A. Recover the release and establish the baseline

1. Compare the tagged CB-POS changelog, public cbpos-releases v1.5.0 asset and latest.json with /api/releases/latest, D1, KV, deployed HTML and the actual download response. Record timestamps, version, URL, size and SHA-256. Check webhook deliveries, Worker logs, dispatch results and the deployed commit. Locate the first disagreement. The production failure is still unconfirmed.
2. Reproduce with a local v1.3.0 state and a verified v1.5.0 fixture. Capture the home, features, releases, download, map, forms and admin screens at 390, 768 and 1440 px. Record failing interactions and console errors. Use isolated test data.
3. After B passes, replay through the normal sync path and verify the public installer against the published hash. Keep the previous verified release available for rollback. Never promote a development fixture.

## B. Make the next release automatic

| Evidence in the repositories | Change and proof |
| --- | --- |
| CB-POS .github/workflows/release.yml creates the release before writing latest.json. apps/api/src/routes/webhooks.ts reads the manifest on publication. | Compare event tag with manifest version. Retry a lagging manifest with bounded backoff. Simulate an early webhook, a duplicate and a missing webhook. All must converge on one stable record. |
| apps/api/src/index.ts exports scheduled separately and defaults to app. apps/api/wrangler.jsonc has no cron trigger. | Verify deployed configuration and wire the Worker entry point and schedule explicitly. Propose a 15-minute reconciliation interval. Keep existing blog, donation and geo jobs on their intended schedules. Exercise the deployed handler in staging. |
| apps/api/src/lib/releases-sync.ts stores the ETag before dispatch. An unchanged manifest can bypass a failed rebuild. | Track pending publication separately from import. Retry failed dispatch even on 304. Check deployment success against live HTML. Test missing token, failed build and successful retry with no duplicate deploys. |
| packages/shared/src/version.ts pins 1.3.0. scripts/build-content.ts maps min_os to min_version. The checked-in Worker fallback is 0.0.0-dev. | Derive labels, version choices, metadata, release history, installer and checksum from the same validated stable record. Keep historical feedback options. Separate OS requirements from minimum app version. Generate the verified fallback during build and reject development defaults in production. |

Test invalid hashes, URL/version mismatch, older events, edited notes, withdrawn releases and cold caches. Prevent stale cache entries from restoring a withdrawn installer. If no verified release remains, show download unavailable. Run a synthetic subsequent release in staging without editing source. Require agreement across the API, all three locales, admin and download gate within one reconciliation interval plus build time.

## C. Repair the merchant map end to end

Start alongside B after baseline capture. Trace download registration and location selection through consent, moderation, publicMapWhere, geo-cache, /api/merchants/geo, useMerchantGeo, map, list and home teaser.

- **Privacy.** Test a private shop, a public shop, a hidden shop and revoked consent. Inspect actual response fields. Exclude private contacts and unapproved coordinates. Invalidate cached listings on removal. The bundled merchants-geo.json fallback dates from October. Remove it from public failure handling unless its freshness and consent can be guaranteed. Use an unavailable state with retry when live data fails.
- **Location.** Check all 25 districts, city choices, coordinate order, invalid points, duplicate locations and boundaries. Preserve the existing location precision policy. Show the selected public location before opt-in and allow correction without dragging a pin.
- **Browse.** Drive pins, list and filtered totals from one result set. Label nationwide coverage separately. Test district, category, supporter and text filters together, clear filters, clusters, selection in both directions and back navigation. Distinguish no listings from no matches.
- **Mobile.** On phones open with a searchable list and a Map/List switch that retains filters and selection. Keep controls clear of the keyboard and bottom safe area. On desktop pair the list with the map. Test blocked tiles, worker load failure, no WebGL, slow connections and keyboard-only navigation.
- **Acceptance.** Register a consenting test shop, find it in both views, hide it in admin and verify its removal after a warm-cache reload and a simulated outage. Repeat with consent off. Check the teaser count and district totals after refresh.

## D. Improve admin and forms

Build on B and C for release and merchant controls. Reconcile existing edits to users, docs, feedback and merchant details before modifying those files.

- Separate last sync attempt, last successful import and live website version. Show failure reasons and the appropriate retry action. Keep role checks, audit records and duplicate-click protection.
- Give moderators a public preview, consent state, district correction and visibility history. Preserve search and scroll position when closing a merchant. Verify restricted roles cannot change visibility.
- Walk through download, login/OTP, feedback, donation proof and admin editing at 320, 360, 390 and 768 px. Stack fields on phones. Use persistent labels, suitable keyboards, 44 px touch targets, inline errors and focus on the first error. Preserve input through retries. Test uploads, back navigation, double taps and long Sinhala and Tamil labels. Use test delivery and storage.

## E. Show the real product

Can start after A. Use the tagged application with an isolated demo database and the existing CB-POS scripts/capture_* tools. Review each capture for personal data, machine paths and build accuracy. Keep versioned originals and optimized responsive crops with dimensions, translated alt text and a capture inventory.

| Visitor question | Evidence on the page |
| --- | --- |
| What does billing look like? | Lead with the real checkout and one Windows download action. |
| What happens after a power cut? | Show the saved cart and recovery prompt. |
| How do I change prices or manage expiry dates? | Show the Daily Price Board and batch picker. Explain earliest-expiry selection in everyday language. |
| How do I handle a warranty claim? | Show serial lookup and the claims board. Explain which shop settings enable the workflow. |

Use a tap-to-enlarge walkthrough with readable phone crops and ordinary image links as fallback. Check additional claims against the tagged changelog and docs/CBPOS_FACTS.md. Rewrite the home, features, release summary, download help and relevant docs in plain language. Preserve technical release notes. Review translations in context. Future releases update metadata automatically. New marketing claims and screenshots require editorial review.

## F. Launch checks

Run the existing Bun tests, type checks, production build and Playwright journeys. Run Design Taste page and app inspections separately on the production preview. Compare before and after at all three widths, review screenshots, keyboard access and reduced motion, then repeat failed checks. Verify staging with test accounts before deployment. Record the previous deployment and verified release, monitor the first scheduled reconciliation and roll back the affected layer if the installer, consent or form checks fail.

## Implementation notes, 27 December

A public read showed v1.5.0 in the manifest and /api/releases/latest while the English homepage displayed v1.3.0. GitHub's installer asset and the API agreed on 94,483,050 bytes and the SHA-256. The deployment build used local content. Production builds now request remote D1 and check all three homepages against the API after deployment. This still requires working production D1 and GitHub dispatch credentials. The sync ETag records successful dispatch. A failed deployment after dispatch needs a workflow rerun.

The merchant directory remains opt-in. The dashboard links to a filtered map. The browser no longer substitutes a bundled seed list during outages. To check consent end to end in staging, use a disposable shop and verify that hiding the listing removes it from the public data, including after a cache hit.

The homepage uses CB POS guide screenshots in apps/web/public/pos. Checkout, the price board, expiring stock and warranty claims come from the guide capture workflow. Recovery comes from the autosave dialog with demo data. Review the images when the corresponding app screens change. Keep interface copy separate from release metadata.

Before publishing, test a valid Turnstile submission on the configured host, authenticated user roles, withdrawal and rollback, and an actual scheduled sync through the deploy workflow. Avoid sending test submissions to merchants.
