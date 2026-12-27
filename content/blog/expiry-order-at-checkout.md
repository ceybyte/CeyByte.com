# Why a newer delivery can sell first

A shop receives six cartons of milk on Monday and four more on Thursday. Monday’s cartons expire on 18 January. Thursday’s expire on 12 January. Which ones belong at the front of the shelf?

## Put the shorter date first

CB POS 1.5.0 can track stock by batch. For a batch-tracked product, its automatic allocation uses first expiry, first out (FEFO). In this example, Thursday’s four cartons come first because their expiry date is earlier.

If you sell five cartons, the expected split is four from Thursday’s delivery and one from Monday’s. Five cartons from Monday should remain. That only matches the shelf if the cashier actually hands over the same batches.

![CB POS showing batches approaching their expiry dates](/pos/en-20_expiring_batches.png)

## Record each batch when stock arrives

1. Enable batch tracking for the product.
2. On the goods received note, record the lot number and expiry date from the packaging. Keep different dates separate, even if the barcode is identical.
3. Put the earlier date at the front and check the expiring stock view before the next order.

When two batches have the same expiry date, CB POS uses the earlier receipt first. A batch with no expiry date sorts after dated batches, so leaving a date blank can change the order.

## Count the lots separately

A shelf count of five can look correct even when the wrong batch was sold. During a stocktake, compare the remaining quantity for each lot with the packaging. In the example, finding any cartons dated 12 January is a reason to check the batch records.
