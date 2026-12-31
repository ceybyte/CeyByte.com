# CeyByte.com search audit

31 December 2026 · Sri Lanka · English, Sinhala and Tamil

**The biggest opportunity is getting the guides recognised as separate pages.** All 84 guide articles and 30 other pages point to their language homepage as canonical. For instance, the [installation guide](https://ceybyte.com/en/docs/getting-started/install/) declares /en/. This sends conflicting signals when someone searches for installation help. Google can choose another canonical. Only URL Inspection can confirm what it selected.

## Evidence and limits

Used [Claude SEO](https://github.com/agricidaniel/claude-seo/tree/63e1a59) as an audit framework with a custom crawl of 255 public routes from the export plus seven root, asset and discovery requests. [Requests](requests.csv) includes response codes, timings and destinations. The 198 intended content URLs exclude 57 category, legal redirect and ticket shells. Admin, login, user data and submission flows were outside the crawl. [Live HTML](live.csv) and [local export](local.csv) are separate snapshots. No production deployment, Search Console, field experience data, backlink index, conversion analytics or verified Google rankings. A successful fetch does not establish indexing.

| Check | Live | Local build |
|---|---:|---:|
| Content URLs listed in sitemap | 68/198 | 198/198 |
| Self-canonical | 84/198 | 198/198 |
| Correct en, si, ta and x-default targets in HTML | 84/198 | 198/198 |
| Correct HTML language | 198/198 | 198/198 |
| Exactly one H1 in initial markup | 189/198 | 198/198 |
| Pages referencing missing og-image.png | 195 | 0 |
| Blog pages with unmatched internal paths | 2 | 0 |

## Live assessment

The score is a judgement using the toolkit weights. It is neither a Google metric nor a prediction of rank.

| Area | Weight | Score /100 | Evidence and response |
|---|---:|---:|---|
| Technical | 22% | 45 | All 198 returned HTTP 200. The live sitemap lists 70 URLs including login and feedback submission. Added public translations and guides, excluded private and utility pages, removed synthetic update dates. |
| Content | 23% | 75 | 28 guide articles and 16 posts per language support concrete retail tasks. Verify the Kandy shop story and its 500 daily slips claim with the merchant or label it as an illustration if fictional. Review tax guidance against dated official sources. |
| On-page | 20% | 55 | Wrong language targets mirror the canonical issue. 180 distinct titles. Added localised entry-page metadata, corrected six imported headings and supplied translated download fallback content. |
| Structured data | 10% | 60 | 48 Article, three SoftwareApplication and three FAQPage blocks. Fixed article publisher image, added article language and preview, WebSite and Organization on homepages. No fabricated ratings. Validate rendered pages after deployment. |
| Performance | 10% | 70 | Provisional lab assessment only. Test cold mobile loads on local networks before further optimisation. |
| AI search | 10% | 60 | Public articles render in HTML and robots allows public crawling. Wrong canonicals undermine source identity. Keep concise answers, dates and named sources near claims. No assistant citation share measured. |
| Images | 5% | 60 | No missing alt attributes detected. Alt quality still needs human review. Default share image returned 404. Reused generated blog and guide images. |

**Weighted live assessment 60/100.** See [action plan](ACTION-PLAN.md) for priorities.

## Experience and speed

[Mobile](screenshots/cb390.png) and [desktop](screenshots/cb1440.png) show the English homepage. At 390 px the download button, Windows requirement and size are visible. The screenshot caught the product preview partly loaded. Check its waterfall before changing preload priorities. In [Chrome samples](browser.txt), each row lists viewport width, page, largest contentful paint in milliseconds, cumulative layout shift observed over the sample, document width and resource transfer bytes. No measured overflow in ten samples. English home LCP was 2.564 s on the narrow viewport and 2.528 s on desktop. Later routes shared cache. These single unthrottled browser visits cannot establish field Core Web Vitals or INP.

Median curl time to first byte for content was 0.66 s with a high outlier near 18 s. Repeat from Sri Lanka. The Tamil settings page was 613,390 bytes of HTML. Profile repeated navigation and serialised page data before adding scripts or paid infrastructure.

## Discovery and competition

Web search for free offline Windows POS software in Sri Lanka surfaced [WorkSuite](https://worksuitecloud.com/products/pos/) with a demo, setup steps and explicit free limits, and [BillBook](https://billbook.lk/blog/free-pos-software-sri-lanka/) with a comparison guide. This is a search sample, not a location-controlled Google ranking. CB POS can answer the same purchase questions with a trilingual receipt example, a clear account requirement, supported hardware and a demonstration before sign-in. Keep CeyByte, Ceylon Byte and CB POS roles consistent across official profiles. Independent coverage and backlinks were not verified.

See Google guidance on [canonical URLs](https://developers.google.com/search/docs/crawling-indexing/consolidate-duplicate-urls) and [localised pages](https://developers.google.com/search/docs/specialty/international/localized-versions).
