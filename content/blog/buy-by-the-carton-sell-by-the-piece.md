# Buy by the carton, sell by the piece

The supplier’s invoice says five cases of soap. You sell soap by the bar. Here’s how to receive the delivery in CB POS so the till has 120 bars available to sell.

## Set the pack size once

Check the packaging first. In this example a case holds 24 bars. In **Product Editor**, set the selling unit to pieces, the **Purchase Unit** to cases and the **Conversion Factor** to 24.

That factor tells CB POS how many pieces to add for each case you receive. Check it again if the supplier changes the pack size.

## Enter the delivery as it arrived

![Purchasing screen in CB POS showing the Goods Received tab and New GRN button](/pos/en-goods-received.png)

1. Go to **Purchasing**, open **Goods Received** and choose **New GRN**. GRN stands for goods received note.
2. Select the supplier. If you placed a purchase order in CB POS, use **Load** beside **Receive against Order**. Enter the supplier’s invoice number in **Ref #**.
3. Enter five cases at Rs. 3,840 per case. Check the quantity and cost before choosing **Commit Stock**.

Five cases cost Rs. 19,200. With 24 bars in each case, that’s **120 bars at Rs. 160 each** for this delivery. The Rs. 160 is your purchase cost per bar. You still choose the selling price.

## What if only four cases arrive?

Enter four cases, even if the order says five. That adds 96 bars. Entering 96 in the cases field would multiply the quantity by 24 again.

When you receive against a purchase order, CB POS shows discrepancies before saving. Check the delivery against the invoice and confirm the quantity you actually received. The order stays **Partly Received** for the outstanding case.

For the full procedure, see chapter 7 of the CB POS 1.5.0 User Guide, page 24.
