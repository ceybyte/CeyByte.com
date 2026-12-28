INSERT INTO blog_posts (id,translation_key,locale,slug,title,excerpt,body_md,tags,status,reading_minutes,published_at,created_at,updated_at) VALUES ('guide-customer-credit', 'customer-credit', 'en', 'customer-credit', 'How to record a part payment in the credit book', 'A customer owes Rs. 4,800 and brings Rs. 2,000. Here’s how to record the payment and check the remaining Rs. 2,800.', '## Start with the right account

Open Customers and check the customer’s name and outstanding balance. If two customers share a name, compare their details before you select **Receive Payment**. You can also open it from the customer’s ledger.

Enter 2,000. Leave **Pay Full** alone for a partial payment. Choose the method the customer used. For a transfer or cheque, add the reference so you can find the payment later.

## Check the ledger together

Select **Record Payment** and reopen the ledger. With no other transactions, the outstanding balance should be Rs. 2,800. If it differs, review recent sales and payments before entering anything else.

A credit limit controls how much someone can owe. Payment terms control when the balance is due. Check both before extending more credit.

[Read the full CB POS guide](/en/docs/customers/credit-and-loyalty/).', '["guides"]', 'published', 1, 1798426800000, 1798426800000, 1798426800000) ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id,translation_key,locale,slug,title,excerpt,body_md,tags,status,reading_minutes,published_at,created_at,updated_at) VALUES ('guide-second-billing-counter', 'second-billing-counter', 'en', 'second-billing-counter', 'Add a second billing counter over the shop network', 'Keep your main computer as the hub and give each extra till its own ID. Plan a short break for restarting both computers.', '## At the main computer

Open **Settings → Network → LAN Sync**. Choose **Main PC (Hub)**. Note its local IP address and port. The default port is 5555. Set a strong shared secret and keep it with the person responsible for the tills.

## At the second counter

Choose **Terminal (Connect to Main)**. Assign a unique ID such as TILL-2. Enter the main computer’s local address and port, then enter the same shared secret.

Select **Test Sync Connection**. Once it succeeds, choose **Save All** and restart both computers. Check that the main computer lists the new terminal before serving customers.

If the test fails, check that both computers are on the same private network and that the address and port match. Keep the service confined to the shop network.

[Read the full CB POS guide](/en/docs/backup-restore/network-and-backup/).', '["guides"]', 'published', 1, 1798426860000, 1798426860000, 1798426860000) ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id,translation_key,locale,slug,title,excerpt,body_md,tags,status,reading_minutes,published_at,created_at,updated_at) VALUES ('guide-supplier-warranty-returns', 'supplier-warranty-returns', 'en', 'supplier-warranty-returns', 'Track a warranty claim from the counter to the supplier', 'When a customer asks where their phone is, the supplier dispatch reference can be more useful than the original receipt.', '## Match the unit to the sale

Find the original sale and compare the serial number or IMEI with the device in front of you. Check the warranty attached to that sale. A policy edited this week may differ from the one the customer bought.

## Record each handover

Open the claim and describe the fault in the customer’s words. When sending the item to the supplier, record the dispatch reference. Use the same claim for later updates so staff can read the full history.

Review **At Supplier** when a customer calls. **Overdue at Supplier** highlights items waiting longer than 14 days. Follow up with the reference, record the reply and tell the customer what happens next.

[Read the full CB POS guide](/en/docs/warranty/warranty-claims/).', '["guides"]', 'published', 1, 1798426920000, 1798426920000, 1798426920000) ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id,translation_key,locale,slug,title,excerpt,body_md,tags,status,reading_minutes,published_at,created_at,updated_at) VALUES ('guide-encrypted-shop-backups', 'encrypted-shop-backups', 'en', 'encrypted-shop-backups', 'Would your backup survive a broken till?', 'A backup saved on the same drive as your shop database can disappear with it. Make a second copy before you need one.', '## Set the shop password

Open **Settings → Data Safety → Backup**. Set a strong backup password. Store it securely away from the till where an authorised owner can recover it. CeyByte cannot recover a forgotten backup password.

## Keep copies in separate places

Keep the working database and two backup copies across at least two kinds of storage. Keep one backup away from the shop. Enable automatic backups on closing CB POS, then check that the newest file carries the expected date.

## Rehearse recovery

On a separate test installation, restore a copy and verify a recent invoice and stock balance. Keep the working till untouched during this check. Repeat the rehearsal when you replace a computer or change the backup routine.

[Read the full CB POS guide](/en/docs/backup-restore/network-and-backup/).', '["guides"]', 'published', 1, 1798426980000, 1798426980000, 1798426980000) ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id,translation_key,locale,slug,title,excerpt,body_md,tags,status,reading_minutes,published_at,created_at,updated_at) VALUES ('guide-profit-and-stock-value', 'profit-and-stock-value', 'en', 'profit-and-stock-value', 'Why the value on your shelves differs from your profit', 'Ten items cost Rs. 80 each and sell for Rs. 100 each. The retail value is Rs. 1,000, but how much have you earned?', '## Before the first sale

Open **Reports → Inventory Valuation**. In this example, the ten items represent Rs. 800 at average cost and Rs. 1,000 at retail. The Rs. 200 difference is a potential margin. All ten items are still on the shelf.

## After selling three

At the same price and cost, sales come to Rs. 300. The three items cost Rs. 240. That leaves Rs. 60 before other costs, discounts and taxes. The remaining seven units carry Rs. 560 at cost.

Open **Profit & Loss Statement** for the sale period with an account that has permission to see profit. Compare the cost of goods sold with sales for those dates. Inventory Valuation answers a different question about what remains in stock.

[Read the full CB POS guide](/en/docs/reports/reports/).', '["guides"]', 'published', 1, 1798427040000, 1798427040000, 1798427040000) ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id,translation_key,locale,slug,title,excerpt,body_md,tags,status,reading_minutes,published_at,created_at,updated_at) VALUES ('guide-scanner-and-printer', 'scanner-and-printer', 'en', 'scanner-and-printer', 'Test your barcode scanner and receipt printer before opening', 'Use one familiar product and a test print to isolate problems before a queue forms.', '## Test the scanner first

Pick a product with a barcode already saved in the catalogue. Scan it into the checkout search field. Compare the digits with the package, then check the product and price. If the digits match but nothing appears, check the catalogue entry before changing scanner settings. Clear the test cart.

## Choose the printer connection

Open the hardware settings. Choose **Windows / System Spooler** for a printer installed with its Windows driver. Use **Network IP** for an Ethernet printer, or **Direct USB** for a compatible directly connected device.

Check the receipt preview, then print a test slip. Look at the right edge of the totals, the shop name and any Sinhala or Tamil text. If the preview looks correct but the paper does not, verify the printer selection, paper width and thermal font.

[Read the full CB POS guide](/en/docs/hardware/settings/).', '["guides"]', 'published', 1, 1798427100000, 1798427100000, 1798427100000) ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id,translation_key,locale,slug,title,excerpt,body_md,tags,status,reading_minutes,published_at,created_at,updated_at) VALUES ('guide-pharmacy-batch-setup', 'pharmacy-batch-setup', 'en', 'pharmacy-batch-setup', 'Set up batch and expiry tracking for a pharmacy', 'Two boxes can share a barcode and have different expiry dates. Recording each delivery as a separate batch keeps those dates visible.', '## Receive each batch separately

Enable batch tracking for the product. At receiving, compare each batch number and expiry date with the packaging. Enter the expiry as MM/YY. CB POS records the last day of that month. Check the quantity and MRP for each lot before accepting the delivery.

## Check which pack leaves the shelf

CB POS uses first-expiry, first-out ordering. Compare the proposed batch with the pack at the counter. A mismatch can leave the stock report showing the wrong batch.

## Review short-dated stock

Open the expiring batches view and start with the 30-day filter. Compare batch numbers and quantities with the shelf, then check the 60-day and 90-day views to plan supplier follow-ups. Review expired stock separately using your pharmacy’s handling procedures.

[Read the full CB POS guide](/en/docs/products-inventory/stock-control/).', '["guides"]', 'published', 1, 1798427160000, 1798427160000, 1798427160000) ON CONFLICT DO NOTHING;
