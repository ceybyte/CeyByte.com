INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-why-i-built-cb-pos', 'why-i-built-cb-pos', 'en', 'why-i-built-cb-pos', 'Why I built CB POS for Sri Lankan shop owners', 'I’m Akash Hasendra, the solo developer behind CB POS. I’ve spent about two years planning and building it. From the beginning, I wanted someone opening a shop in Sri Lanka to be able to cross one expense off their list for good.', 'Before you make your first sale, you’ve already spent money on stock, shelves and probably a deposit on the premises. If you have a Windows computer on the counter, I think you should be able to put it to work without having to buy a POS licence too.

There are plenty of people selling POS systems in Sri Lanka. So why did I spend two years making another one?

## What I wanted a small shop to have

Think about a customer who buys a few things on credit, pays part of the balance a week later and asks how much they still owe. You can keep that in a notebook. Plenty of people do. But if someone else is minding the shop that afternoon, they need to find the right page and make sense of your handwriting while the next customer waits.

That’s where I think software earns its place on the counter. The person serving the customer should be able to look up the balance, record the payment and carry on. A family shop needs that just as much as a large retailer does.

When I talk about helping Sri Lanka’s economy go digital, this is the scale I’m thinking about. One shop owner decides it’s worth moving a credit book onto a computer. Another starts checking what’s in stock before placing an order. The cost of a software licence shouldn’t decide who gets to do that.

## We have a stable release

CB POS 1.5.0 is out. It runs offline on Windows, and you can use it in Sinhala, Tamil or English. You can [download CB POS](/en/download/) and keep using it without a subscription. My commitment is to keep CB POS free, including future updates.

I’m proud to have reached this point on my own. I also know there are things I’ll miss because I don’t stand behind your counter every day.

## Tell me what happens in your shop

If you have to reach for a notebook halfway through a sale, I’d like to know why. What were you trying to do? Where did you get stuck? What did you end up writing down?

[Send me feedback](/en/feedback/new/) in your own words. A made-up example is fine. Please leave out customers’ names and phone numbers.

I’ll keep working on CB POS, and your answers will help me decide what to fix and what to build next. If a change saves you a few minutes at closing time, there’s a good chance another shop owner somewhere in Sri Lanka could use it too.

Thank you for giving something I built a place in your shop.', NULL, '["stories"]', 'published', 3, 1798390800000, 1798390800000, 1798390800000) ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-close-a-cash-drawer', 'close-a-cash-drawer', 'en', 'close-a-cash-drawer', 'Why is the cash drawer Rs. 1,200 short?', 'You count Rs. 21,800 at closing time. CB POS expects Rs. 23,000. Before you count the drawer a third time, think back to the last delivery. Did anyone pay the driver in cash?', '## Follow the money through one shift

Suppose you opened with Rs. 5,000 in change and took Rs. 18,000 in cash sales. A further Rs. 4,000 came in by card. The card payment counts towards sales, but it never went into the drawer.

That leaves Rs. 23,000 in expected cash. If you handed Rs. 1,200 to the bakery driver, the drawer should now hold **Rs. 21,800**.

Record that payment as **Cash Out** when you make it, with a reason such as “Bread delivery”. Use **Cash In** for extra change you bring to the till during the shift. If you only need a mid-day check, print an **X-Read**. You can keep selling afterwards.

## Close the shift in CB POS

1. Open the shift window and choose **End Shift**.
2. Count the notes and coins, including the opening float. Enter what you counted. CB POS keeps the expected total out of sight during this step.
3. Select **Next** to compare the actual and expected amounts.

![Count Cash screen in CB POS, with separate fields for each note denomination](/pos/en-shift-count.png)

If there’s a difference, check the Cash Out entries against the delivery slips. Look under the coin tray too. If the difference remains, select a reason and write down what you found. Keep the count accurate even if you can’t explain the shortage yet.

Choose **Close Shift & Print** for the Z-Report. If the printer runs out of paper after CB POS confirms the shift is closed, you can retry printing or continue without a printout. Take the backup when prompted.

For the full procedure, see chapter 4 of the CB POS 1.5.0 User Guide, pages 11–12.', '/pos/en-shift-count.png', '["guides"]', 'published', 2, 1798387200000, 1798387200000, 1798387200000) ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-buy-by-the-carton-sell-by-the-piece', 'buy-by-the-carton-sell-by-the-piece', 'en', 'buy-by-the-carton-sell-by-the-piece', 'Buy by the carton, sell by the piece', 'The supplier’s invoice says five cases of soap. You sell soap by the bar. Here’s how to receive the delivery in CB POS so the till has 120 bars available to sell.', '## Set the pack size once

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

For the full procedure, see chapter 7 of the CB POS 1.5.0 User Guide, page 24.', '/pos/en-goods-received.png', '["guides"]', 'published', 2, 1798387200000, 1798387200000, 1798387200000) ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-recover-an-unfinished-bill', 'recover-an-unfinished-bill', 'en', 'recover-an-unfinished-bill', 'How to recover an unfinished bill after a power cut', 'The till goes dark halfway through a sale. When the computer starts again, check what CB POS saved before you scan the basket a second time.', '## Start at the same till

Open CB POS 1.5.0 on the terminal where you started the bill. Each till keeps its own unfinished cart. If CB POS finds one, the **Unfinished Bill Found** window shows the saved time, item count and total.

![The CB POS recovery window showing the saved bill and the choice to continue or discard](/pos/en-recovery.png)

Compare those details with the basket in front of you. If the time is from yesterday or the total looks unfamiliar, ask the previous cashier before discarding anything.

## Continue the sale

1. Choose **Continue** or press **Enter**.
2. Check the last items you scanned. If you remember scanning two packets and the bill shows one, check the quantity before scanning again.
3. Review any discounts and compare the total with what you quoted the customer.

If the power failed during payment, check the receipt history and payment terminal before taking payment again. The recovery prompt tells you about the cart. It cannot confirm whether a card payment went through.

## When to discard a cart

Choose **Discard** only after you have established that nobody needs the unfinished bill. The next prompt asks for confirmation because discarding permanently deletes the saved cart.

If you see **Autosave temporarily unavailable**, check the database connection. Until autosave works again, keep a separate record of any sale you may need to reconstruct.', '/pos/en-recovery.png', '["guides", "releases"]', 'published', 2, 1798329600000, 1798329600000, 1798329600000) ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-daily-price-board', 'daily-price-board', 'en', 'daily-price-board', 'Change daily prices and print matching shelf labels', 'When a supplier changes the price of onions, the cashier and the person replacing shelf labels need the same figure. The Daily Price Board in CB POS 1.5.0 lets you update both from one screen.', '## Choose which products appear

Open an item in Product Editor and enable **Price Changes Often (Daily Price Board)**. Repeat for the products you review each morning. Leave products with stable prices off the list so you can work through it quickly.

Press **F11** to open the board. If it is empty, check that you saved the flag on at least one product.

![Daily Price Board with product names, barcodes and current and new prices](/pos/en-28_price_board.png)

## Work through a delivery

Suppose a kilo of onions now sells for Rs. 320 and a 500 g pack sells for Rs. 175. If you sell both, filter for onions and check the barcode on each row. Enter the two selling prices separately in **New Price**.

Compare each entry with **Current Price** and check the changed count. For this example you should see two changes.

- Choose **Save Prices** or press **Enter** to update the till.
- Choose **Save & Print Labels** if you also need replacement labels.

Replace the old shelf labels and scan one of each pack at checkout to check the result.

## If another till changed a price

Reload the board and compare the new current price with the figure you planned to enter. Check with the other cashier before applying the change again.', '/pos/en-28_price_board.png', '["guides", "releases"]', 'published', 2, 1798329600000, 1798329600000, 1798329600000) ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-expiry-order-at-checkout', 'expiry-order-at-checkout', 'en', 'expiry-order-at-checkout', 'Why a newer delivery can sell first', 'A shop receives six cartons of milk on Monday and four more on Thursday. Monday’s cartons expire on 18 January. Thursday’s expire on 12 January. Which ones belong at the front of the shelf?', '## Put the shorter date first

CB POS 1.5.0 can track stock by batch. For a batch-tracked product, its automatic allocation uses first expiry, first out (FEFO). In this example, Thursday’s four cartons come first because their expiry date is earlier.

If you sell five cartons, the expected split is four from Thursday’s delivery and one from Monday’s. Five cartons from Monday should remain. That only matches the shelf if the cashier actually hands over the same batches.

![CB POS showing batches approaching their expiry dates](/pos/en-20_expiring_batches.png)

## Record each batch when stock arrives

1. Enable batch tracking for the product.
2. On the goods received note, record the lot number and expiry date from the packaging. Keep different dates separate, even if the barcode is identical.
3. Put the earlier date at the front and check the expiring stock view before the next order.

When two batches have the same expiry date, CB POS uses the earlier receipt first. A batch with no expiry date sorts after dated batches, so leaving a date blank can change the order.

## Count the lots separately

A shelf count of five can look correct even when the wrong batch was sold. During a stocktake, compare the remaining quantity for each lot with the packaging. In the example, finding any cartons dated 12 January is a reason to check the batch records.', '/pos/en-20_expiring_batches.png', '["guides", "releases"]', 'published', 2, 1798329600000, 1798329600000, 1798329600000) ON CONFLICT DO NOTHING;
