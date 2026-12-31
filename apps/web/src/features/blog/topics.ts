// Each group follows a shop task. Order the closest follow-ups first.
const tasks = [
  [
    "choose-free-pos",
    "pos-cost-sri-lanka",
    "free-or-paid-pos",
    "why-cb-pos-is-free-forever",
    "why-i-built-cb-pos",
  ],
  ["grocery-existing-pc", "choose-receipt-hardware", "scanner-and-printer", "choose-free-pos"],
  ["offline-vs-cloud-pos", "second-billing-counter", "encrypted-shop-backups", "free-or-paid-pos"],
  ["move-credit-book", "customer-credit", "find-old-receipt"],
  ["cash-card-one-bill", "close-a-cash-drawer", "recover-an-unfinished-bill", "first-shift-permissions"],
  ["find-old-receipt", "supplier-warranty-returns", "first-shift-permissions"],
  ["check-excel-import", "buy-by-the-carton-sell-by-the-piece", "two-price-lists", "daily-price-board"],
  ["reorder-before-delivery", "short-delivery-check", "count-a-shelf", "profit-and-stock-value"],
  ["pharmacy-batch-setup", "expiry-order-at-checkout", "short-delivery-check", "count-a-shelf"],
  ["profit-and-stock-value", "two-price-lists", "how-cb-pos-works-out-vat-and-sscl-from-mrp"],
  ["shop-story-perera-grocery", "grocery-existing-pc", "daily-price-board"],
];

export function taskLinks(slug: string) {
  return [...new Set(tasks.filter((group) => group.includes(slug)).flat())].filter((key) => key !== slug);
}

export const chapterExamples: Record<string, string[]> = {
  install: ["choose-free-pos", "grocery-existing-pc"],
  "setup-wizard": ["pos-cost-sri-lanka", "free-or-paid-pos"],
  "receipt-printer": ["choose-receipt-hardware", "scanner-and-printer"],
  "lan-sync-or-network-mode": ["offline-vs-cloud-pos", "second-billing-counter"],
  "backup-and-restore": ["encrypted-shop-backups"],
  checkout: ["cash-card-one-bill", "recover-an-unfinished-bill"],
  shifts: ["close-a-cash-drawer"],
  "product-catalog": ["check-excel-import", "buy-by-the-carton-sell-by-the-piece"],
  "stock-control": ["count-a-shelf", "reorder-before-delivery", "pharmacy-batch-setup"],
  "purchase-orders": ["short-delivery-check"],
  "credit-and-loyalty": ["move-credit-book", "customer-credit"],
  pricing: ["two-price-lists", "daily-price-board"],
  "warranty-claims": ["supplier-warranty-returns"],
  invoices: ["find-old-receipt"],
  reports: ["profit-and-stock-value"],
  "users-and-roles": ["first-shift-permissions"],
};
