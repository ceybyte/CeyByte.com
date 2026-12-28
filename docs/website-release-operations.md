# CeyByte website release operations

## Guide import

The production deploy workflow uses the three committed PDFs and 51 chapters by default. To enable matching guide imports, set the GitHub Actions secret `CB_POS_GUIDES_READ_TOKEN` to a read-only token scoped to contents of HMAHD/CB-POS. Each deployment reads the current stable version from D1, checks out the matching v-prefixed release tag and imports only the guide sources and PDFs before the web build. Missing tags, mismatched versions, invalid PDFs and incorrect chapter counts stop an enabled import. A change to the POS repository alone does not start a website build. Use the normal release webhook or run Deploy on free.

To check a local release, run `python3 scripts/import-guides.py ../CB-POS 1.5.0` with the appropriate version, then run `bun run build`. The importer writes the guides in the current workspace.

## Optional emails

The Worker uses the existing Resend credentials and configured sender. Enable these settings in the intended Worker environment only.

- Set `RELEASE_ALERT_EMAIL` to a monitored mailbox for actionable release failures. The same reason uses one delivery key per UTC hour.
- Set `REPORTER_FIX_EMAILS` to `enabled` for bug reports linked to verified, active accounts. A shipped ticket must reference a published stable release. Anonymous contacts receive no email. The message includes only the ticket reference, version and release notes link.
- Leave either setting unset to disable that notification. Delivery is best effort. Worker logs record failed requests without message content. Dashboard alerts work independently.

## Merchant photos

Apply the D1 migrations before deploying the Worker. Shop images use the private UPLOADS bucket. Only listed, public and undeleted shops can serve photos through the public ID route. Hiding a shop keeps its photo private. Removing the photo or deleting the account also schedules object deletion. Public directory snapshots can retain hours and location until the cache refreshes. Turning off directions hides the link while the public pin remains.

Production and preview require configured R2 signing credentials for the existing presigned upload flows. The direct upload helper is limited to local development and tests.
