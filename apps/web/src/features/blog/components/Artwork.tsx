import Image from "next/image";
import type { BlogPost, BlogPreview } from "../types";

const topics = new Map<string, [string, string?, string?]>([
  ["choose-free-pos", ["choose-free-pos"]],
  ["pos-cost-sri-lanka", ["pos-cost-sri-lanka"]],
  ["free-or-paid-pos", ["free-or-paid-pos"]],
  ["move-credit-book", ["move-credit-book"]],
  ["grocery-existing-pc", ["grocery-existing-pc"]],
  ["choose-receipt-hardware", ["choose-receipt-hardware"]],
  ["offline-vs-cloud-pos", ["offline-vs-cloud-pos"]],
  ["check-excel-import", ["check-excel-import"]],
  ["reorder-before-delivery", ["reorder-before-delivery"]],
  ["cash-card-one-bill", ["cash-card-one-bill"]],
  ["first-shift-permissions", ["first-shift-permissions"]],
  ["short-delivery-check", ["short-delivery-check"]],
  ["find-old-receipt", ["find-old-receipt"]],
  ["count-a-shelf", ["count-a-shelf"]],
  ["two-price-lists", ["two-price-lists"]],
  ["why-cb-pos-is-free-forever", ["free", "04_pos_checkout", "CB POS checkout"]],
  ["how-cb-pos-works-out-vat-and-sscl-from-mrp", ["tax", "tax", "Sales and tax settings in CB POS"]],
  ["shop-story-perera-grocery-kandy", ["shop", "05_pos_payment", "Taking a payment at the counter"]],
  ["customer-credit", ["credit", "credit", "Customer accounts and credit in CB POS"]],
  ["second-billing-counter", ["network", "network", "Network settings for connecting billing counters"]],
  ["supplier-warranty-returns", ["warranty", "32_warranty_claims", "Tracking warranty claims in CB POS"]],
  ["encrypted-shop-backups", ["backup", "backup", "Backup and restore options under Data Safety"]],
  ["profit-and-stock-value", ["profit", "reports", "The CB POS reports catalogue"]],
  ["scanner-and-printer", ["scanner", "41_settings_hardware", "Printer settings under Hardware"]],
  ["pharmacy-batch-setup", ["batch", "20_expiring_batches", "Reviewing batch expiry dates in CB POS"]],
  ["why-i-built-cb-pos", ["founder", "04_pos_checkout", "The CB POS checkout screen"]],
  ["close-a-cash-drawer", ["cash"]],
  ["buy-by-the-carton-sell-by-the-piece", ["carton"]],
  ["recover-an-unfinished-bill", ["recover"]],
  ["daily-price-board", ["prices"]],
  ["expiry-order-at-checkout", ["expiry"]],
]);
const fallback = ["founder", "network", "free", "profit", "backup", "credit"];
export function coverPath(post: BlogPreview) {
  const key = post.translationKey || post.slug;
  const index = Array.from(key).reduce((n, c) => (n * 31 + c.charCodeAt(0)) >>> 0, 0) % fallback.length;
  return "/journal/" + ((topics.get(post.slug) ?? topics.get(key))?.[0] ?? fallback[index]) + ".svg";
}
export function Artwork({ post, priority = false }: { post: BlogPreview; priority?: boolean }) {
  return (
    <div className={priority ? "journal-lead overflow-hidden rounded-xl" : "overflow-hidden rounded-xl"}>
      <Image
        alt=""
        src={coverPath(post)}
        width={800}
        height={450}
        unoptimized
        priority={priority}
        className="block aspect-video w-full motion-safe:transition-transform motion-safe:duration-300 motion-safe:group-hover:scale-[1.025]"
      />
    </div>
  );
}
export function ProductFigure({ post }: { post: BlogPost }) {
  if (/<img\b/i.test(post.html)) return null;
  const [, screen, label] = topics.get(post.slug) ?? topics.get(post.translationKey) ?? [];
  const src = post.coverImageKey?.startsWith("/pos/")
    ? post.coverImageKey
    : screen
      ? "/pos/" + (screen === "04_pos_checkout" ? post.locale : "en") + "-" + screen + ".png"
      : null;
  if (!src) return null;
  const caption = post.coverAlt || (post.locale === "si" ? "CB POS බිල්පත් තිරය" : label || "CB POS");
  return (
    <figure className="my-9">
      <a
        href={src}
        target="_blank"
        rel="noopener noreferrer"
        className="bg-surface border-hairline relative block aspect-video cursor-zoom-in overflow-hidden rounded-xl border"
      >
        <Image unoptimized fill src={src} className="object-contain" alt={caption} />
      </a>
      <figcaption className="text-muted mt-3 text-sm">{caption}</figcaption>
    </figure>
  );
}
