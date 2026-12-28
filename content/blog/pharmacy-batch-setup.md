# Set up batch and expiry tracking for a pharmacy

Two boxes can share a barcode and have different expiry dates. Recording each delivery as a separate batch keeps those dates visible.

## Receive each batch separately

Enable batch tracking for the product. At receiving, compare each batch number and expiry date with the packaging. Enter the expiry as MM/YY. CB POS records the last day of that month. Check the quantity and MRP for each lot before accepting the delivery.

## Check which pack leaves the shelf

CB POS uses first-expiry, first-out ordering. Compare the proposed batch with the pack at the counter. A mismatch can leave the stock report showing the wrong batch.

## Review short-dated stock

Open the expiring batches view and start with the 30-day filter. Compare batch numbers and quantities with the shelf, then check the 60-day and 90-day views to plan supplier follow-ups. Review expired stock separately using your pharmacy’s handling procedures.

[Read the full CB POS guide](/en/docs/products-inventory/stock-control/).
