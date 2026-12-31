# Release checks

The fixes are implemented in apps/web/src on codex/seo-audit. Build the website with the existing guide and social card generation steps. Run bun test src/lib/seo.test.ts in apps/web. After publishing, inspect the source of the installation page in each language. Check that its canonical points to that article and its other languages link back. Test an article image with the Facebook Sharing Debugger. Verify the public sitemap against local.csv before submitting.

TO CONFIRM — Google-selected canonicals, organic keyword rankings, field loading performance and merchant consent.
