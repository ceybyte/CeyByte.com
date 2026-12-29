-- Import the previously file-only catalogue once. Existing drafts and edits win.
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-install-en', 'doc-install', 'en', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'install', 'Install CB POS on Windows', 'Complete guide to downloading, system requirements, and installing CB POS on Windows 10 or 11.', '# Install CB POS on Windows

CB POS is a standalone desktop Point of Sale application designed specifically for Sri Lankan retail businesses. It runs locally on your PC, is completely offline-first, and never requires an ongoing internet connection to bill customers.

## System Requirements

Before running the setup wizard, ensure your computer meets the minimum specifications:

- **Operating System:** Windows 10 (64-bit, version 1809 or higher) or Windows 11. *Note: Legacy Windows 7, 8, and 8.1 are blocked by the installer.*
- **Processor (CPU):** Dual-core 1.6 GHz or faster (Intel Core i3 / AMD Ryzen 3 or higher recommended).
- **Memory (RAM):** 4 GB minimum (8 GB strongly recommended for retail shops with more than 5,000 inventory items).
- **Storage:** 500 MB free hard drive space for software installation and local SQLite database storage.
- **Display Resolution:** 1024 × 768 pixels minimum (1366 × 768 or 1920 × 1080 Full HD recommended for optimal cashier counter layout).
- **Peripherals (Optional):** USB thermal receipt printer (58mm or 80mm), standard USB barcode scanner, and electronic cash drawer with RJ12 trigger cable.

## Installation Steps

:::step{title="Download the official installer"}
Download the setup executable `{{installer}}` directly from the official Ceylon Byte website (`https://ceybyte.com`) or from our verified GitHub Releases repository.
:::

:::step{title="Run the setup wizard with Administrator rights"}
Double-click the downloaded installer. Because CB POS installs system-wide into your program files directory (`C:\Program Files\CB POS`), Windows User Account Control (UAC) will prompt for administrator permission. Click **Yes** to continue.
:::

:::step{title="Choose optional desktop shortcuts"}
The Inno Setup wizard allows you to select whether to create a Desktop icon and whether to automatically launch CB POS whenever Windows starts up. We recommend checking both options for dedicated cashier checkout terminals.
:::

:::step{title="Complete setup and first launch"}
Click **Install**. The setup copies bundled Python runtime dependencies and application binaries in under two minutes. When finished, leave "Launch CB POS" checked and click **Finish**.
:::

:::tip
**Where is your store data saved?**
While the program executable is installed in `C:\Program Files\CB POS`, your private store database (`cbpos.db`), receipt logs, and configuration files live separately in your Windows user profile at `%LOCALAPPDATA%\CB POS`. When you install future updates, the installer automatically detects and preserves your existing database and business records.
:::

## Unattended Deployment for POS Technicians

For IT technicians and POS service providers deploying CB POS across multiple grocery stores or branches, the installer supports Inno Setup silent switches:

```powershell
# Silent install with standard progress bar
.\{{installer}} /SILENT

# Completely quiet install without UI dialogs
.\{{installer}} /VERYSILENT /SUPPRESSMSGBOXES
```

Silent installations suppress the post-installation application launch so you can configure hardware drivers and peripherals first.
', 'published', '0', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-install-si', 'doc-install', 'si', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'install', 'වින්ඩෝස් මත CB POS ස්ථාපනය කිරීම', 'වින්ඩෝස් 10 හෝ 11 මත CB POS බාගත කර ස්ථාපනය කිරීම සඳහා පියවරෙන් පියවර මාර්ගෝපදේශය.', '# වින්ඩෝස් මත CB POS ස්ථාපනය කිරීම

CB POS යනු ශ්‍රී ලංකාවේ සිල්ලර වෙළඳසැල් සඳහාම නිර්මාණය කරන ලද නොමිලේ ලබාදෙන පරිගණක මෘදුකාංගයකි. එය ඔබගේ පරිගණකයේම ක්‍රියාත්මක වන අතර බිල්පත් නිකුත් කිරීම සඳහා අන්තර්ජාල සම්බන්ධතාවක් අවශ්‍ය නොවේ.

## පද්ධති අවශ්‍යතා

ස්ථාපනය කිරීමට පෙර ඔබගේ පරිගණකය පහත අවශ්‍යතා සපුරාලන්නේදැයි පරීක්ෂා කරන්න:

- **මෙහෙයුම් පද්ධතිය:** වින්ඩෝස් 10 (64-bit, අනුවාදය 1809 හෝ ඊට පසු) හෝ වින්ඩෝස් 11. *(පැරණි Windows 7 සහ 8.1 සඳහා සහය නොදක්වයි).*
- **මතකය (RAM):** අවම වශයෙන් 4 GB (විශාල භාණ්ඩ ප්‍රමාණයක් ඇති වෙළඳසැල් සඳහා 8 GB නිර්දේශ කෙරේ).
- **දෘඪ තැටි ඉඩ:** මෘදුකාංගය සහ දත්ත ගබඩාව සඳහා 500 MB නිදහස් ඉඩ.
- **තිර විභේදනය:** අවම වශයෙන් 1024 × 768 පික්සල්.

## ස්ථාපන පියවර

:::step{title="ස්ථාපන ගොනුව බාගත කරන්න"}
නිල Ceylon Byte වෙබ් අඩවියෙන් (`https://ceybyte.com`) `{{installer}}` ගොනුව බාගත කරන්න.
:::

:::step{title="ස්ථාපකය ක්‍රියාත්මක කරන්න"}
බාගත කළ ගොනුව මත double-click කරන්න. පරිපාලක (Administrator) අවසර ඉල්ලා සිටින විට **Yes** තෝරන්න.
:::

:::step{title="කෙටිමං තෝරන්න"}
ඩෙස්ක්ටොප් එකේ කෙටිමඟක් (Desktop shortcut) සහ පරිගණකය ආරම්භ වන විටම CB POS ආරම්භ කිරීමේ විකල්පය තෝරා **Next** ක්ලික් කරන්න.
:::

:::step{title="ස්ථාපනය අවසන් කරන්න"}
මිනිත්තු දෙකකට අඩු කාලයකින් මෘදුකාංගය ස්ථාපනය වී අවසන් වේ. ඉන්පසු **Finish** ක්ලික් කර මෘදුකාංගය විවෘත කරන්න.
:::

:::tip
ඔබගේ සියලුම බිල්පත් සහ තොග දත්ත `%LOCALAPPDATA%\CB POS` හි සුරක්ෂිතව පවතින අතර, ඉදිරි නව අනුවාද ස්ථාපනය කිරීමේදී පැරණි දත්ත ස්වයංක්‍රීයව ආරක්ෂා වේ.
:::
', 'published', '0', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-install-ta', 'doc-install', 'ta', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'install', 'விண்டோஸில் CB POS ஐ நிறுவுதல்', 'விண்டோஸ் 10 அல்லது 11 இல் CB POS ஐப் பதிவிறக்கி நிறுவுவதற்கான முழுமையான வழிகாட்டி.', '# விண்டோஸில் CB POS ஐ நிறுவுதல்

CB POS என்பது இலங்கையின் சில்லறை வணிகங்களுக்காக வடிவமைக்கப்பட்ட ஒரு இலவச கணினி மென்பொருளாகும். இது உங்கள் கணினியில் முழுமையாக ஆஃப்லைனில் இயங்குகிறது, பில்களை வழங்க இணைய இணைப்பு தேவையில்லை.

## கணினி தேவைகள்

நிறுவுவதற்கு முன் உங்கள் கணினி பின்வரும் தேவைகளைப் பூர்த்தி செய்கிறதா என்பதைச் சரிபார்க்கவும்:

- **இயங்குதளம்:** விண்டோஸ் 10 (64-bit, பதிப்பு 1809 அல்லது அதற்குப் பிறகு) அல்லது விண்டோஸ் 11. *(பழைய Windows 7 மற்றும் 8.1 ஆதரிக்கப்படவில்லை).*
- **நினைவகம் (RAM):** குறைந்தபட்சம் 4 GB (பெரிய சரக்கு பட்டியல்களுக்கு 8 GB பரிந்துரைக்கப்படுகிறது).
- **சேமிப்பகம்:** மென்பொருள் மற்றும் தரவுத்தளத்திற்கு 500 MB இலவச இடம்.
- **திரை தெளிவுத்திறன்:** குறைந்தபட்சம் 1024 × 768 பிக்சல்கள்.

## நிறுவல் படிகள்

:::step{title="நிறுவல் கோப்பைப் பதிவிறக்கவும்"}
அதிகாரப்பூர்வ சிலோன் பைட் இணையதளத்தில் இருந்து (`https://ceybyte.com`) `{{installer}}` ஐப் பதிவிறக்கவும்.
:::

:::step{title="நிறுவல் கோப்பை இயக்கவும்"}
பதிவிறக்கிய கோப்பை இருமுறை கிளிக் செய்யவும். நிர்வாகி (Administrator) அனுமதி கேட்கும்போது **Yes** என்பதைக் கிளிக் செய்யவும்.
:::

:::step{title="விருப்பங்களை அமைக்கவும்"}
டெஸ்க்டாப் குறுக்குவழி மற்றும் கணினி தொடங்கும் போது தொடங்குவதற்கான விருப்பங்களைத் தேர்ந்தெடுத்து **Next** என்பதைக் கிளிக் செய்யவும்.
:::

:::step{title="நிறுவலை முடிக்கவும்"}
நிறுவல் இரண்டு நிமிடங்களுக்குள் முடிவடையும். பின்னர் **Finish** என்பதைக் கிளிக் செய்து பயன்பாட்டைத் தொடங்கவும்.
:::

:::tip
உங்கள் வணிகத் தரவு அனைத்தும் `%LOCALAPPDATA%\CB POS` இல் பாதுகாப்பாக சேமிக்கப்படும், மேலும் எதிர்கால புதுப்பிப்புகள் உங்கள் தரவை தானாகவே தக்க வைத்துக் கொள்ளும்.
:::
', 'published', '0', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-smartscreen-en', 'doc-smartscreen', 'en', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'smartscreen', 'Get past Windows SmartScreen', 'Why Windows displays ''Windows protected your PC'' for new software and how to safely proceed.', '# Bypass Windows SmartScreen

When launching the CB POS setup executable (`{{installer}}`) on Windows 10 or Windows 11, Microsoft Defender SmartScreen may display a blue dialog stating:

> **"Windows protected your PC"**
> *Microsoft Defender SmartScreen prevented an unrecognized app from starting. Running this app might put your PC at risk.*

## Why Does This Alert Appear?

This prompt is completely normal and expected for new freeware releases. Here is why it occurs:

1. **Unsigned Executable:** CB POS is an independent, 100% free community project created for Sri Lankan small businesses. We do not currently purchase commercial Extended Validation (EV) code-signing certificates, which cost over $400 USD annually.
2. **Cryptographic Reputation:** Microsoft Defender flags any newly compiled `.exe` file that has not yet accumulated thousands of telemetry download reports across Microsoft servers.

Rest assured, the official CB POS installer contains no adware, no telemetry trackers, and no malicious code.

## How to Proceed Safely

You can proceed past the prompt in two simple clicks:

:::step{title="Click ''More info''"}
In the blue SmartScreen window, locate the underlined text link labelled **More info** (situated under the main warning text) and click it.
:::

:::step{title="Click ''Run anyway''"}
A new button labelled **Run anyway** will appear in the bottom-right corner of the dialog next to ''Don''t run''. Click **Run anyway** to launch the setup wizard immediately.
:::

## Independent Checksum Verification (Optional)

If you manage IT for a pharmacy or supermarket chain and want mathematical proof that your installer has not been tampered with or modified during transit, verify its SHA-256 cryptographic hash using Windows PowerShell:

```powershell
# In PowerShell, navigate to your Downloads folder and run:
Get-FileHash .\{{installer}} -Algorithm SHA256
```

Compare the resulting 64-character hexadecimal string against the official SHA-256 checksum published on our Releases page (`ceybyte.com/releases`). If the hashes match, your file is authentic, clean, and bit-for-bit identical to our build pipeline output.
', 'published', '1', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-first-login-en', 'doc-first-login', 'en', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'first-login', 'First Login and Changing Default Admin PIN', 'Default administrator credentials (admin / 1234), initial database setup, and securing your POS before billing.', '# First Login and Changing Default Admin PIN

When you open CB POS for the first time after installation, the application initializes your local SQLite database and presents the employee authentication screen.

## Default Administrator Account

Every fresh installation of CB POS is configured with a default administrator account:

- **Username:** `admin`
- **Default PIN:** `1234`
- **Role:** Administrator (full administrative control, configuration, and tax settings)

:::warning
**Mandatory Security Action:**
On a fresh installation, the system configuration check generates `settings.json` before checking for the initial setup wizard, leaving the default admin PIN active as `1234`. You **must** change this PIN to a confidential numeric passcode before opening your store or granting cashiers access to the terminal.
:::

## How to Change Your Admin PIN

Follow these steps immediately after logging in:

:::step{title="Log in with default PIN"}
Enter PIN `1234` on the numeric keypad and click **Login** (or press Enter).
:::

:::step{title="Navigate to Settings"}
Click the Hamburger menu button (**☰**) located in the top-left corner of the sales billing screen. In the sidebar toolbar at the bottom, click the **Settings** gear icon.
:::

:::step{title="Open Users & Security"}
From the Settings sidebar, select **Users & Security**. Select the `admin` profile from the employee list and click **Change PIN**.
:::

:::step{title="Enter and save your confidential PIN"}
Enter your new numeric PIN (minimum 4 digits; 4 to 6 digits recommended). Confirm the new PIN and click **Save**. Test your new PIN by logging out and back in.
:::

## Employee Roles and Shift Accountability

CB POS includes three distinct user roles designed for Sri Lankan retail management:

| Role | Permissions & Responsibilities | Common Assignment |
|---|---|---|
| **Admin** | Full access to tax settings, database backups, user accounts, cost prices, and financial audit logs. | Store owner or head accountant. |
| **Manager** | Can perform price overrides, approve bill voids, issue refunds, adjust stock quantities, and view shift totals. | Shift supervisor or shop manager. |
| **Cashier** | Restricted to scanning items, holding/recalling bills, and tendering payments. Blocked from deleting completed sales or modifying cost prices. | Till operators and billing staff. |

:::tip
Assign a unique PIN to every cashier. When cashiers open and close their shifts with their personal PIN, CB POS generates accurate individual cash drawer count sheets and Z-Reports, preventing cash discrepancies at the end of the trading day.
:::

## Database Initialization: Start Fresh vs Demo Data

When opening CB POS on a clean system, you will be prompted with the Database Setup dialog:

- **Start Fresh:** Creates an empty database containing standard Sri Lankan measurement units (kg, g, l, ml, pcs, pkt, btl, box), payment methods, and standard void reasons. Choose this when setting up a live shop.
- **Load Demo Data:** Populates your database with 80 realistic Sri Lankan retail goods (rice varieties, spices, biscuits, dairy, personal care, and weighed commodities with English, Sinhala, and Tamil names), sample suppliers, and test customers. Choose this if you are evaluating CB POS on a test computer before entering real stock.
', 'published', '2', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-first-sale-en', 'doc-first-sale', 'en', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'first-sale', 'Making Your First Sale', 'Step-by-step cashiering workflow: barcode scanning, item search, quantity adjustments, bill parking, and tendering payment.', '# Making Your First Sale

CB POS is engineered for high-speed counter billing. Whether you operate a grocery store, pharmacy, or hardware shop, cashiers can complete transactions entirely through the keyboard without touching the mouse.

## Standard Cashiering Workflow

Follow these steps to process a customer transaction from start to finish:

:::step{title="Scan barcode or search product"}
- **Barcode Scanning:** Scan the item''s barcode using any standard USB handheld or omnidirectional laser scanner. The item is instantly added to the cart.
- **Keyboard Search:** If an item lacks a barcode (such as bakery items, local produce, or hardware parts), press **`F3`** to open the Product Search popup. Type part of the item name in English, Sinhala, or Tamil, or type the SKU, and press Enter to select.
:::

:::step{title="Adjust quantities and line items"}
- **Multiplier Entry:** To quickly bill multiple units of an item, type the number on the number pad, press **`*`**, and then scan the barcode (e.g. typing `6 *` and scanning a tin of milk adds 6 units).
- **Incremental Adjustment:** With an item selected in the cart, press **`+`** to increase quantity or **`-`** to decrease quantity.
- **Remove Line:** If a customer changes their mind before paying, select the row and press **`Delete`** to remove it from the cart.
:::

:::step{title="Hold and recall bills (Bill Parking)"}
If a customer at the front of the queue realizes they forgot an item and runs back to the shelf:
1. Press **`F6`** (Hold Bill). The current cart is saved in memory and the counter screen is cleared immediately for the next customer.
2. Bill the next customer as usual.
3. When the original customer returns, press **`F7`** (Recall Bill) to restore their parked cart with all previously scanned items intact.
:::

:::step{title="Tender payment and give change"}
CB POS offers multiple settlement workflows depending on the payment tender:

- **Exact Cash (`F12`):** If the customer gives exact money (e.g. total is Rs. 450.00 and they hand you Rs. 450.00), press `F12` for **Quick Cash**. The sale finalizes instantly without opening payment dialogs.
- **Standard Cash Payment (`F5`):** Press `F5` to open the Cash Payment modal. Type the cash amount received from the customer (e.g. typing `2000` on a Rs. 1,320 bill) and press Enter. The screen displays the exact change owed (**Rs. 680.00**) in bold green figures.
- **Split & Card Payments (`F10`):** Press `F10` if the customer pays across multiple tenders (e.g., Rs. 1,000 in Cash and remainder on Visa/Mastercard card, LankaQR mobile payment, or Customer Credit book).
:::

:::step{title="Receipt printing and cash drawer kick"}
Upon finalizing payment, CB POS sends ESC/POS print commands to your thermal receipt printer and automatically sends a 24V pulse to trigger open your cash drawer. The register returns focus to the barcode field, ready for the next customer.
:::

:::tip
To reprint the last transaction receipt if the customer asks for a copy, press **`Ctrl + P`**.
:::
', 'published', '3', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-keyboard-shortcuts-en', 'doc-keyboard-shortcuts', 'en', (SELECT id FROM docs_categories WHERE slug='cashiering'), 'keyboard-shortcuts', 'Cashier Keyboard Shortcuts', 'Complete keyboard keymap reference for mouse-free, high-speed retail billing in CB POS.', '# Cashier Keyboard Shortcuts

CB POS is keyboard-first by design. During busy peak hours in supermarkets, grocery stores, and pharmacies, cashiers who use keyboard shortcuts process customer queues up to three times faster than those relying on a mouse.

## Complete Cashiering Keymap

| Shortcut | Primary Function | Operational Details |
|---|---|---|
| **`F1`** | Help & Shortcuts | Displays the on-screen quick reference cheat sheet. |
| **`F2`** | Barcode Focus | Jumps cursor focus directly to the barcode scanning field from any screen area. |
| **`F3`** | Product Search | Opens the fast item lookup dialog by name, SKU, or Sinhala/Tamil title. |
| **`F4`** | Customer Lookup | Finds registered customers by mobile number for loyalty points and credit books. |
| **`F5`** | Cash Payment | Opens the cash tender modal with change calculation. |
| **`F6`** | Hold Bill | Parks the active cart in memory to attend to the next customer. |
| **`F7`** | Recall Bill | Restores previously parked carts for completion. |
| **`F8`** | Apply Discount | Applies an item-level or bill-level discount (% or fixed Rs.). |
| **`F9`** | Price Override | Modifies unit price for damaged items (requires Manager PIN). |
| **`F10`** | Split Payment | Opens multi-tender payment dialog (Cash + Card + Credit). |
| **`F11`** | Open Cash Drawer | Kicks the electronic cash drawer open for "No Sale" change operations. |
| **`F12`** | Quick Cash | Completes the transaction immediately assuming exact cash payment. |
| **`+`** / **`-`** | Modify Quantity | Increases or decreases quantity of the selected line item in the cart. |
| **`*`** | Quantity Multiplier | Pre-multiplies quantity before scanning (e.g. `5 * [Barcode]`). |
| **`Delete`** | Void Line Item | Removes the highlighted product from the active bill. |
| **`Esc`** | Cancel / Exit | Dismisses active dialog, closes search popup, or clears search text. |
| **`Ctrl + P`** | Reprint Receipt | Reprints the customer receipt for the last finalized sale. |
| **`Ctrl + N`** | New / Clear Bill | Clears current unsaved bill to start a fresh transaction. |

## Recommended Cashier Training Tips

1. **Position the Number Pad:** Ensure your cashiers have a standard full-size keyboard with a dedicated 10-key numeric pad. Cashiers can enter multipliers (`5 *`), quantity adjustments, and cash amounts without looking down.
2. **Counter Printout:** Print this shortcut table and laminate a physical copy directly next to your checkout monitor.
3. **Quick Cash Usage:** Train cashiers to use `F12` whenever a customer pays exact currency coins or notes to shave 4 to 6 seconds off every transaction.
', 'published', '4', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-vat-registration-en', 'doc-vat-registration', 'en', (SELECT id FROM docs_categories WHERE slug='tax'), 'vat-registration', 'VAT Registration and Tax Settings', 'How to turn on VAT calculations, enter your IRD TIN number, and configure tax-exempt categories in CB POS.', '# VAT Registration and Tax Settings

By default, CB POS bills products at their shelf retail price without separating tax line items. If your business is registered for Value Added Tax (VAT) with the Inland Revenue Department (IRD) under Sri Lankan tax law, you can enable automatic VAT and SSCL calculations in settings.

## Default Behavior: Non-VAT Small Business Mode

For micro-retailers, village grocery stores, and retail shops operating under the statutory turnover threshold for mandatory VAT registration, tax calculation is **turned off by default**. In this mode:

- Shelf MRP is treated as the final sale price.
- Receipts do not display confusing tax breakdown lines.
- Accounting reports reflect gross retail revenue directly.

## How to Enable VAT Registration

If your business is VAT-registered, configure your profile as follows:

:::step{title="Open Settings"}
Click the Hamburger menu (**☰**) in the top left, then click the **Settings** gear icon in the bottom toolbar.
:::

:::step{title="Access Business & Tax Profile"}
Navigate to **Settings** › **Business Profile / Tax Settings**.
:::

:::step{title="Enable VAT checkbox"}
Check the box labelled **"Business is VAT Registered"**.
:::

:::step{title="Enter Tax Identification Numbers"}
Enter your official shop tax credentials issued by the Inland Revenue Department:
- **TIN:** 9-digit Taxpayer Identification Number
- **VAT Registration Number:** Your official VAT registration certificate number
:::

:::step{title="Verify tax rates and save"}
Confirm the standard VAT rate (defaults to the statutory **18%**). Click **Save Settings** to apply changes store-wide.
:::

## What Changes After Enabling VAT?

Once VAT registration is turned on:

1. **Thermal Receipts:** The bottom of every 58mm or 80mm customer receipt automatically prints your business TIN, VAT number, tax-exclusive base total, and the exact VAT amount derived backward from sales.
2. **A4 PDF Tax Invoices:** You can generate formal A4 Tax Invoices for corporate and B2B customers, showing customer TIN, invoice serial numbers, and statutory itemized tax breakdowns.
3. **Tax Summary Reports:** The Admin Reports module enables one-click export of monthly and quarterly VAT summary spreadsheets for submission to your tax consultant.

## Managing Tax-Exempt Goods

Under Sri Lankan tax gazettes, specific categories such as unprocessed agricultural produce, fresh vegetables, rice, wheat flour, and essential pharmaceuticals are exempt from VAT. In CB POS, you can open **Inventory** › **Categories** or **Products** and mark these items as **Tax Exempt**. When a cashier rings up a mix of taxable and exempt items on the same bill, CB POS isolates the taxable items and calculates tax strictly on the eligible turnover.

:::disclaimer{title="Tax Advisory Notice"}
CB POS generates sales summaries and invoice outputs to assist your record keeping. Ceylon Byte is not a registered tax agent and CB POS is not certified by the Inland Revenue Department (IRD). Always review tax returns with a licensed chartered accountant.
:::
', 'published', '5', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-vat-and-sscl-en', 'doc-vat-and-sscl', 'en', (SELECT id FROM docs_categories WHERE slug='tax'), 'vat-and-sscl', 'How VAT and SSCL Are Calculated', 'In-depth explanation of backward VAT derivation from shelf MRP, Social Security Contribution Levy (SSCL) statutory formulas, and Banker''s Rounding.', '# How VAT and SSCL Are Calculated

In Sri Lankan retail, prices displayed on shelves and product packaging are Maximum Retail Prices (MRP) inclusive of all taxes. Cashiers do not add taxes on top of shelf prices at checkout. Instead, CB POS calculates base prices, VAT, and Social Security Contribution Levy (SSCL) **backward** from the customer''s total payment.

## Statutory Mathematical Formulas

When **Business is VAT Registered** is enabled, CB POS applies the following mathematical formulas:

### 1. Base Price (VAT-Exclusive)
To determine the pre-tax base price of an item from its shelf MRP at an 18% VAT rate:

$$\text{Base Price} = \frac{\text{MRP}}{1 + \text{VAT Rate}} = \frac{\text{MRP}}{1.18}$$

### 2. Value Added Tax (VAT)
VAT is the difference between the customer price and the pre-tax base price:

$$\text{VAT} = \text{MRP} - \text{Base Price}$$

This exact subtraction ensures that `Base Price + VAT` always sums precisely to the shelf MRP, eliminating rounding leakage.

### 3. Social Security Contribution Levy (SSCL)
Under Sri Lanka Social Security Contribution Levy Act No. 25 of 2022 (Section 3(3)(b)), the taxable turnover for retail businesses excludes VAT. Furthermore, retailers are entitled to pay SSCL on 50% of their taxable turnover at the statutory rate of 2.5%:

$$\text{SSCL} = \text{Base Price} \times 50\% \times 2.5\% = \text{Base Price} \times 0.0125$$

:::note
*Correction of common misconception:* Some external documentation mistakenly calculated SSCL on gross retail MRP. CB POS strictly implements the legal statutory calculation on the **VAT-exclusive base turnover** in full accordance with Act No. 25 of 2022.
:::

### 4. Banker''s Rounding (`ROUND_HALF_EVEN`)
All monetary conversions in CB POS utilize Banker''s Rounding (round half to even) rather than naive arithmetic rounding. Under Banker''s Rounding, values ending in exactly `.005` are rounded to the nearest even cent (e.g. 1.125 becomes 1.12, while 1.135 becomes 1.14). This prevents positive mathematical drift across hundreds of line items on busy supermarket receipts.

## Step-by-Step Worked Example

Consider an item on your shelf with a retail price of **Rs. 1,180.00**:

| Component | Mathematical Step | Calculated Amount |
|---|---|---|
| **Shelf MRP** | Final price paid by customer | **Rs. 1,180.00** |
| **Base Price** | `Rs. 1,180.00 / 1.18` | **Rs. 1,000.00** |
| **VAT (18%)** | `Rs. 1,180.00 - Rs. 1,000.00` | **Rs. 180.00** |
| **Taxable SSCL Base** | `Rs. 1,000.00 × 50%` | **Rs. 500.00** |
| **SSCL (2.5%)** | `Rs. 500.00 × 2.5%` | **Rs. 12.50** |
| **Customer Pays at Till** | Exact sticker price | **Rs. 1,180.00** |

:::disclaimer{title="Tax Advisory Notice"}
CB POS provides tax calculations to assist internal book-keeping. Neither Ceylon Byte nor CB POS is endorsed or certified by the Inland Revenue Department (IRD). Consult your accountant to verify quarterly tax filings.
:::
', 'published', '6', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-receipt-printer-en', 'doc-receipt-printer', 'en', (SELECT id FROM docs_categories WHERE slug='hardware'), 'receipt-printer', 'Connect a Receipt Printer', 'Connecting 58mm and 80mm ESC/POS thermal printers via USB, LAN, or COM ports, and how Sinhala and Tamil printing works.', '# Connect a Receipt Printer

CB POS supports standard commercial ESC/POS thermal receipt printers. You can use virtually any brand sold in Sri Lanka, including Xprinter, Rongta, Epson, POS-58, POS-80, Bixolon, Gprinter, and Everycom.

## Supported Hardware Specifications

- **Paper Formats:** 58mm (2-inch / 32 columns) and 80mm (3-inch / 48 columns) thermal rolls.
- **Interface Types:** USB (via standard Windows printer spooler or direct USB), Network LAN (Ethernet TCP/IP on port 9100), and Virtual Serial COM ports.
- **Cash Drawer Kick:** Standard RJ12 drawer port (24V solenoid pulse).

## Step-by-Step Printer Configuration

:::step{title="Install Windows printer drivers"}
Connect your thermal printer to your Windows PC with a USB cable, power it on, and install the manufacturer''s Windows driver from the included CD or vendor website. In Windows Settings › **Printers & Scanners**, print a Windows test page to confirm connectivity.
:::

:::step{title="Configure CB POS printer settings"}
Open CB POS, click the Hamburger menu (**☰**) › **Settings** (gear icon) › **Printers & Hardware**.
:::

:::step{title="Select printer and paper width"}
1. **Receipt Printer:** Select your installed thermal printer from the Windows printer dropdown list.
2. **Paper Width:** Choose **80mm** (standard supermarket format) or **58mm** (compact receipt format).
3. **Cash Drawer:** Check **Open Cash Drawer on Print** if your cash drawer is plugged into the printer''s RJ12 port.
:::

:::step{title="Test receipt printing"}
Click the **Test Print** button. The printer will feed paper, print a alignment test receipt, and trigger the cash drawer to pop open. Click **Save Settings**.
:::

## Sinhala and Tamil Printing: How It Works

Standard thermal receipt printers manufactured in China or Japan do not include Sinhala or Tamil Unicode fonts in their hardware ROM chips. Normally, printing non-Latin characters on these devices produces garbled question marks or blank spaces.

**The CB POS Raster Solution:**
CB POS solves this without requiring expensive custom printer ROMs:
- Whenever an item has a Sinhala (සිංහල) or Tamil (தமிழ்) description, CB POS renders the receipt lines as crisp, high-resolution monochrome bitmap images in memory.
- It transmits these bitmaps to the printer using standard ESC/POS raster graphics commands (`GS v 0`).
- As a result, you can print native Sinhala and Tamil receipts on any affordable standard thermal printer!

## Customizing Receipt Header and Footer

In **Settings** › **Receipts**, you can customize your store presentation:
- **Header Lines:** Store Name, branch address, contact telephone numbers, and email.
- **Tax Numbers:** Taxpayer Identification Number (TIN) and VAT registration number.
- **Footer Note:** Custom greeting (e.g. *"Thank you, come again! / ස්තූතියි, නැවත එන්න!"*).
- **Store Logo:** Upload a high-contrast black-and-white 1-bit BMP or PNG image to print at the top of your receipts.
', 'published', '7', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-scale-labels-en', 'doc-scale-labels', 'en', (SELECT id FROM docs_categories WHERE slug='hardware'), 'scale-labels', 'Scale-Label Barcodes and Weighed Goods', 'Setting up 3-decimal weighing scale barcodes (EAN-13 prefix 20/21) for loose vegetables, grains, and meat.', '# Scale-Label Barcodes and Weighed Goods

For grocery stores, vegetable stalls, supermarkets, and meat counters selling loose commodities (such as samba rice, red dhal, potatoes, sugar, and chicken), CB POS features built-in support for 3-decimal precision weighing and barcode-printing scales.

## How It Works: No Cables Required

CB POS does **not** require an expensive RS-232 serial cable tethering your weighing scale to the cashier computer. Instead, you place an electronic barcode-printing scale (such as CAS CL5200, Rongta RLS1000, Toledo, Digi, or Aclas) at your vegetable or fresh produce counter.

When a customer selects vegetables or grains, your counter clerk weighs the bag and prints a barcode sticker. When the customer brings the bagged goods to the checkout till, the cashier simply scans the sticker.

## The EAN-13 Scale Barcode Format

CB POS decodes standard retail weight-embedded EAN-13 barcodes structured as follows:

```
 2 1  I I I I  W W W W W  C
└──┬┘ └───┬───┘ └───┬───┘ └┬┘
Prefix   Item     Weight   Checksum
(20/21)  Code    in Grams   (1 digit)
```

- **Prefix (`20` or `21`):** The international retail prefix designating an in-store variable-weight barcode.
- **Item Code (`IIII`):** A 4-digit internal Product Code (PLU) matching the item in CB POS (e.g. `1042` for Red Onions).
- **Weight in Grams (`WWWWW`):** A 5-digit number representing weight in grams (e.g. `01250` = 1.250 kg; `00450` = 0.450 kg).
- **Checksum (`C`):** Standard EAN-13 modulo-10 check digit.

## Setting Up a Weighed Item in CB POS

:::step{title="Create the weighed product"}
Go to **Inventory** › **Products** › **Add Product**. Enter the item name (e.g. *Keeri Samba Loose*).
:::

:::step{title="Set Unit and Item Code"}
1. Set Unit of Measure to **kg**.
2. In the Barcode / SKU field, enter the 4-digit PLU code assigned to your scale (e.g. `1024`).
3. Enter the retail selling price **per kilogram** (e.g. Rs. 260.00 per kg).
:::

:::step{title="Program your scale"}
In your barcode scale''s management software, configure the scale to output standard **EAN-13 Weight** format with prefix **21** and PLU **1024**.
:::

## Cashier Workflow at Checkout

When the customer places a bag of Keeri Samba weighing 2.350 kg on the counter with a scale label `211024023506`:
1. The cashier scans the label with the barcode scanner.
2. CB POS recognizes the `21` prefix, looks up product `1024`, and extracts `02350` grams.
3. The cart automatically populates with:
   - **Item:** Keeri Samba Loose
   - **Quantity:** `2.350 kg` (accurate to 3 decimal places)
   - **Unit Price:** Rs. 260.00 / kg
   - **Line Total:** Rs. 611.00

The transaction is logged with zero manual typing, eliminating cashier input errors during busy store rushes.
', 'published', '8', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-backup-and-restore-en', 'doc-backup-and-restore', 'en', (SELECT id FROM docs_categories WHERE slug='backup-restore'), 'backup-and-restore', 'Back Up and Restore Your Data', 'Protecting your local SQLite business database with AES-256 encrypted backups, automated shift-close backups, and PC migration.', '# Back Up and Restore Your Data

Because CB POS is an offline-first desktop application, your sales history, inventory levels, customer credit records, and tax figures reside strictly on your local PC in SQLite database format (`%LOCALAPPDATA%\CB POS\cbpos.db`). No copies of your business data are ever uploaded to cloud servers.

To safeguard your store against computer hardware breakdowns, power surges, or accidental Windows corruption, establishing regular backups is essential.

## Automated Backup Features

CB POS includes automated safeguards to ensure you never lose a day''s trading records:

- **Shift-Close Prompt:** Whenever a cashier completes their day-end shift close (Z-Report), CB POS displays an automatic reminder to create an encrypted backup archive.
- **App-Exit Auto-Backup:** In **Settings** › **Backup & Security**, configure an auto-backup folder (such as an external USB flash drive `D:\StoreBackups` or secondary hard disk) and enter a master backup password. Whenever CB POS is closed, it automatically compresses and exports an encrypted backup archive without interrupting your staff.

## Military-Grade AES-256 Encryption

All CB POS backup archives are compressed into standard `.ZIP` format protected with **AES-256 encryption** (via `pyzipper WZ_AES`):

- If an unauthorized person or competitor steals a backup USB drive, they cannot view customer lists, sales revenue, or profit margins without your master password.
- The backup archive includes your full SQLite database file, user roles, product catalog, and application settings.

:::warning
**Store your backup password safely:**
Because AES-256 encryption is cryptographically unbreakable without the key, Ceylon Byte support cannot recover or open an encrypted backup if you forget your master password. Write your password down in a secure physical location.
:::

## Restoring Your Data on a Replacement Computer

If you replace your counter PC or upgrade your hardware, transferring your store history takes under three minutes:

:::step{title="Install CB POS on the new computer"}
Download and run `{{installer}}` on your new Windows 10 or 11 PC.
:::

:::step{title="Select ''Restore from Backup''"}
Launch CB POS. On the initial startup screen, instead of starting fresh, click **Restore from Backup**.
:::

:::step{title="Select archive and enter password"}
Browse to your backup `.ZIP` file (located on your USB drive or external storage), type your master backup password, and click **Restore**.
:::

:::step{title="Verification and restart"}
CB POS verifies archive integrity, decrypts and unpacks your `cbpos.db` database and configuration files, and restarts the application. All your products, stock counts, customer credit debts, and past receipts will be restored completely.
:::
', 'published', '9', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-lan-sync-or-network-mode-en', 'doc-lan-sync-or-network-mode', 'en', (SELECT id FROM docs_categories WHERE slug='multiple-tills'), 'lan-sync-or-network-mode', 'Multiple Tills: LAN Sync vs Network Mode', 'Operating multiple checkout counters over a local area network without internet, comparing peer-to-peer LAN Sync with shared PostgreSQL mode.', '# Multiple Tills: LAN Sync vs Network Mode

For busy supermarkets, grocery chains, and retail stores operating two or more checkout counters, CB POS offers two multi-terminal architectures[H]. Both architectures operate entirely over your shop''s internal Local Area Network (LAN); neither requires internet access, and neither sends financial records to cloud servers.

## Architecture Overview

| Feature | Option 1: LAN Sync (Peer-to-Peer) | Option 2: PostgreSQL Network Mode |
|---|---|---|
| **Ideal Store Size** | 2 to 5 tills. | 3 to 10+ tills with dedicated in-store server. |
| **Network Dependency** | Offline-tolerant; tills can bill even if LAN cable is unplugged. | Requires continuous LAN connection to PostgreSQL server. |
| **Database Engine** | Local SQLite on every PC (`cbpos.db`). | Centralized PostgreSQL server on LAN. |
| **Catalog Updates** | Main PC pushes catalog changes to tills. | Immediate live updates across all tills. |
| **Setup Difficulty** | Very simple (configure IP address and token in app). | Intermediate (requires installing PostgreSQL on server). |
| **Backup Scope** | CB POS in-app backups protect each local PC. | **In-app backup does NOT back up PostgreSQL**. |

## Option 1: LAN Sync (Peer-to-Peer)

In LAN Sync mode, one counter computer is designated as the **Main PC**, while secondary counters are configured as **Terminals**:

- **Service Port:** The Main PC runs a background HTTPS sync server on port `5555`.
- **Shared Secret:** Terminals connect by specifying the Main PC''s local IP address (e.g. `https://192.168.1.100:5555`) and typing a confidential shared authentication secret.
- **Data Ownership:** The Main PC owns product catalog data and pricing, while each checkout till owns its individual sales receipts. Sales receipts are prefixed with terminal IDs (e.g. `T1-INV-1001`, `T2-INV-2001`) to prevent collision.

:::warning
**Critical LAN Security Requirement:**
LAN Sync utilizes internal self-signed TLS certificates without certificate authority validation (`CERT_NONE`). For this reason, LAN Sync **must be operated strictly on a secure, private, password-protected shop LAN**. Never connect cashier registers to an open public Wi-Fi network accessible to customers.
:::

## Option 2: Shared PostgreSQL Network Mode

For large supermarkets requiring instant real-time inventory locking across numerous checkouts, CB POS can connect directly to a dedicated local PostgreSQL database server:

- **Concurrency & Locking:** CB POS employs optimistic locking on product inventory rows (`Product.version_id`) and serializable transactions for credit ledgers. If two cashiers bill the final unit of an item simultaneously, the database manages the lock safely.
- **Dedicated Server:** Install PostgreSQL on a reliable back-office PC or dedicated local server machine on your premises.

:::important
**PostgreSQL Backup Notice:**
Built-in CB POS encrypted `.ZIP` backups only protect local SQLite files; they **do not** back up data stored on an external PostgreSQL server. Store owners using PostgreSQL network mode must configure daily automated database dumps (`pg_dump`) on the server machine to prevent data loss.
:::
', 'published', '10', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-setup-wizard-en', 'manual-setup-wizard', 'en', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'setup-wizard', 'First Launch, Setup Wizard & Signing In', 'Setting up CB POS does not require an internet connection, a cloud subscription, or a technical visit. On your very first launch, a short four-step Setup Wizard configures your sho', 'Setting up CB POS does not require an internet connection, a cloud subscription, or a technical visit. On your very first launch, a short four-step Setup Wizard configures your shop identity, picks smart defaults for your trade, connects your printer, and protects your Admin account with a private PIN.

Windows SmartScreen message on first install: Because CB POS is a free community release distributed directly by Ceylon Byte, Windows Defender SmartScreen may show “Windows protected your PC” the first time you run the installer. Check that you downloaded the installer from the official CeyByte page, then click More info followed by Run anyway .

## The 4-Step Setup Wizard

## Step-by-step walkthrough

- Step 1 of 4 — Shop Information: Enter your Shop Name * (required), Address , Phone , and optional VAT Number . These lines print at the top of every receipt and invoice. Click Next .

- Step 2 of 4 — Shop Type: Pick the closest match for your store: Grocery, Pharmacy, Hardware, Clothing, Phone/Electronics, Bookshop, Bakery, or Other. CB POS turns on helpful features automatically, such as batch expiry for pharmacies or warranty tracking for electronics. You can change this anytime in Settings.

- Step 3 of 4 — Hardware Setup: Select a Receipt Printer (Windows printer, Network printer by IP, or USB direct using VID:PID), an optional A4 Printer for invoices, and your Paper Width ( 80mm or 58mm ). If your printer is still in the box, leave it as (None) and finish setup now.

- Step 4 of 4 — Security: Create your Admin PIN * (digits only, 4 to 6 digits) and type it again in Confirm PIN * . Click Finish .

## Quick day-one checklist

- Exact shop name verified as it appears on your bill book or registration.

- Phone number entered with area code so customers can reach you from the receipt.

- VAT number added only if your shop is VAT-registered.

- Receipt roll width confirmed: 80mm (standard wide) or 58mm (compact).

- Admin PIN memorised and written down somewhere safe — never taped to the monitor.

Default credentials safety check: If a fresh database is ever initialized outside the wizard, CB POS creates a fallback Admin account (username admin , PIN 1234 ). Never run a live shop with 1234 . Change the Admin PIN right away, and give every cashier their own personal PIN in Chapter 13.

## Signing In Every Morning

- Trilingual greeting: Displays Welcome / ආයුබෝවන් / வணக்கம் so every staff member feels at home from the first second.

- PIN input field: Type your 4–6 digit PIN on a physical keyboard and press Enter . Each PIN belongs to exactly one person — you never have to pick a username from a list.

- On-screen numpad: Ideal for touchscreens. Tap digits 0–9 , clear with C , and submit with Enter .

- Lockout & held-bill safety: Repeated wrong PINs count down your remaining tries before briefly locking the till. If you sign out while items are still in the cart, CB POS parks them automatically and shows the exact Held Bill number to recall with F7 .

A typical Monday morning in Maharagama: You arrive at 7:45 AM, wake the PC, tap your 4-digit Admin PIN, and check yesterday''s closing numbers. At 8:00 AM your cashier signs in with their own PIN. When lunch relief takes over at 1:00 PM while a regular customer is still choosing groceries, locking out automatically saves that open cart as a Held Bill — nothing disappears.

Why separate PINs matter: Sharing one Admin PIN feels convenient during week one, until a cash drawer comes up short or a discount looks unusual. Individual PINs take two minutes to create in Chapter 13 and ensure every bill, void, and cash drop records the real person''s name.

Connects to: Shop details print on Receipts & VAT Invoices (Ch 11) · Printers serve POS Checkout (Ch 3) and Label Printing (Ch 5) · Individual PINs are managed in Users & Roles (Ch 13) .', 'published', '100', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-dashboard-en', 'manual-dashboard', 'en', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'dashboard', 'Finding Your Way Around & the Daily Dashboard', 'Every tool in CB POS sits inside one calm left sidebar — no hidden drop-down mazes, no crowded toolbars. Across the top stays a slim persistent bar with a live clock, a direct POS ', 'Every tool in CB POS sits inside one calm left sidebar — no hidden drop-down mazes, no crowded toolbars. Across the top stays a slim persistent bar with a live clock, a direct POS / Sales button, Help & About ( Shift+F1 ), and Logout . Your home screen, the Dashboard , turns completed receipts into clear sales patterns, tax figures, and early-warning cards automatically.

- Left navigation sidebar: Switches cleanly between your core areas — Dashboard, Inventory, Purchasing, Customers, Reports, Documents, Users, Price Lists, Promotions, Stock Control, and Warranty & Repairs. Click the collapse control whenever you want wider table space on a laptop screen.

- Top bar & quick help: Shows the live date and clock alongside the primary POS / Sales button to jump straight to the counter. Press Shift+F1 from any screen to open Help & About with your version number, licence details, and documentation links (plain F1 opens counter keyboard shortcuts inside POS).

- Monthly Sales chart: Use the left and right arrows beside the year heading to compare this year against last year. Beside the chart you will see Total Sales and your Top performing month .

- Periodic Reports date range: Pick any custom start and end date, then press Refresh to pull newly completed bills from other registers.

- KPI summary row & Hourly Sales: Displays Avg Order Value , Items Sold , Unique Customers , Transactions , Net Revenue , VAT Collected , and SSCL Liability . The Hourly Sales chart highlights your real rush windows.

- Top rankings & alert tiles: Lists Top Products , Top Selling Groups , and Top Customers for the selected period, paired with two quiet action tiles: Expiring Soon (click View Batches to jump straight to Chapter 6) and Warranty Claims ( Open Claims , Ready for Pickup , and At Supplier (> 14 days) ).

## A 60-second morning reading routine

- Glance at Expiring Soon and click View Batches if any medicines, snacks, or milk packets are approaching expiry.

- Check Warranty Claims so items marked Ready for Pickup or waiting with a supplier past 14 days get a quick phone call.

- Switch the Periodic Reports range to yesterday to confirm Transactions and Net Revenue match your closing Z-Report.

- Tap POS / Sales in the top bar to open the counter.

## Who sees which sidebar tabs?

Sidebar Area / Cashier / Owner / Manager

POS / Sales / Always visible / Always visible

Inventory & Stock / Hidden unless granted / Full access

Reports & Documents / Limited or hidden / Full access + margins

Users & Settings / Hidden / Admin (or Manager override)

Why the screen stays responsive: Dashboard totals load in the background without freezing the window. Even after years of receipts, you can switch views or open the POS counter immediately while charts finish refreshing.

Connects to: Live figures come from POS Checkout (Ch 3) , Batch Expiry (Ch 6) , and Warranty Claims (Ch 10) · Deeper printable summaries live in Reports Catalog (Ch 12) .', 'published', '101', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-checkout-en', 'manual-checkout', 'en', (SELECT id FROM docs_categories WHERE slug='cashiering'), 'checkout', 'Counter Mastery — Point of Sale Checkout', 'The Point of Sale screen is built for steady keyboard and barcode speed — you can ring up an entire basket without touching the mouse. It handles weighted goods, batch expiry choic', 'The Point of Sale screen is built for steady keyboard and barcode speed — you can ring up an entire basket without touching the mouse. It handles weighted goods, batch expiry choices, serial numbers, split payments, loyalty redemptions, and official VAT Tax Invoices while silently backing up your open cart in case of a sudden power cut.

- Unified search & scan bar: Works with any USB barcode scanner or keyboard. Switch search modes between All , Barcode , Code , or Name . Press F3 anytime to open Advanced Search.

- Live cart & line controls: Move through rows with arrow keys (or PgUp / PgDn ). Shows quantity, unit price, applied discounts, line tax, and running total. Right-click any line for quick actions.

- Customer & loyalty panel: Starts as Walk-in Customer . Click + Select (or press F2 ) to attach a regular shopper, apply their wholesale Price List automatically, view their loyalty points, or enable a Credit sale.

- Orders & Transaction panel: One-click access to Customer , Search , Qty , Hold ( F6 ), Recall ( F7 ), Drawer ( F8 ), Void , Refund , and Pay ( F5 / F10 ).

## Ringing up a sale from scan to receipt

- Scan or search: Scan an item or type a few letters of its name, then press Enter . For loose or weighted items (like red dhal, sugar, or vegetables), type the exact weight when prompted.

- Handle special item prompts: Batch-tracked stock (such as pharmacy items) asks you to pick the exact batch showing expiry and MRP. Serialized goods ask for the IMEI or serial number. Age-restricted items ask for a quick confirmation.

- Adjust lines swiftly: Use F4 to change quantity, Ctrl+L for a line discount, Ctrl+B for a bill discount, Ctrl+P for a price override (automatically blocked on fixed MRP items), Ctrl+N to add a note, Ctrl+Backspace to remove a line, or Ctrl+Z to undo an accidental removal.

- Collect payment: Press F5 or F10 to open the Payment dialog — or press F12 for quick cash close when enabled in Settings.

## Essential counter shortcuts ( F1 shows all)

Key / Action

F1 / Open counter Keyboard Shortcuts overlay

F2 / Select or change customer

F3 / Advanced product search

F4 / Change selected line quantity

F5 / F10 / Open Payment dialog

F6 / Hold (suspend) current bill

F7 / Recall a held bill

F8 / Open cash drawer

F9 / Warranty check lookup

F11 / Daily Price Board (if enabled)

F12 / Quick cash close (in Payment: Finish Sale)

Ctrl+Alt+C / Open built-in calculator

## Hold vs. Proforma vs. Credit Sale — Which One Should I Use?

Situation at the Counter / Use This / Stock Deducted? / Payment Taken? / Where to Find It Later

Customer stepped back to grab sugar while others wait / Hold Bill ( F6 ) / No — cart is only parked / No / Press Recall ( F7 ) right at the counter

School, office, or contractor asks for a written price quote / Proforma Invoice / No — quote only / No / Documents browser → convert straight to a sale (Ch 11)

Trusted regular takes goods today and pays at month-end / Credit Sale / Yes — sale is completed / Recorded on customer balance / Customers credit ledger & printable statement (Ch 8)

## Taking Split Payments, Loyalty & Tax Invoices

- Payment method & split tenders: Pick a method, enter the amount, and click ADD PAYMENT (↵) . For a Rs. 4,500 bill split between card and cash, add Rs. 2,000 Card first — CB POS immediately displays Remaining: Rs. 2,500.00 . Non-cash methods are safely capped so nobody can overcharge a card or credit account by mistake.

- Loyalty Redemption: When a customer is attached and Loyalty is enabled, click Redeem Points to subtract their reward value directly from the bill total.

- VAT Tax Invoice option: For VAT-registered business buyers, tick the option to issue an official VAT Tax Invoice and supply their name, address, and 9-digit TIN (explained fully in Chapter 11).

- Finish & print: Once Remaining reaches 0.00 , click FINISH SALE (F12) . Change due appears clearly, the receipt prints, and the cash drawer opens. A printer hiccup never loses your saved sale.

## Void vs. Refund — Fixing Mistakes Cleanly

Use Void only to cancel the current open cart before payment (or with manager approval on an eligible un-invoiced error, always recording a reason). Once a customer has paid and walked out with a receipt, use Refund so stock counts, cash totals, and tax records remain spotless. If an official VAT Tax Invoice was issued, CB POS blocks raw voiding to protect your statutory tax trail.

- Click Refund on the POS panel, enter the receipt number, and look up the original sale (or browse recent bills in Sales History below).

- Enter each returned quantity (or click Return all remaining ) and pick a clear reason: Damaged , Wrong item , Customer changed mind , Expired , or Other . Serialized items prompt you to tick the exact serial/IMEI coming back.

- Confirm how the money goes back — Cash, Credit Book, or Card/QR reversal. Authorized managers can override the refund tender with a logged reason.

- Complete the refund. Stock returns to inventory automatically and the original receipt status updates to Part refunded or Refunded .

Power-cut autosave in action: Suppose a storm blinks the lights in the middle of a 30-item grocery basket — even without a UPS on the till. CB POS silently saves your active cart in the background under Power-Cut Autosave . When the PC restarts and you sign back in, your basket is ready to restore without re-scanning every packet.

Fail-closed safety rule: If a rare error stops a sale from saving to the database, CB POS alerts you clearly that the sale was NOT saved and tells you not to hand over the goods. Press F6 to hold the cart safely or retry once resolved.

Connects to: Payments roll into Shifts (Ch 4) · Stock updates inside Inventory (Ch 5) · Credit sales post to Customers (Ch 8) · Tax Invoices store in Documents (Ch 11) .', 'published', '102', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-shifts-en', 'manual-shifts', 'en', (SELECT id FROM docs_categories WHERE slug='cashiering'), 'shifts', 'Shifts, Cash Drawer & End-of-Day Closing', 'Every morning starts with small change in the drawer, and most days include at least one quick cash payout to a bread van or milk supplier. CB POS tracks each cashier inside a dedi', 'Every morning starts with small change in the drawer, and most days include at least one quick cash payout to a bread van or milk supplier. CB POS tracks each cashier inside a dedicated Shift using a blind cash count at start and close, clear Cash In / Cash Out entries, mid-day X-Read checks, and an audited Z-Report at night.

## Starting a shift (opening float)

- Right after your first sign-in of the day, the Start Shift dialog opens automatically — it cannot be skipped so every sale belongs to a real cash float.

- Count the notes and coins waiting inside the drawer (using the denomination widget or total box) and confirm the opening amount.

- Click Start Shift to open the counter.

## X-Read vs. Z-Read at a glance

Slip / When to Print / Closes Shift?

X-Read / Mid-day check or lunch handover peek / No — selling continues normally

Z-Report / End of cashier shift or shop closing / Yes — locks totals & logs variance

## Managing Cash During the Day

- So far this shift: Live totals broken down by Cash, Card, Credit, QR/Mobile, Cheque, and Bank Transfer sales, plus transaction and void counts.

- Cash In: Record non-sale cash placed into the drawer — for example, Rs. 5,000 in Rs. 100 notes brought in for change.

- Cash Out: Record every petty payout the moment it happens — for example, Rs. 1,200 paid to the bakery van. Always add a short, clear reason.

- Print X-Read: Prints a calm mid-day summary slip without interrupting the shift.

- Stale shift warning: If yesterday''s shift was left open longer than 24 hours (or on another terminal), CB POS labels it Stale Shift so managers can inspect it via View other stale shift(s) or close it cleanly with Force Close… and a mandatory reason.

## Closing the Day in Two Calm Steps

- Open the Shift dialog and click End Shift .

- Step 1: Count Cash (Blind Count): Count every real note and coin in the drawer — including your opening float — without seeing the system''s expected figure first. A blind count prevents honest guesswork and builds real accountability. Click Next .

- Step 2: Review & Close: CB POS reveals Expected , Actual , and Variance side by side. If variance is anything other than 0.00 , pick a reason category ( Till Error , Miscounted , Unexplained Shortage , or Other ) and type a clear note under Reason for Variance .

- Print Z-Report & Back Up: Click Close Shift & Print . If your printer is turned off or out of paper, CB POS tells you the shift is safely closed and offers Try Again or Continue Without Printing . Right afterward, accept the prompt to save an encrypted backup onto a USB drive or second folder.

Handling a Rs. 200 shortage calmly: Before worrying about theft, check three everyday causes first: an unlogged Cash Out paid to a delivery rider, a note tucked under the plastic coin tray, or a customer who received wrong change. Record the real count honestly and note your finding — over a week, the Shift Variance Report (Chapter 12) shows whether it was a one-off slip or a repeating pattern.

A steady Kandy grocery habit: Keep a small Rs. 5,000 float box aside. At closing, count Rs. 5,000 back into tomorrow''s float box first, then envelope the remaining cash to match the Z-Report net figure. Opening the next morning takes less than a minute.

Connects to: Pulls tender totals from POS Checkout (Ch 3) · Triggers Encrypted Backups (Ch 15) · Variance & Cash Movement history feed Reports (Ch 12) and Audit Logs (Ch 13) .', 'published', '103', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-product-catalog-en', 'manual-product-catalog', 'en', (SELECT id FROM docs_categories WHERE slug='products-inventory'), 'product-catalog', 'Inventory, Products, Categories, Units, CSV Import & Labels', 'Your Inventory hub keeps every item your shop buys or sells in one tidy catalog. Add products one at a time, import thousands from Excel or CSV, buy rice by the 50 kg sack and sell', 'Your Inventory hub keeps every item your shop buys or sells in one tidy catalog. Add products one at a time, import thousands from Excel or CSV, buy rice by the 50 kg sack and sell it by the 500 g packet, track combos and services, store Sinhala and Tamil names alongside English, and print sharp barcode stickers right at your counter.

- Catalog search & table: Type a barcode or partial product name to filter instantly. Click any row to edit details or check stock history.

- Add & Adjust controls: Create new items, jump straight into quick stock adjustments ( Ctrl+J , covered in Chapter 6), or adjust cost manually with proper permission.

- Setup & bulk tools: Launch Categories , Manage Units , Import Products (Excel / CSV) , and Print Labels without leaving the screen.

## Item Types You Can Sell

Item Type / Everyday Example / How CB POS Handles It

Simple item / Biscuit packet, soap bar, padlock / Standard barcode scan, unit count deducted on sale.

Weighted item / Red dhal, onions, nails sold per kg / Prompts for weight (up to 3 decimals) or parses weighing-scale barcodes.

Service item / Photocopying, phone repair labour, delivery fee / Sold at the counter with zero stock tracking required.

Composite (bundle) / New Year hamper, gift pack, combo meal / Deducts every listed child component from stock automatically when sold.

Batch-tracked item / Medicine strips, milk powder, yogurt / Tracks lot numbers, expiry dates, and MRP; prompts cashier to pick a batch.

Serial / IMEI item / Smartphones, blenders, power drills / Captures each unique serial/IMEI at sale for warranty lookup and returns.

## Inside the 5-Tab Product Editor

- General tab: Type Name (EN)* (required), plus optional Name (SI) and Name (TA) so receipts and shelf labels print cleanly in the language your customers read. Leave Barcode* blank to auto-generate one. Set Category , Selling Price* , and toggle smart checkout rules: Allow Price Override at Checkout (turn off for fixed MRP items), Price Changes Often (adds eggs or vegetables to the F11 Price Board), Track Batches & Expiry , and Age-Restricted Item .

- Inventory tab: Configure Stock Qty , Reorder Point , Preferred Qty , Default Supplier , and Unit of Measurement . Buy in cartons and sell by the piece? Pick a Purchase Unit and enter the Conversion Factor (for example, 1 Case = 24 pcs ). You can also mark the item as a Weighted Item or Service Item here.

- Composition tab: Build hampers or bundles by adding child component barcodes and quantities.

- Image tab: Upload a product photo for quick visual confirmation (or clear it anytime).

- Warranty tab: Shown when Warranty is enabled for your shop type (pictured below).

## Organising Categories & Units

## Bulk Excel / CSV Import

## Clean 4-step import workflow

- Click Download Excel Template (.xlsx) (or CSV if preferred) and fill in your products neatly in Excel.

- Click Choose File and pick your saved spreadsheet.

- Choose how to handle existing barcodes: Skip existing (safe) or Update details (keep stock & cost) . Tick Create missing categories automatically if you want new groups built on the fly.

- Click Import . Review Created, Updated, Skipped, and Failed counts — if any row had a typo, click Download Error Report (.csv) , fix just those rows, and re-import.

Safe re-import trick: Already live and simply want to add missing Sinhala or Tamil names across 500 items? Export your products, fill in the name columns in Excel, and import using Update details (keep stock & cost) . Your live shelf counts and AVCO costs stay completely untouched.

Multi-terminal note: On a secondary till connected to a Main PC, the product catalog stays read-only so two tills never overwrite each other. Add or edit items on the Main PC and they sync across every till automatically.

## Printing Barcode & Shelf Labels

- Scan or search each item inside Print Labels and enter how many stickers you need under Qty .

- Choose your label size (such as 50 × 30 mm , 40 × 25 mm , 58 mm (Receipt) , or a Custom size down to 25 × 15 mm ) and pick your preferred language layout.

- Click Preview Labels to confirm alignment and Sinhala/Tamil text clarity before using sticker rolls.

- Click Print Labels ( Ctrl+P ). If printing fails, verify your printer selection under Settings → Hardware .

Connects to: Costs update automatically through GRNs (Ch 7) · Stock adjustments and counts live in Stock Control (Ch 6) · Checkout prompts obey these rules in POS Checkout (Ch 3) .', 'published', '104', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-stock-control-en', 'manual-stock-control', 'en', (SELECT id FROM docs_categories WHERE slug='products-inventory'), 'stock-control', 'Stock Control, Stock Counts, Reorder & Batch Expiry', 'When your screen says 18 bottles of cooking oil but the shelf only holds 11, guessing never fixes the leak. Stock Control puts three calm tools side by side — Reorder , Stock Count', 'When your screen says 18 bottles of cooking oil but the shelf only holds 11, guessing never fixes the leak. Stock Control puts three calm tools side by side — Reorder , Stock Count , and Adjustments — alongside the Expiring & Expired Batches rescue window. Every single change writes a permanent stock movement with a user, a reason, and a timestamp, so nothing ever disappears in silence.

## 6.1 Finding Your Way Around Stock Control

Open Stock Control from the left sidebar to manage shelf accuracy across all three tabs. If you spot a damaged packet while browsing products, you can also jump straight to an adjustment from Inventory by pressing Ctrl+J .

1 Three Working Tabs Switch cleanly between Reorder , Stock Count , and Adjustments without leaving the workspace.

2 Search & Filter History Look up any product name, barcode, or written reason to see who adjusted stock and what the new quantity became.

3 Adjust Stock Action Click Adjust Stock to log breakage, expiry, theft, found items, or opening corrections with a required reason.

Tab / What It Handles / When to Open It / Connected Module

Reorder / Items where current stock is at or below the reorder point, grouped by supplier. / Daily or before calling distributors. / Purchasing (creates one PO per supplier).

Stock Count / Guided physical counts with draft autosave, live-sale tracking, and variance review. / Weekly cycle count or monthly full count. / Inventory Valuation & Stock Movement Audit .

Adjustments / One-off manual corrections for damage, expiry, theft, found stock, or other causes. / The moment you spot a missing or spoiled item. / Audit Log & Profit/Loss reports.

## 6.2 Running a Stock Count Without Closing the Shop

Most small shops put off stock takes because they fear shutting the doors on paying customers. In CB POS, you can count one aisle on a quiet Tuesday morning while the front counter keeps ringing up bills.

1 Category or Full Scope Pick one shelf group (such as Beverages ) or All Categories and load items in one click, or scan straight down the aisle.

2 Auto-Saved Drafts Stop halfway to serve a rush. Your draft waits safely under History until you return.

3 Live-Shop Protection If an item sells or arrives on a GRN after you counted it, CB POS tracks that difference and folds it into the final math automatically.

- Open Stock Control → Stock Count → New Count . Add a short note such as “May Rice & Dry Goods Count.”

- Choose a Category (or All Categories ) and click Load Products . Walk the shelf and type the real physical quantity you see.

- Every entry saves as a Draft automatically. If a customer interrupts you, pick up right where you stopped later.

- Click Finalize Count to review both Net variance (surpluses minus shortages at cost) and Total discrepancy (every mismatch counted, even if two errors cancel each other out).

- When the numbers look honest, click Approve & Apply . CB POS posts every adjustment together in one safe transaction.

## Before You Click Approve & Apply

- Check high-value shortages twice in the storeroom before accepting them.

- Notice any alert saying items were sold or received while you counted — CB POS includes them automatically.

- Remember why Total discrepancy matters: being +5 on one oil brand and −5 on another hides a Rs. 0 net variance, yet it still reveals scanning mix-ups.

- Count one fast-moving category every week instead of saving 2,000 items for one exhausting Sunday.

## 6.3 Smart Reordering Before Best-Sellers Run Dry

Running out of your fastest-moving milk powder or soap sends regulars to the shop down the road. The Reorder tab gathers every item at or below its reorder point and groups the list neatly by default supplier.

1 Grouped by Supplier Low-stock items sit under their default distributor so you can build an order list during a quick phone check.

2 Split Into Separate POs Tick items from three different suppliers and click Create Purchase Order(s) — CB POS creates one tidy PO per supplier automatically.

3 Quick Level Tuning Use Adjust Reorder Level right on a row when school holidays or Avurudu demand rises.

## 6.4 Batch Tracking, FEFO Picking & Expiry Rescue

For pharmacies, groceries, cosmetics, and packaged foods, CB POS tracks individual stock lots with a Batch No , Expiry Date (entered as MM/YY and saved as the last day of that month), and optional per-batch MRP . When selling, CB POS uses FEFO (First-Expiry-First-Out) order: batches that expire soonest appear first, followed by oldest received stock, so newer deliveries never sit in front of older packets.

## Four Clear Time Windows

Switch between < 30 Days , < 60 Days , < 90 Days , and Expired to spot risk early. Each row displays the product, Batch No , Expiry Date , MRP , Qty on Hand , and current status badge.

## Two Active Actions Today

- Discount / Clearance: Move near-expiry stock quickly while it is still safe to use and recover your cash.

- Write-off / Mark Expired: Remove already-expired batches from sellable stock with a recorded adjustment so cashiers cannot accidentally scan them out.

Honest Note on Expired Batch Returns (v1.5.0): The Return to Supplier button inside Expiring & Expired Batches is intentionally disabled in v1.5.0 ( “Supplier returns are not available in this version.” ). When a distributor takes back expired goods and issues a replacement or credit, use Write-off / Mark Expired to remove the batch, record any supplier credit with Adjust Balance under Purchasing → Payables , and keep a note of the distributor’s credit slip number.

Gampaha Pharmacy Routine: Check the < 90 Days tab on the first Monday of every month. Ninety days gives you enough breathing room to contact your rep or discount slow creams long before they turn into dead stock on the Expired tab.

How This Chapter Connects: Low-stock items on Reorder feed directly into Purchasing (Ch 7). Batches and expiry dates enter during GRN receiving (Ch 7) and drive FEFO selection at POS Checkout (Ch 3). Every variance and write-off appears in Stock Movement Audit (Ch 12).', 'published', '105', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-purchase-orders-en', 'manual-purchase-orders', 'en', (SELECT id FROM docs_categories WHERE slug='purchasing'), 'purchase-orders', 'Purchasing — Suppliers, Purchase Orders, GRN & Payables', 'When a delivery lorry arrives with 40 cartons and a handwritten invoice, tucking paper slips into a cash drawer guarantees confusion three weeks later. Purchasing organizes every s', 'When a delivery lorry arrives with 40 cartons and a handwritten invoice, tucking paper slips into a cash drawer guarantees confusion three weeks later. Purchasing organizes every step from placing the order to settling the supplier cheque across four clean tabs: Suppliers , Purchase Orders , Goods Received , and Payables .

## 7.1 Step 1 — Suppliers & Purchase Orders

Start by saving your distributors once under Suppliers with their contact person, phone number, tax/TIN number, and credit Payment Terms (days) . Then build formal Purchase Orders whenever you restock — either manually with + New PO or straight from Chapter 6’s Reorder screen.

1 Supplier Directory Search by company name or contact, and deactivate old distributors safely without losing past GRNs or ledgers.

2 Payment Terms (Days) Store each supplier’s credit window (for example, 14 or 30 days) so CB POS flags overdue bills accurately.

3 Tax / TIN Record Keep VAT-registered distributor TINs handy alongside every incoming invoice for clean monthly reconciliation.

1 Clear Order Lifecycle Track orders through Draft , Ordered , Partly Received , Received , and Cancelled so nothing gets double-ordered.

2 Print or Share PDF Export a clean Purchase Order PDF to send directly to your distributor’s rep on WhatsApp or email.

3 One-Click Receiving Select any open PO and click Receive Goods to load its exact lines into a new GRN without retyping.

## 7.2 Step 2 — Receiving Deliveries (GRN), Unit Conversion & Discrepancy Checks

A Goods Received Note (GRN) is the single moment incoming stock becomes official inside CB POS. It raises stock on hand, recalculates your weighted-average cost (AVCO), records batch and expiry details, captures deductible Input VAT, and updates what you owe the supplier — all in one transaction.

1 Receive Against Order Choose your supplier and click Load next to Receive against Order , then enter the vendor’s paper invoice number in Ref # .

2 Purchase Units & Batches Type received cases or sacks alongside batch number, expiry ( MM/YY ), and MRP. CB POS converts them into individual selling units automatically.

3 Input VAT & Commit Stock Enter VAT on Invoice from a valid supplier tax invoice to track deductible input VAT, then click Commit Stock .

## Unit Conversion: Buy by Carton, Sell by Piece

Configure a product’s Purchase Unit and Conversion Factor once inside the Product Editor (Ch 5). For example, if you buy soap in cases of 24 bars ( 1 Case = 24 pcs ), enter 5 cases and Rs. 3,840.00 per case on the GRN. CB POS converts that automatically to 120 pcs added to stock at Rs. 160.00 per bar. The same works for 50 kg rice sacks sold in kilograms or grams.

## PO-to-GRN Discrepancy Check

Suppliers rarely deliver every line identically — two cartons may be short or a batch price may have risen. When you click Commit Stock against a PO, CB POS compares what you received against what you ordered and displays a clear discrepancy list before saving. Double-check the lorry invoice, confirm the real count, and the remaining balance stays neatly open as Partly Received for next week’s delivery.

## Worked Example — AVCO Weighted-Average Cost

Suppose your grocery already holds 10 tins of milk powder bought at Rs. 900.00 each (stock value = Rs. 9,000.00 ).

Today’s lorry delivers 10 new tins at a higher wholesale price of Rs. 1,000.00 each (new delivery = Rs. 10,000.00 ).

CB POS adds both layers together: (Rs. 9,000 + Rs. 10,000) ÷ 20 tins = Rs. 950.00 per tin.

Your profit reports now use Rs. 950.00 as the real cost — neither understating profit with the new price nor overstating it with the old price.

## 7.3 Step 3 — Supplier Payables, Payments & Running Ledger

Every committed credit GRN automatically adds a charge to that supplier’s ledger. You never have to maintain a second notebook to remember which cheque cleared or which invoice is 10 days past terms.

1 Balance & Overdue Clarity Sort who you owe, how many days an invoice sits past payment terms, and when you last settled an account.

2 Partial or Full Payments Click Make Payment , tick Pay full balance or enter a partial rupee amount, pick Cash, Cheque, or Bank Transfer, and save the reference number.

3 Credits Stay Visible Overpaid a distributor or logged a return credit? CB POS clearly shows “Supplier owes you Rs. X” so no credit is forgotten.

Audit-Ready Opening Balances: Switching from a paper supplier book? Enter your current unpaid amount once using Adjust Balance inside the supplier’s ledger and write a clear note such as “Opening balance from paper ledger p.18.” Every adjustment stays recorded permanently with your name and date.

How This Chapter Connects: Reorder (Ch 6) creates draft POs automatically. Committing a GRN updates stock and batches in Inventory (Ch 5 & Ch 6), feeds AVCO into Profit & Loss, and sends deductible Input VAT into Tax Liability and Tax Filing Summary (Ch 12).', 'published', '106', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-credit-and-loyalty-en', 'manual-credit-and-loyalty', 'en', (SELECT id FROM docs_categories WHERE slug='customers'), 'credit-and-loyalty', 'Customers, Credit Book, Statements & Loyalty Points', 'Every Sri Lankan shopkeeper knows the awkward silence when a loyal customer asks, “Didn’t I settle Rs. 3,000 last Friday?” The Customers module replaces dog-eared exercise books wi', 'Every Sri Lankan shopkeeper knows the awkward silence when a loyal customer asks, “Didn’t I settle Rs. 3,000 last Friday?” The Customers module replaces dog-eared exercise books with a ledger-backed credit book, clear credit limits, overdue tracking, printable statements, and automatic loyalty points.

## 8.1 The Credit Book & Ledger-Only Balances

Every rupee a customer owes is calculated directly from their ledger entries — credit sales, refunds credited back, payments received, and reasoned manual adjustments. CB POS never relies on a single editable balance box that can drift out of sync. If you ever question a total, the chronological running ledger explains every single rupee down to the exact receipt number.

1 Customer Summary KPIs See at a glance how much credit is currently out, how much remains available under the limit, and how many points the buyer holds.

2 Date-Filtered Ledger Inside Open Ledger , jump between Last 30 Days , This Month , custom From / To dates, or View All Time to answer any question in seconds.

3 Clean Statements Click Print Statement to produce a clear, itemized PDF or printed summary of bills and payments before month-end follow-up.

## 8.2 Credit Limits vs. Overdue Warnings

CB POS separates two distinct questions about every account customer so you can manage cashflow calmly without embarrassing regulars unnecessarily.

Protection / What It Checks / How It Is Set / Where You Watch It

Credit Limit / Total outstanding debt compared to the maximum amount you allow this buyer to owe. / Per customer (with a shop default in Settings → Sales & Tax ; 0 means no credit). / At POS Checkout and in the Customer Credit Report .

Overdue Tracking / How many days have passed since the oldest unpaid credit charge compared to their payment terms. / Per customer Payment Terms (days) field. / In the Overdue Customers report, sorted by days overdue.

## Worked Example — Two Different Risks

Mr. Perera (Local Contractor) has a credit limit of Rs. 50,000.00 and 30-day terms. Today he owes Rs. 48,000.00 from last week’s cement order — he is not overdue , yet a new Rs. 5,000.00 credit bill pushes him past his limit.

Silva Tea Room has a credit limit of Rs. 20,000.00 and 14-day terms. They owe only Rs. 4,500.00 , well under the limit — but the bill is 38 days old , so they appear at the top of Overdue Customers with 24 days overdue .

## 8.3 Receiving Repayments Safely

When a regular stops by with cash, a cheque, or a bank transfer slip, click Receive Payment from either the Customers list or the customer’s ledger.

- Select the customer and confirm their current Outstanding balance shown inside the dialog.

- Type a partial payment amount, or tap Pay Full to clear the entire balance.

- Choose Cash, Card, Bank Transfer, or Cheque (CB POS blocks Credit as a repayment method so nobody pays debt with more debt). Add a cheque number or transfer reference and optional note.

- Click Record Payment . CB POS writes the ledger entry and updates available credit right away.

## 8.4 Loyalty Points: Earn on Spend, Redeem as Discount

When loyalty is enabled in Settings → System , attached customers earn whole points automatically based on the final bill amount after all discounts and redemptions (using the earning ratio set in Settings → Sales & Tax ). At checkout, redemption works strictly as a real rupee discount on the bill — never as a fake payment tender.

- Minimum threshold & cap: CB POS checks your shop’s minimum points required before redeeming and ensures the rupee discount never exceeds the bill total.

- Clean reversals: If a sale is refunded or voided, earned points reverse and redeemed points return to the customer’s balance automatically (capped safely at what was originally redeemed).

- Goodwill adjustments: Managers can click Adjust Points inside the customer’s ledger to award bonus points or fix an earlier mistake with a written reason.

Negombo Hardware Tip: Pair a contractor’s account with a wholesale Price List (Ch 9) and a firm credit limit. When the cashier selects their name with F2 , their trade prices load automatically and their limit stays protected — zero awkward guesswork at the counter.

How This Chapter Connects: Attach customers at POS Checkout ( F2 , Ch 3) for credit sales, trade price lists, and loyalty points. Print statements here, and review shop-wide receivables weekly in Customer Credit Report and Overdue Customers (Ch 12).', 'published', '107', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-pricing-en', 'manual-pricing', 'en', (SELECT id FROM docs_categories WHERE slug='products-inventory'), 'pricing', 'Pricing Power — Price Lists, Bulk Adjust, Price Board & Promotions', 'Vegetables, eggs, fish, and coconut oil move almost every morning. Wholesale hotel buyers expect trade pricing. Slow evening hours beg for a timed bakery discount. CB POS puts all ', 'Vegetables, eggs, fish, and coconut oil move almost every morning. Wholesale hotel buyers expect trade pricing. Slow evening hours beg for a timed bakery discount. CB POS puts all three tools under one roof — Price Lists , the F11 Price Board , and scheduled Promotions — with clear rules so every cashier rings up the exact right price automatically.

## 9.1 Price Lists & Safe Bulk Adjustment

Use Price Lists to give repeat buyer groups — such as Wholesale, Hotel Buyers, Staff, or VIP members — dedicated rates that activate the moment you attach that customer to a sale. Add optional Start Date and End Date windows for seasonal trade rates.

1 Active & Dated Tiers Create named lists in the sidebar, toggle Active , and assign optional start/end dates so temporary offers expire cleanly.

2 Per-Item Overrides Double-click any product (or click Set Price ) to set a special price. Click Remove Special Price to return it to standard retail.

3 Bulk Adjust With Preview Update selected items, one category, or all products using Percentage Discount , Fixed Discount , Fixed Markup , or Margin over Cost — before touching live prices.

## Smart Rounding Options

Inside Bulk Adjust... , keep shelf labels tidy with four rounding modes:

- Exact 2 decimals (for strict trade invoices).

- Nearest Rs. 1.00 (clean everyday cash pricing).

- Nearest Rs. 5.00 (faster change handling in busy markets).

- Charm Pricing (.99) (classic retail shelf presentation).

Below-Cost Safety Net: Before clicking Apply Adjustments , scan the Preview Impact table. Any product whose new rate drops below its purchase cost flashes a clear Below Cost (−Rs. X) warning so you never sell at a hidden loss.

## 9.2 Morning Updates in 30 Seconds — Price Board ( F11 )

Mark fast-changing items — vegetables, eggs, fish, gas, or cement — with Price Changes Often (Daily Price Board) inside the Product Editor (Ch 5). Every morning, press F11 from the POS counter to open one calm price-editing table (available when enabled in Settings → Features and on editable terminals).

## 9.3 Scheduled Promotions & the Best-Of Pricing Rule

Build time-boxed campaigns under Promotions & Campaigns for festive weekends, clearance pushes, or quiet afternoon hours. Every campaign can target All Products or one specific Category , restrict to chosen weekdays (quick buttons for All Days , Weekdays , and Weekend ), and even limit to daily hours (including overnight windows such as 22:00 to 04:00 ).

1 Quick On/Off Control Pause or reactivate any campaign with one toggle without deleting its dates or category setup.

2 Schedule & Scope Visibility Read Daily Hours (or All Day ), start/end timestamps, and whether a rule applies store-wide or to one category.

3 Status Badges Clear labels flag Upcoming , Expired , and any unsupported legacy promotion types immediately.

## How Price Lists & Promotions Combine — Best-Of Rule (Default)

By default, CB POS uses best-of mode ( Stack promotions with custom price lists is off in Settings → Sales & Tax ). Customers automatically receive whichever single price is lowest — never double-discounted by surprise:

Suppose a bag of flour normally sells at Rs. 1,000.00 . A hotel buyer’s Wholesale Price List sets it to Rs. 920.00 . On Friday evening, a 10% Happy Hour promotion lowers retail to Rs. 900.00 .

In best-of mode , the buyer pays Rs. 900.00 (the cheapest of Rs. 1,000, Rs. 920, and Rs. 900). If you deliberately turn stacking on in Settings, the 10% promo discounts the Rs. 920 list price to Rs. 828.00 instead.

Honest Note on Legacy BOGO Promotions (v1.5.0): New campaigns in v1.5.0 support Percentage and Fixed Amount discounts. Older Buy One Get One records stay visible so no history is lost, but display the badge Not applied (type not supported yet) and do not apply automatically at checkout. During overlapping valid promotions, CB POS always picks the lowest price for the customer and alerts you when saving an overlap.

Colombo Bakery Move: Create a Bakery Evening 20% Off promotion scoped to Breads & Pastries running All Days from 18:30 to 20:30 . Unsold buns clear quickly before closing with zero mental math at the till.

How This Chapter Connects: Customer price lists and promotions evaluate silently inside POS Checkout (Ch 3). Updated Price Board items send straight to Print Labels (Ch 5). Every rupee discounted feeds Discounts & Price Overrides (Ch 12).', 'published', '108', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-warranty-claims-en', 'manual-warranty-claims', 'en', (SELECT id FROM docs_categories WHERE slug='warranty'), 'warranty-claims', 'Warranty, Serial Numbers, Claims Board & Extended Plans', 'When a shopper returns eight months after buying a blender or smartphone, hunting through faded paper slips costs time and goodwill. Enable Warranty & Repairs (and Serial & IMEI Tr', 'When a shopper returns eight months after buying a blender or smartphone, hunting through faded paper slips costs time and goodwill. Enable Warranty & Repairs (and Serial & IMEI Tracking ) in Settings → Features to snapshot exact promises at checkout, look up any item in two seconds with F9 , and track every repair or supplier RMA right through collection.

## 10.1 Reusable Warranty Policies & the Snapshot Promise

Build your standard warranty templates once under Warranty Policies . Every policy stores English, Sinhala, and Tamil names, a duration (Days, Months, or Years), a remedy ( Repair or Replace , Repair Only , Replace Only , or Refund ), provider details, and exclusions such as liquid or physical damage. The moment a sale completes, CB POS permanently snapshots those exact terms onto the customer’s warranty record — so editing a policy next year never breaks the promise you gave last year’s buyer.

1 Three Policy Types Use Shop Warranty for in-house fixes, Manufacturer Warranty for agent/brand coverage, and Extended Warranty for paid add-on plans.

2 AFTER_BASE Extended Rule Paid extended plans default to AFTER_BASE , meaning extra coverage begins after the base warranty expires rather than overlapping it.

3 Snapshotted Exclusions Terms typed once appear automatically on printed warranty cards, lookups, and statutory Tax Invoices where relevant.

## Worked Example — How AFTER_BASE Protects Your Promise

A customer buys a rice cooker on 1 March 2026 with a 12-month Manufacturer Warranty (valid until 28 February 2027 ) and adds a paid 12-month Extended Warranty Plan .

Because the extended policy uses AFTER_BASE , it does not waste a single day running alongside year one. It starts on 1 March 2027 and runs cleanly through 29 February 2028 — two full years of protection.

## 10.2 Tracking Repairs & Supplier RMAs on the Claims Board

No customer unit should ever vanish on a back-room shelf or inside a distributor’s WhatsApp chat. The Warranty Claims Board uses a calm master-detail layout with coverage badges ( Covered vs. Out of Warranty / Chargeable ) and a strict status timeline from intake to customer collection.

1 Queue Filters Jump straight to Open Claims , At Supplier , or Overdue at Supplier (> 14 days) so slow distributors get followed up promptly.

2 Full Detail Panel Inspect the customer’s phone, exact serial/IMEI, reported defect, supplier dispatch reference, and complete step-by-step history.

3 Stock-Safe Resolution Choosing Replace from Stock deducts the replacement unit automatically and writes a proper StockMovement .

Claim Status / What It Means in Your Shop / Typical Next Action

INTAKE / Customer has handed in the item; fault notes recorded and intake slip printed. / Move to inspection, dispatch to supplier, or reject if excluded.

IN_INSPECTION / Your technician is checking whether the fault is genuine or physical/liquid damage. / Send to distributor, resolve in-house, or reject with reason.

SUPPLIER_DISPATCHED / Sent out to the brand agent or distributor for repair or swap. / Watch the Overdue (> 14 days) filter until it returns.

SUPPLIER_RETURNED / Unit is back in your shop; supplier credit or repair cost logged. / Record final outcome and move to RESOLVED .

RESOLVED / Repaired, replaced from stock, or refunded. Customer charge logged if out of warranty. / Call the customer for pickup.

COLLECTED / Customer has received the unit and the claim is closed cleanly. / Complete (archived in Claims Register & Cost reports).

## 10.3 Two-Second Counter Lookup ( F9 ) & Serial Corrections

During a busy evening queue, press F9 anywhere in POS Checkout to open Warranty Lookup . Focus lands immediately on the search box so you can scan a serial/IMEI barcode straight from the box — or type a receipt number, warranty code, customer name, or phone number.

Audited Serial Correction: Mistyped one digit of an IMEI during a rushed checkout? Managers with permission can correct the serial right inside Warranty Lookup . CB POS demands a clear written reason (such as “Corrected serial number entered incorrectly at checkout” ) and records both the old and new serial in the Audit Log .

Simple Retention Habit: Switch Print warranty cards in Settings → Receipt → Display to Ask after checkout or Always print . Then review the Expiring Warranties report each month to remind happy customers before their coverage ends.

How This Chapter Connects: Policies attach to products or categories in Inventory (Ch 5). Serial/IMEI capture runs during POS Checkout (Ch 3). Warranty coverage and repair expenses feed 5 Warranty Reports including Claims Register and Claim Cost Analysis (Ch 12).', 'published', '109', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-invoices-en', 'manual-invoices', 'en', (SELECT id FROM docs_categories WHERE slug='receipts'), 'invoices', 'Documents Browser, Quotations & 2026 Statutory VAT Tax Invoices', 'Every receipt, quotation, purchase record, and voided bill your shop produces gathers inside one searchable Document Browser . For VAT-registered businesses, CB POS also produces s', 'Every receipt, quotation, purchase record, and voided bill your shop produces gathers inside one searchable Document Browser . For VAT-registered businesses, CB POS also produces statutory A4 PDF Tax Invoices formatted for Sri Lanka’s VAT Act No. 14 of 2002 (Section 20) and 2026 Gazette rules — with gap-free serial numbers, strict [ ORIGINAL ] / [ COPY ONLY ] stamping, and razor-sharp Sinhala and Tamil vector text.

## 11.1 Using the Unified Document Browser

Open Documents from the sidebar to browse your complete paper trail in a calm master-detail layout. Use arrow keys to step through the left-hand list while line items, tax figures, payments, notes, and party details update instantly on the right.

1 Type, Status & Date Filters Narrow quickly by Type ( All , Sales , Purchases , Proforma ), Status ( Completed , Void , Draft , Quote , Expired , Converted ), and From / To dates.

2 Live Detail Panel Inspect every line item, unit price, discount, VAT (18%), SSCL (2.5%), net revenue, expiry date, and payment tender without opening popups.

3 Direct Actions Click Reprint , Convert to Sale (for quotations), Refund , Void , or Transfer (reassign an order to another active user).

Document Type / What You Use It For / Typical Statuses / Key Actions

Sales (Receipts & Bills) / Completed counter bills, refunds linked to an original sale, and cancelled bills. / Completed , Void / Reprint, Refund, Void, Transfer.

Purchases (GRN Records) / Incoming stock notes received from suppliers with invoice references and totals. / Completed , Draft / Review line items, cost totals & supplier link.

Proforma / Quotations / Formal price quotes for schools, offices, builders, or wholesale buyers. / Quote , Converted , Expired / + New Proforma , Reprint, Convert to Sale into POS cart.

## 11.2 2026 Statutory VAT Tax Invoices

When VAT is enabled in Settings → Sales & Tax and your shop’s 9-digit TIN is configured, ticking Issue official VAT Tax Invoice at checkout generates a compliant A4 Tax Invoice under strict Sri Lankan IRD rules.

## Atomic Serial Format: YYMMM_QQQQ_XXXXX

Every Tax Invoice takes a database-locked, gap-free serial number tracked per monthly prefix:

- YYMMM — 2-digit year and invariant 3-letter month (e.g., 26DEC ).

- QQQQ — Your register’s unique Terminal ID (set in Settings → Documents , e.g., MAIN or TERM01 ).

- XXXXX — 5-digit sequential counter resetting each month (e.g., 00042 ).

- Credit Notes: Refunds on a Tax Invoice automatically add the CN_ prefix (e.g., CN_26DEC_TERM01_00001 ).

## [ ORIGINAL ] vs. [ COPY ONLY ] Protection

CB POS enforces single-original stamping automatically so your audit trail stays airtight:

- Only the first successful print or PDF export receives the [ ORIGINAL ] marking and saves original_printed_at .

- If saving the PDF fails on disk, the ORIGINAL mark is not wasted — you can fix the folder or printer and try again cleanly.

- Every later reprint automatically stamps [ COPY ONLY ] and logs the incremented print count.

## Mandatory Buyer Checks & 28-Day Window

Before issuing a statutory Tax Invoice, CB POS validates three buyer fields: Name , Address , and an exact 9-digit TIN (digits only). A Tax Invoice must also be issued within the 28-day statutory window measured from the original sale date. Each generated A4 PDF displays the issue date, supply date, itemized values, VAT/SSCL breakdown, payment method, warranty snapshot (when applicable), signature blocks, and the retention reminder to keep records for at least 5 years.

Crisp Sinhala & Tamil Vector PDFs: CB POS shapes Sinhala (සිංහල) and Tamil (தமிழ்) through HarfBuzz + Noto Sans vector glyphs instead of blurry screenshots. Names, addresses, and items stay razor-sharp at any zoom level, remain searchable inside PDF viewers, and email quickly as compact files.

Multi-Till Safety Rule: Running two or more computers on LAN Sync or PostgreSQL? Assign a unique Terminal ID to every register in Settings → Documents (for example, TERM01 , TERM02 ). That prevents serial collisions across tills and keeps every Tax Invoice sequence clean and traceable.

How This Chapter Connects: Invoices and quotations begin at POS Checkout (Ch 3) or + New Proforma here. Tax Invoice totals, Credit Notes, and Input VAT from Purchasing (Ch 7) reconcile together inside Tax Liability and Tax Filing Summary (Ch 12).', 'published', '110', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-reports-en', 'manual-reports', 'en', (SELECT id FROM docs_categories WHERE slug='reports'), 'reports', 'Knowing Your Numbers: The Reports Hub & All 23 Reports', 'Most shopkeepers lose an entire Sunday at month-end copying paper slips into a spreadsheet. CB POS removes that chore. Inside Management → Reports , 23 ready-made reports answer yo', 'Most shopkeepers lose an entire Sunday at month-end copying paper slips into a spreadsheet. CB POS removes that chore. Inside Management → Reports , 23 ready-made reports answer your everyday sales, stock, tax, credit, audit, and warranty questions in seconds — with live filters, printed packs, Excel workbooks, and direct email built in.

## 12.1 Inside the Reports Catalog Hub

When you open Reports , CB POS greets you with a calm card catalog arranged in a fixed business order that never shifts when you switch between English, Sinhala, and Tamil: Sales → Inventory → Financial → Audit → Warranty .

Use the search box at the top to jump straight to any report by name. Click the small star icon in the corner of any report card to pin it to your Favorites group at the top of the screen. Reports that belong to a module you have turned off — such as Credit Book, Warranty, or VAT — stay neatly hidden until you enable them, so your team only sees what your shop actually uses.

## 12.2 Auto-Run Filters, Summary Totals & Background Speed

Every report opens in a full-width viewer built for reading long tables without strain. You do not need to hunt for a separate “Generate” button. Change a date preset, cashier, category, or supplier filter, and the report runs again automatically in the background — keeping the screen smooth and responsive even across a full year of receipts.

Above the table, summary KPI cards calculate totals across all matching records, not just the page on screen. Beneath the table, a pinned totals row stays locked in view as you scroll. On narrow laptop screens, horizontal scrolling stays neat and column values align clearly so rupees, quantities, and percentages are easy to scan at a glance.

1 Auto-Run Filters: Adjust date ranges, cashiers, categories, or suppliers and watch the table update immediately.

2 KPI Strip: Totals calculated across the entire filtered result, never just the current visible page.

3 Pinned Footer: Grand totals stay anchored at the bottom edge while you scroll through hundreds of rows.

4 One-Click Exports: Send the exact filtered view straight to your printer, Corporate Navy PDF, Excel ( .xlsx ), or Email.

## 12.3 Complete Directory of All 23 Reports

Every report is checked against the logged-in user’s permissions. Cashiers can check daily operations only if you grant access, while sensitive profit margins and tax filings stay restricted to owners and managers.

# / Report Name / What Question It Answers / When to Run / Gate / Access

Sales Reports (6)

1 / Daily Sales Summary

daily_sales_summary / How much revenue did the shop make each day, and how many completed bills were rung up? / Every evening / Always on · view_sales

2 / Sales by Category

sales_by_category / Which departments bring in the most turnover, and which ones are slowing down? / Weekly / Monthly / Always on · view_sales

3 / Sales by Product

sales_by_product / Which exact items are fast-moving best-sellers, and what share of gross revenue does each earn? / Weekly / Before reordering / Always on · view_sales

4 / Cashier Performance

cashier_performance / How many bills and what sales volume did each staff member handle during the period? / Weekly / Payroll / Always on · view_sales

5 / Discounts & Price Overrides

discounts_overrides / Where is margin leaking to line discounts, bill discounts, loyalty redemptions, or manual price cuts? / Weekly audit / Always on · view_sales

6 / Payment Method Summary

payment_method_summary / How much arrived through Cash, Card, Credit, Cheque, Bank Transfer, or QR payments? / Daily / Bank check / Always on · view_sales

Inventory Reports (2)

7 / Inventory Valuation

inventory_valuation / How much cash is tied up on the shelves at average cost (AVCO) compared with full retail value? / Monthly / Audit / Always on · inventory.view

8 / Low Stock Alert

low_stock / Which items have dropped below their reorder point, and which supplier should we call first? / Daily / Before PO / Always on · inventory.view

Financial Reports (6)

9 / Profit & Loss Statement

profit_loss / What is our real gross profit and margin percentage after subtracting cost of goods sold and SSCL expense? / Weekly / Monthly / Owner/Mgr · view_profit

10 / Tax Liability Report

tax_liability / Per invoice, how much Output VAT, SSCL expense, and GRN Input VAT make up our net VAT liability? / Monthly / Tax review / Requires VAT enabled · view_sales

11 / Tax Filing Summary

tax_filing_summary / What neat section-by-section totals should I hand my accountant for Inland Revenue filing? / Monthly / Quarterly / Requires VAT enabled · view_sales

12 / Cash Flow Report

cash_flow / Did more real money enter the business than leave it across sales, collections, expenses, and supplier bills? / Weekly / Monthly / Always on · view_sales

13 / Customer Credit Report

customer_credit / How much credit is extended across account customers, and how much room remains under each limit? / Weekly / Feature: credit_book · view_sales

14 / Overdue Customers

overdue_customers / Which credit customers have unpaid balances past due, for how many days, and when did they last pay? / Daily / Weekly / Feature: credit_book · view_sales

Audit & Loss-Prevention Reports (4)

15 / Stock Movement Audit

stock_movement / Why did a product’s shelf count change — sale, GRN, damage, return, or stock count adjustment — and who did it? / Whenever counts differ / Always on · view_sales

16 / Cash Movement Audit

cash_movement_audit / Which cash-in floats and cash-out petty expenses passed through the drawer, with exact user and reason? / Daily / Shift end / Always on · view_sales

17 / Shift Variance Report

shift_variance / Which shifts closed short or over compared with expected drawer cash, and what notes did the cashier leave? / Daily / Weekly / Always on · view_sales

18 / Void & Refund Report

void_refund / Who voided or refunded bills, which original receipt was affected, what was the reason, and who approved it? / Daily / Weekly / Always on · view_sales

Warranty & RMA Reports (5)

19 / Active Warranties

warranty_active / Which sold units and serial numbers are currently covered, until when, and how much extended plan revenue came in? / Weekly / Lookup / Feature: warranty · warranty.view

20 / Expiring Warranties

warranty_expiring / Which customer warranties expire in the next 30, 60, or 90 days for follow-ups or renewal offers? / Monthly / Feature: warranty · warranty.view

21 / Claims Register

warranty_claims_register / What is the live status, resolution, and age of every open, supplier-dispatched, and closed repair claim? / Daily / Weekly / Feature: warranty · warranty.view

22 / Claims by Product / Supplier

warranty_claims_by_product_supplier / Which model or distributor produces the highest failure rate, replacement count, and slowest turnaround? / Monthly / Buying review / Feature: warranty · warranty.view

23 / Claim Cost Analysis

warranty_claim_cost / What did replacements and repairs truly cost the shop after subtracting customer charges and supplier credits? / Monthly / Finance / Feature: warranty · view_profit + warranty.view

A Note on Profit & SSCL in Sri Lanka: Because CB POS treats SSCL as a business cost calculated on your taxable turnover preset rather than an extra line added to the customer’s bill, the Profit & Loss Statement subtracts SSCL expense directly from revenue and cost of goods sold. Your reported gross profit reflects what you actually keep.

## 12.4 Clean Exports & The Email Report Dialog

Sharing numbers with your accountant, partner, or bank manager should take ten seconds, not ten minutes. CB POS offers three polished ways out of every report viewer:

## Unified Corporate Navy PDF

Prints and exports crisp A4 documents stamped with your shop name, active date filters, KPI summary strip, deep navy table headers, right-aligned currency columns, and HarfBuzz-shaped Noto Sans vector glyphs. Sinhala and Tamil item names stay sharp at every zoom level — never blurry screenshots.

## Accountant Excel ( .xlsx ) & Direct Print

Excel exports write true numeric values (not text strings) so your accountant can sum, pivot, and filter columns immediately without cleaning cells. Column widths adjust automatically for Sinhala and Tamil scripts, and files write atomically so a sudden interruption never leaves a broken workbook behind.

## Sending Reports by Email

Click Email on any report to open the redesigned Email Report Dialog . A live readiness banner at the top confirms whether your SMTP mail server is ready. Enter one or several comma-separated recipient addresses, pick PDF , Excel , or Both , review the automatically prepared subject and KPI summary note, and press Ctrl + Enter (or click Send ). Sending happens in the background so your counter stays responsive. If the internet drops or a password is mistyped, the dialog stays open with a clear hint so you can fix it and retry in one click without retyping anything.

Daily Auto-Report on Autopilot: Configure Gmail SMTP once in Settings → Shop Info → Email and tick Enable Daily Auto-Report (for example, at 21:00). CB POS emails your Daily Sales Summary every night automatically — peaceful news when you are away from the shop.

How this connects: Sales & Shifts → GRN & AVCO Cost → All 23 Reports → Unified PDF / Excel / Print → Email Dialog & Daily Auto-Report.', 'published', '111', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-users-and-roles-en', 'manual-users-and-roles', 'en', (SELECT id FROM docs_categories WHERE slug='administration'), 'users-and-roles', 'Users, Roles, Manager Override & Audit Trails', 'Sharing a single “Admin” account creates two problems at once: staff can accidentally alter prices or view profits, and when something goes wrong, nobody can tell what happened. In', 'Sharing a single “Admin” account creates two problems at once: staff can accidentally alter prices or view profits, and when something goes wrong, nobody can tell what happened. In Management → Users & Roles , every team member receives their own fast PIN login, tailored permissions, and respectful accountability.

## 13.1 Staff Accounts, Built-in Roles & Permissions

Create a personal account for every owner, supervisor, and cashier. When a staff member leaves your shop, simply deactivate their account rather than deleting it — every past receipt, shift close, and stock entry stays intact for years of clean audits.

CB POS enforces collision-free security rules automatically. Every active user must hold a unique PIN so a PIN unambiguously identifies the real person at the counter. When you reactivate a former employee, CB POS asks for a fresh PIN. To prevent accidental lockouts, CB POS always protects the last active Admin account from being deleted or demoted. No user can change their own role or grant a permission they do not hold themselves.

## Role Comparison Matrix

Start with the three built-in roles below, or create custom roles (such as Storekeeper or Accountant ) inside the Role Manager whenever your shop grows.

Capability Area / Admin / Manager / Cashier

POS Sales, Scan, Hold & Recall / Yes / Yes / Yes

Own Shift Open, Cash In/Out & Close / Yes / Yes / Yes

Void Bills, Refunds & Price Overrides / Yes / Yes (Approve via PIN) / Override PIN required

Force-Close Stale Shifts (> 24 hrs) / Yes / Yes / No

Inventory, POs, GRNs & Stock Counts / Full access / Operational access / Lookup only (if enabled)

Warranty Claims & Supplier RMA / Full access / Full access / F9 Lookup at counter

Operational Sales & Stock Reports / Yes / Yes / Restricted by default

Profit & Loss & Claim Cost Reports / Yes / Optional (permission) / No

Settings, Backups, Users & Roles / Full control / No (unless granted) / No

## 13.2 Manager Override Without Holding Up the Queue

Imagine an evening rush at 6:30 PM. A cashier accidentally double-scans a tin of milk powder or needs to honor a promised discount above their limit. Instead of closing the register, logging out, logging in as the manager, and logging back in, CB POS opens the compact Manager Override Dialog right over the cart.

The supervisor steps over, types their personal PIN, and the restricted action runs immediately. The cashier stays logged in, the line keeps moving, and CB POS records both names — the cashier who requested the action and the supervisor who approved it.

## 13.3 Brute-Force Lockout, Idle Lock & The Audit Log

## Login Lockout & Idle Auto-Lock

In Settings → System → Security , set the maximum wrong PIN attempts (default 5 tries , range 3–20) and temporary lockout duration (default 300 seconds , range 30–3600). Repeated wrong guesses pause login automatically so nobody can guess a supervisor’s PIN by trial and error.

Turn on Lock screen when idle (1–60 minutes) for shared counters. When a cashier walks into the storeroom, the screen locks cleanly without losing a single item in their open cart.

## Unbreakable AuditLog Accountability

Every critical event writes a permanent row inside the local AuditLog containing the timestamp, acting user, approving supervisor (when overridden), exact reason, and before/after details. Covered events include:

- Voids, full/partial refunds, and manual price overrides

- Tax rate, Settings, feature-flag, and user-role edits

- Stock adjustments, GRN reversals, and serial corrections

- Warranty claim resolutions and supplier RMA dispatches

- Shift force-closes, backups, and database restores

Keep Two Admin PINs Safe Offline: CB POS protects your last active Admin from accidental removal, but if the sole owner forgets their PIN, you will need a backup Admin account to reset it. Assign a trusted second Admin (such as a spouse or co-owner) and keep both PINs written down in a locked safe.

How this connects: Users & Roles → Unique PIN Login & Idle Lock → Manager Override → Permanent AuditLog → Void, Discount & Shift Variance Reports.', 'published', '112', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-settings-en', 'manual-settings', 'en', (SELECT id FROM docs_categories WHERE slug='hardware'), 'settings', 'Settings A–Z: All 11 Pages Explained', 'Instead of dumping dozens of confusing checkboxes into one crowded window, CB POS organizes every option across 11 clean sidebar pages . The first seven configuration pages track u', 'Instead of dumping dozens of confusing checkboxes into one crowded window, CB POS organizes every option across 11 clean sidebar pages . The first seven configuration pages track unsaved edits so you can adjust several areas and click Save All once. The last four operational tool pages load on demand for speed and save every change immediately.

## 14.1 Quick Index of All 11 Settings Pages

# / Sidebar Page / Tabs / Layout / What Lives Here / Save Behavior

1 / Shop Info / Business · Banking · Email · Appearance / Shop name, address, VAT/TIN, currency ( Rs. ), bank details, Gmail SMTP, daily auto-report, font size, theme, and language. / Save All

2 / Sales & Tax / Sales · Tax / Search mode, max cashier discount, loyalty rules, credit defaults, VAT & SSCL rates, SSCL turnover presets, item tax exemptions. / Save All

3 / Documents / Numbering / Unique Terminal ID (synced with Network), yearly/monthly/never reset, live templates for Sale, Purchase, and Return numbers. / Save All

4 / Hardware / Printers · Cut & Drawer · Weighing Scale / Spooler / Network IP / USB direct printer setup, 58mm/80mm paper width, cutter, cash drawer pin, scale barcode prefix, test buttons. / Save All

5 / Receipt / Content · Display + Live Preview / Logo, headers/footers, barcode, WhatsApp/website QR code, warranty card print mode, and Sinhala/Tamil thermal font choice. / Save All

6 / System / Security · POS Behavior · Features · Backup · Updates / Idle lock, login lockout, void reason, instant scan, negative stock, auto-barcodes, auto-backup on close, update check toggle. / Save All

7 / Network / Mode · Server · Migration · LAN Sync / Standalone SQLite, PostgreSQL server (port 5432 ), one-time data migration, and Multi-Terminal LAN Sync (port 5555 ). / Save All

8 / Payments / Payment Method Cards / Cash, Card, Credit, QR, Cheque, Transfer, or custom tenders with shortcuts, cash-drawer trigger, and history-safe deactivation. / Auto-Save

9 / Data Safety / Backup · Restore · Maintenance · Export Data / Encrypted shop backup password, manual backups, verify & restore, VACUUM, integrity check, and Excel/CSV table export. / Auto-Save

10 / Admin Tools / Database · Error Logs · Hardware / App version & update check, DB path/counts/integrity check, local error log viewer & export, deep hardware diagnostics. / Auto-Save

11 / Features / Feature Toggle Cards / Instant switches for all 9 optional modules. Automatically read-only on synced Till terminals for catalog safety. / Auto-Save

On the bottom action bar, a small status line names any pages with unsaved edits. Changes that affect the whole window — language, theme, font size, database mode, or terminal role — offer a calm Restart now / Apply next launch prompt (never forcing a restart while a bill is open in the cart).

## 14.2 Shop Info, Documents, System & Payments (Pages 1, 3, 6 & 8)

These four pages cover your shop’s everyday identity, numbering discipline, counter safety, and tender types.

## Page 1 · Shop Info

- Business: Legal shop name, street address, phone, VAT registration number, company Tax ID, and currency symbol (default Rs. ). Typing a new currency symbol updates money fields live on the Sales & Tax page too.

- Banking: Bank name, account number, and branch printed on wholesale invoices and quotations.

- Email: One-click Use Gmail preset ( smtp.gmail.com , port 587 ), built-in step-by-step guide, SMTP credentials, and Enable Daily Auto-Report time and recipient address.

- Appearance: Base font size (8–24 pt), Ceylon Night (dark) or Ceylon Day (light) theme, and interface language — English, සිංහල, or தமிழ்.

## Page 3 · Documents

- Terminal ID: Unique code for this till (for example, TERM-01 ). Automatically stays synchronized with the Network page so edits on one page never overwrite the other.

- Reset Period: Choose whether sequence numbers reset Yearly , Monthly , or Never .

- Number Templates: Live previews verify Sale ( INV-{Y}-{seq:05d} ), Purchase ( GRN-{Y}-{seq:05d} ), and Return ( CN-{Y}-{seq:05d} ) patterns as you type — blocking invalid formats before you save. Under LAN Sync, CB POS adds your Terminal ID prefix automatically to prevent collisions.

## Page 6 · System

Organized into five focused tabs that shape how CB POS behaves at a busy counter:

- Security: Idle screen lock (1–60 min), mandatory void reason, max failed login attempts (3–20), and lockout seconds (30–3600).

- POS Behavior: Quick Pay ( F12 ), post-sale receipt options dialog, auto-select barcode match, instant barcode scan (adds Qty 1 immediately), and sound effects.

- Features (Inventory): Allow negative stock, auto-generate barcodes for new items, and base warranty switch.

- Backup: Auto-backup when closing CB POS, retention count (1–50 snapshots), and custom backup folder path.

- Updates: Toggle automatic startup version checks (downloads only a tiny version file; zero shop data sent) plus a manual Check for updates now button.

## Page 8 · Payments

Manage every tender button your cashiers see at checkout — Cash , Card , Credit , QR , Cheque , Bank Transfer , or custom local wallets.

Each card lets you toggle active status, edit display names, assign keyboard shortcuts (with built-in conflict detection against reserved POS keys), and decide whether the tender kicks open the cash drawer. CB POS protects your history: once a payment method has been used on a real sale, it can only be deactivated , never deleted or renamed out from under past reports.

## 14.3 Page 2 · Sales & Tax

Configure counter defaults — search mode, cashier maximum discount limit, loyalty earn/redeem ratios, and credit limit behavior — alongside Sri Lankan tax rules. If your business is VAT-registered, enable VAT here and enter your statutory rate (default 18% ). Turn on Item-level tax exemptions if you sell zero-rated or exempt essentials alongside taxable goods.

If your shop crosses the Social Security Contribution Levy (SSCL) threshold, tick SSCL Registered and pick your official turnover preset: Retail (50%) , Manufacturer (85%) , Distributor (25%) , or Custom (default rate 2.5% ). Remember: CB POS models SSCL as a business cost inside your Profit & Loss and tax reports rather than adding it as an extra charge on top of the customer’s bill.

## 14.4 Page 5 · Receipt Designer (Live Preview)

Design receipts customers are proud to keep — and watch every tweak appear instantly in the live 58mm or 80mm preview on the right. Upload a clean monochrome shop logo, write warm header and footer messages, merge duplicate lines, print invoice barcodes, show VAT/SSCL breakdowns, add a WhatsApp or website QR code, and choose whether warranty cards print automatically, on prompt, or only on demand.

Because Sinhala and Tamil characters naturally sit taller and wider than Latin letters, CB POS gives you dedicated receipt font presets: Clear (Noto Sans) for balanced readability on 58mm and 80mm rolls, Compact (Yaldevi) for narrower Sinhala spacing that fits up to 26% more text per line, and Windows Nirmala UI (shown only on Windows PCs where it is installed).

## 14.5 Page 4 · Hardware (Printers, Drawer & Scales)

Connect your thermal receipt printer using the method that fits your counter: Windows / System Spooler (easiest with vendor drivers), Network IP (Ethernet thermal printers), or Direct USB . Assign a separate A4 Printer for statutory VAT Tax Invoices and reports, pick 80mm or 58mm paper width, set auto-print and copy counts (1–5), and hit Refresh Printer List if you plugged a USB cable in after opening CB POS.

Under Cut & Drawer , configure partial or full auto-cut, extra feed lines, cash-only drawer popping, and drawer kick pin ( Pin 2 or Pin 5 ). Under Weighing Scale , enter your scale’s 2-digit barcode prefix and decimal format so supermarket deli/produce stickers scan straight into the cart with exact grams and prices. Run Test Print and test drawer kick before opening your doors.

## 14.6 Page 7 · Network (Standalone, LAN Sync & PostgreSQL)

Your database setup grows quietly with your shop. Start on Standalone (built-in local SQLite file, zero servers required). When you add a second or third checkout desk, open the LAN Sync tab to turn your office computer into the Main PC (Hub) on default port 5555 and pair extra tills using a matching Shared Secret and unique Terminal IDs. Larger supermarkets with dedicated IT support can switch to PostgreSQL Network Mode (default port 5432 ) and copy existing shop history once using the guided Migration tab.

## 14.7 Page 9 · Data Safety (Backups, Restore & Export)

Four focused tabs protect years of business records: Backup (create, clean, delete, and set your one encrypted shop backup password), Restore (verify backup integrity and password before restoring, with an automatic pre-restore safety snapshot), Maintenance (inspect database size, run SQLite VACUUM optimization, and check integrity), and Export Data (save products, customers, or sales cleanly to Excel .xlsx or CSV).

## 14.8 Page 11 · Features & All 8 First-Run Shop Presets

Keep your screen uncluttered by turning on only the modules your shop actually runs today. All 9 implemented feature cards save immediately when flipped: Warranty & Repairs , Credit Book , Serial & IMEI Tracking , Cheque Payments , Power-Cut Autosave , Price Board , Purchase-Unit Conversion , Batches & Lot Tracking , and Expiry Date Tracking . On synced LAN Sync till terminals, these switches appear read-only with a clear banner so feature rules always stay controlled from the Main PC.

## The 8 First-Run Shop Presets

During the very first launch, picking your shop type automatically seeds sensible units, trilingual starter categories, and preset modules — and you can adjust the 9 toggleable flags anytime afterward:

Shop Preset / Starter Units / Key Features Switched On by Default

Grocery / Mini-Mart / pcs , kg , g , pk / Batches, Weight Scale, Price Board, Credit Book, Unit Conversion, Power-Cut Autosave

Pharmacy / pcs , tab , cap , btl / Expiry Dates, Batches, Credit Book, Cheques, Unit Conversion, Power-Cut Autosave

Hardware Store / pcs , ft , m , kg , roll / Weight Scale, Price Board, Credit Book, Cheques, Quotations, Unit Conversion, Power-Cut Autosave

Phone & Electronics / pcs / Warranty, Serial/IMEI Tracking, Credit Book, Cheques, Quotations, Power-Cut Autosave

Clothing & Textiles / pcs / Variants, Power-Cut Autosave (with Men’s, Women’s, Kids’, and Accessories categories)

Bookshop / Stationery / pcs / Credit Book, Cheques, Quotations, Power-Cut Autosave

Bakery & Pastry / pcs , kg / Expiry Dates, Weight Scale, Price Board, Quotations, Power-Cut Autosave

Other / Custom / pcs / Clean blank slate with Power-Cut Autosave switched on

## 14.9 Page 10 · Admin Tools (Diagnostics & Local Logs)

When something looks unusual on a machine, Admin Tools gives owners and technicians safe, offline answers without hunting through hidden system folders. The top bar displays your installed CB POS version alongside a manual Check for Updates button (automatic startup update checks live under System → Updates ). Three tabs handle day-to-day troubleshooting:

- Database: Inspect the live database file path, SQLite version, per-table row counts, and run a background PRAGMA integrity_check without freezing the screen.

- Error Logs: Search, filter, export, or clear local application error logs. Logs stay strictly on your own computer — CB POS never uploads them anywhere.

- Hardware: Run deeper diagnostic tests against your receipt printer and cash drawer straight from one calm console.

For business audit history (voids, cash drawer moves, stock changes, and shift variances), see the four Audit reports in Chapter 12 and the permanent AuditLog described in Chapter 13. Scheduled daily email reports live under Shop Info → Email .

How this connects: Shop Info & Features → Sales & Tax → Documents (Terminal ID) → Hardware & Receipt Preview → System & Network → Payments, Data Safety & Admin Tools.', 'published', '113', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-network-and-backup-en', 'manual-network-and-backup', 'en', (SELECT id FROM docs_categories WHERE slug='backup-restore'), 'network-and-backup', 'Growing Your Shop: Multi-Terminal Sync & Bulletproof Backups', 'Two milestones define a growing Sri Lankan retail shop: opening a second checkout counter so customers stop waiting, and building a calm backup habit that survives power cuts, spil', 'Two milestones define a growing Sri Lankan retail shop: opening a second checkout counter so customers stop waiting, and building a calm backup habit that survives power cuts, spilled tea, or stolen hardware. Here is the plain-English playbook for both.

## 15.1 Choosing Your Setup: Standalone vs LAN Sync vs PostgreSQL

Decision Point / Standalone (1 PC) / LAN Sync (Recommended 2–5 Tills) / PostgreSQL Network Mode

Best Fit / Single-counter shop or kiosk / 2–5 counters on one shop router or switch / Supermarkets or 5+ tills with IT support

Where Data Lives / Local SQLite ( cbpos.db ) / Local SQLite on every PC, auto-synced / One central PostgreSQL server (port 5432 )

If Router or Wi-Fi Drops / Unaffected (100% offline) / Keeps ringing up sales. Syncs automatically once the LAN returns / Tills pause until server connection returns

Editing Products & Features / Full editing / Edit on Main PC (Hub) ; Tills are read-only for catalog safety / Any permitted Admin or Manager PC

Setup Effort & Port / Zero — default out of the box / About 5 minutes · default port 5555 + Shared Secret / Install PostgreSQL · port 5432 + 1-time Migration tab

## Setting Up LAN Sync (Port 5555 )

- On your main computer, open Settings → Network → LAN Sync . Choose Main PC (Hub) , note its local IP address and port (default 5555 ), and set a strong Shared Secret .

- On each extra till, select Terminal (Connect to Main) , assign a unique Terminal ID (for example, TILL-2 — 2 to 16 uppercase letters, digits, or dashes), enter IP:5555 , and paste the exact same Shared Secret.

- Click Test Sync Connection , press Save All , and restart both computers.

- Allow port 5555 through Windows Firewall on your Private shop network if prompted.

- Replaced a till PC? Click Release ID… inside the Main PC’s Registered Terminals list. Replaced the Main PC? Use Forget Trusted Main PC on the till to pair cleanly with the new hub.

## Switching to PostgreSQL (Port 5432 )

- Install PostgreSQL on your dedicated main server PC and create an empty database and login user.

- Open Settings → Network → Server . Enter the server Host IP, Port ( 5432 ), Database Name, Username, and Password, then click Test Connection .

- Open the Migration tab and run Upload Local Data to Server once to copy products, customers, stock, and sales history safely.

- Switch the Mode tab to Network , click Save All , and restart CB POS. Point every additional register to that same server address.

Keep Terminal IDs Unique Across Every Till: Whether you run LAN Sync or PostgreSQL, give each counter its own Terminal ID (such as MAIN , TILL-2 , TILL-3 ). Because the Documents and Network pages stay synchronized automatically, unique IDs keep both standard receipts and statutory VAT Tax Invoice serials strictly collision-free.

## 15.2 The Encrypted 3-2-1 Backup Playbook

Follow the classic 3-2-1 rule — three copies of your data, on two different types of storage, with one copy kept away from the shop building. CB POS makes this nearly effortless:

- Set One Shop Backup Password: In Settings → Data Safety → Backup , choose a strong, memorable shop password. That single password encrypts manual backups , auto-backups when closing CB POS , and the automatic safety snapshot created before every restore . Write it down and keep it in a locked safe — nobody, not even CeyByte, can unlock an encrypted backup without it.

- Keep Auto-Backup on Close Enabled: Under Settings → System → Backup , leave Auto-Backup on Close ticked and keep 14–30 snapshots . If you point the backup folder to a Google Drive or OneDrive synced folder, your off-site copy happens automatically every evening.

- Take a Weekly Pen-Drive Copy Home: Every Sunday night, click Create Backup Now and copy the latest encrypted file onto a labeled USB drive kept at home — not taped beside the till.

- Verify Before You Restore: Setting up a replacement PC? Install CB POS, open Settings → Data Safety → Restore , browse to your backup file, and click Verify Backup first to confirm both file integrity and password. Only then click Restore Backup . CB POS saves a safety copy of whatever is currently on disk before overwriting anything.

- Run Monthly Maintenance: Once a month, open the Maintenance tab, check database size, run Integrity Check (confirms zero disk corruption), and click Optimize (VACUUM) so searches stay snappy year after year.

Power-Cut Peace of Mind: Leave Power-Cut Autosave switched on in Settings → Features (enabled by default in all 8 shop presets). If electricity drops while a cashier has 25 items in the cart, restart the computer and open CB POS — the unfinished bill sits right where you left it. Pairing your Main PC with a modest 650VA–1000VA UPS protects hardware and keeps billing smooth through short brownouts.

## 15.3 Daily Closing Checklist

Print and tape this five-minute rhythm beside the counter so every cashier finishes the evening calmly:

- Confirm no held/suspended bills remain forgotten unless meant for tomorrow’s pickup.

- Record any remaining petty cash receipts (tea, bags, courier) as Cash Out entries with clear reasons.

- Count physical notes and coins carefully, enter the actual drawer cash, and close the shift to print the Z-Read .

- Confirm your nightly Daily Sales Summary email arrived (or scan the Shift Variance report for shortages).

- Close CB POS normally so Auto-Backup on Close saves today’s encrypted snapshot before turning off the PC. On Sundays, copy the newest backup file to your off-site USB drive.

How this connects: Settings → Network → Documents (Terminal ID) → System (Auto-Backup) → Data Safety (Encrypted Restore & Maintenance).', 'published', '114', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-workflows-en', 'manual-workflows', 'en', (SELECT id FROM docs_categories WHERE slug='cashiering'), 'workflows', 'Four Complete Workflows from Opening to Month-End', 'Every sale, purchase, warranty claim, and credit payment inside CB POS runs inside one safe database transaction — meaning no half-finished records, automatic StockMovement rows, l', 'Every sale, purchase, warranty claim, and credit payment inside CB POS runs inside one safe database transaction — meaning no half-finished records, automatic StockMovement rows, ledger-backed balances, and instant updates across all 23 reports. Here are four complete stories showing how the whole system connects.

Workflow 01 · Every Shop · Daily Rhythm

## Morning Opening to Night Z-Read

The Flow: PIN Login → Open Shift (Float) → Checkout & Petty Cash → Mid-Day X-Read → Blind Count & Z-Read → Auto-Report & Encrypted Backup.

- 8:00 AM — Open the Shift: The cashier signs in with their unique PIN, counts the starting coin-and-note float (for example, Rs. 10,000.00 ), and opens the shift.

- All Day — Fast Billing & Honest Petty Cash: Ring up cash, card, QR, and split tenders smoothly ( F5 / F10 , or instant cash with F12 ). When you need Rs. 450.00 for shop tea or shopping bags, record a Cash Out entry with a clear reason — never simply pull notes from the drawer.

- 2:00 PM — Mid-Day Check: Open Shift Management and print an X-Read to check expected drawer cash without closing the shift.

- 8:30 PM — Close & Reconcile: Count the physical cash, enter the actual amount, and click End Shift . CB POS calculates the exact variance, prints the Z-Read , and writes any shortage or overage straight into the Shift Variance Report .

- 9:00 PM — Close Up Calmly: CB POS sends the automatic Daily Sales Summary email to the owner’s inbox and writes an encrypted snapshot on exit.

Workflow 02 · Purchasing · Margin Accuracy

## Supplier PO → GRN → AVCO Cost → Stock & Payables

The Flow: Low Stock Alert → Purchase Order (PO) → Receive Goods (GRN) → AVCO Recalculation → StockMovement & Payable Ledger → Pay Supplier.

- Spot Shortages Before Shelves Empty: Open the Low Stock Alert report to review items below their reorder point, grouped neatly by preferred supplier.

- Issue a Purchase Order: Create a PO for your distributor. With Unit Conversion enabled, order in bulk cartons (for example, 5 boxes × 24 pcs = 120 base pieces) without manual math.

- Receive the Delivery (GRN): When the lorry arrives, convert the PO into a GRN . Enter exact delivered quantities, the supplier’s invoice number, batch/expiry dates (if enabled), and any Input VAT for your monthly tax report.

- Automatic Behind-the-Scenes Accounting: Saving the GRN updates stock quantities, writes StockMovement rows, recalculates your weighted Average Cost (AVCO) so future Profit & Loss margins stay honest, and adds the unpaid bill to your Supplier Payables ledger.

- Settle the Distributor: Pay by cash, bank transfer, or post-dated cheque. The supplier statement balance drops immediately and the outflow appears in the Cash Flow Report .

Workflow 03 · Electronics & Appliances · Post-Sale Trust

## Serial & Warranty Sale → Claim → Supplier RMA

The Flow: Sale with Serial/IMEI → Auto-Registered Warranty → F9 Counter Lookup → Claim Intake → Supplier Dispatch (RMA) → Outcome & Collection.

- Capture at Checkout: Scan a phone, blender, or power drill. Because Serial & IMEI Tracking and Warranty are enabled, CB POS prompts for the serial number, attaches the Manufacturer Warranty policy (plus any paid Extended Plan), snapshots the exact terms and exclusions, and prints the warranty card.

- Five Months Later — Instant Lookup: A customer returns with a faulty charging port and a faded thermal slip. Press F9 , scan the serial on the box, and verify active coverage in two seconds.

- Intake & Supplier Dispatch: Log a claim on the Warranty Claims Board , hand the customer a printed intake slip, inspect the unit, and mark it Send to Supplier with the distributor’s reference number.

- Chase Slow Agents & Close Cleanly: Check the Overdue at Supplier (> 14 days) filter every week so no repair sits forgotten. When the unit returns repaired or credited, record supplier credit or repair cost, mark Resolved (or swap cleanly from stock), and mark Collected on pickup. Review Claims by Product / Supplier monthly before reordering unreliable models.

Workflow 04 · Wholesale & Credit Book · Cash Control

## Credit Customer → Monthly Statement → Receive Payment

The Flow: Credit Limit → Credit Sale (+ VAT Tax Invoice) → Overdue Report → Monthly Account Statement → Receive Payment.

- Set Clear Terms Up Front: Create a customer profile for a trusted hotel, contractor, or regular household with a sensible Credit Limit (for example, Rs. 150,000.00 ) and a verified 9-digit TIN if they request statutory VAT Tax Invoices.

- Sell on Account Safely: Select the customer ( F2 ) during checkout and complete the bill with the Credit tender. CB POS writes a ledger entry automatically and blocks any sale that exceeds the limit unless a manager approves an override.

- Follow Up With Clarity: At month-end, review the Overdue Customers report to see days overdue and last payment date, then print or export the customer’s clean Account Statement .

- Record Payments & Restore Credit: When the buyer settles Rs. 80,000.00 by cheque or bank transfer, click Receive Payment . Their outstanding balance drops immediately, available credit resets, and the receipt updates both the Cash Flow and Payment Method Summary reports.

One connected ledger: Every workflow above writes atomic stock, cash, credit, tax, and audit records automatically — so the 23 reports in Chapter 12 stay accurate without double entry.', 'published', '115', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-troubleshooting-en', 'manual-troubleshooting', 'en', (SELECT id FROM docs_categories WHERE slug='troubleshooting'), 'troubleshooting', 'Keyboard Shortcuts, Troubleshooting & Our Privacy Promise', 'Print this chapter for your cash counter. Inside, you will find every live keyboard shortcut from the Sales screen, plain-English fixes for the seven most common real-world issues,', 'Print this chapter for your cash counter. Inside, you will find every live keyboard shortcut from the Sales screen, plain-English fixes for the seven most common real-world issues, the About & Help dialog, and our transparent open-source, zero-telemetry guarantee.

## 17.1 Complete Keyboard Shortcuts Table

Press F1 anytime on the Sales screen to display this exact list inside CB POS.

Shortcut / Sales Action

F1 / Open Keyboard Shortcuts help screen

F2 / Select customer

F3 / Advanced product search

F4 / Change selected line quantity

F5 / Process payment (all methods)

F6 / Hold / Suspend current bill

F7 / Recall suspended bill

F8 / Open cash drawer

F9 / Warranty check & lookup

F10 / Process payment (alternate key)

F11 / Price Board (daily prices)*

F12 / Quick close (instant cash sale)

Shift + F1 / About & Help dialog (Settings header)

Shortcut / Cart & Editing Action

Ctrl + B / Apply bill-level discount

Ctrl + L / Apply line-level discount

Ctrl + P / Override selected line price

Ctrl + Backspace / Remove selected cart line

Ctrl + N / Add note to selected line

Ctrl + D / Open cash drawer

Ctrl + Z / Undo remove cart item

Ctrl + Alt + C / Open built-in calculator

PgUp / Jump to first cart item

PgDn / Jump to last cart item

↑ / ↓ / Navigate cart items

Enter / Add product from search

Delete / Void current bill

Esc / Close dialog / Cancel

* F11 appears inside the F1 overlay only when the Price Board feature is switched on and you are working on a writable terminal (Standalone or Main PC).

## 17.2 Practical Troubleshooting Guide

What Happened / Most Likely Cause / Quick Plain-English Fix

Windows SmartScreen says “Windows protected your PC” / Fresh open-source desktop installer without a paid commercial certificate yet. / Confirm you downloaded strictly from official github.com/ceybyte/cbpos-releases or ceybyte.com . Click More info → Run anyway once. Updates never erase shop data.

Thermal printer is silent / drawer will not pop / Loose USB cable, empty paper roll, paused Windows queue, or wrong printer/pin selected. / Check power light and paper roll. Open Settings → Hardware → Printers , click Refresh Printer List , pick your printer, and press Test Print . For a stuck cash drawer, switch Drawer pin between Pin 2 and Pin 5 under Cut & Drawer .

Barcode scanner does not add items (or types odd characters) / Scanner is not in USB HID keyboard mode or is missing the Enter (CR/LF) suffix. / Scan any product into Notepad first — it should type digits followed by a new line. If not, scan the “Add CR/LF (Enter) Suffix” barcode in your scanner booklet. Then confirm Instant Barcode Scan is on in Settings → System → POS Behavior .

Cashier or Admin forgot PIN / Misplaced PIN, or temporary lockout after repeated wrong guesses. / Wait out the lockout timer if triggered. Another active Admin opens Management → Users & Roles , edits the staff account, and saves a fresh unique PIN. Keep two trusted Admin accounts at all times.

“Stale Shift” warning (> 24 hours open) / Yesterday’s cashier closed the computer without ending their shift. / In Shift Management, click Force Close… (Manager or Admin permission required). Enter counted drawer cash — or choose unknown if unsure — and open a fresh shift for today.

LAN Sync shows offline or unauthorized / Main PC IP changed, Windows Firewall blocked port 5555 , or Shared Secret mismatch. / Keep billing — local SQLite keeps working offline. Check that the Main PC is on, verify its IP inside Settings → Network → LAN Sync , allow port 5555 on your Private network firewall, confirm identical Shared Secrets, and click Test Sync Connection .

Gmail SMTP email fails (“535” / Auth error) / Using a regular Gmail login password instead of a 16-character Google App Password. / Visit myaccount.google.com → Security , enable 2-Step Verification , create an App Password named “CB POS”, click Use Gmail in Settings → Shop Info → Email , and paste the 16 characters with no spaces.

## 17.3 About & Help, GNU GPLv3 License & Zero-Telemetry Guarantee

## About & Help Dialog

Open Help & About from the sidebar or Settings header ( Shift + F1 ) anytime to verify your exact CB POS version, open this User Guide, check for updates, report a bug, suggest an improvement, or read the full LICENSE , PRIVACY.md , and THIRD_PARTY_NOTICES.txt right inside the app.

## Open-Source Freedom (GNU GPLv3)

CB POS is free software licensed under the GNU General Public License v3.0 (GPLv3) . You are free to install it, run it across every counter in your shop, inspect the source code, and keep owning 100% of your sales, stock, and tax history — never locked behind monthly SaaS subscriptions or proprietary file formats.

## Zero-Telemetry Privacy Guarantee

CB POS contains zero telemetry — no Google Analytics, no Mixpanel or PostHog, no Sentry or Crashlytics beacons, and no advertising IDs. Network traffic occurs only along five user-controlled paths:

- Update checks: Optional HTTPS check to GitHub Releases (disable in Settings → System → Updates ). No shop data sent.

- SMTP Email: Connects directly from your PC to your mail server — never through CeyByte.

- LAN Sync: Stays strictly inside your shop’s private local network (default port 5555 ).

- Optional PostgreSQL: Connects only to the database server you configure.

- External links: Opens in your web browser with zero prefilled shop data.

Where your local shop data lives:

Windows: %LOCALAPPDATA%\CB POS

macOS: ~/Library/Application Support/CB POS

Linux: ~/.local/share/cbpos

## Colophon

CB POS v1.5.0 — Editorial Retail Playbook

Written for Sri Lankan shopkeepers, cashiers, storekeepers, and accountants who deserve calm, trustworthy tools.

Publisher & Maintainer

Ceylon Byte (Pvt) Ltd (CeyByte)

Website: ceybyte.com

Releases & Source: github.com/ceybyte/cbpos-releases

Privacy Inquiries: privacy@ceybyte.com

Edition & Localization

Edition: v1.5.0 (English Edition)

Prepared for Sinhala (සිංහල) & Tamil (தமிழ்) localization

License: GNU GPLv3 · Offline-First · Zero Telemetry', 'published', '116', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-setup-wizard-si', 'manual-setup-wizard', 'si', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'setup-wizard', 'පළමු වරට ඇරීම, සැකසුම් විශාරද සහ ලොග් වීම', 'CB POS සෙට් කරගන්න අන්තර්ජාල සම්බන්ධතාවයක්, cloud මාසික ගාස්තුවක්, නැත්නම් කාර්මිකයෙක් ගෙන්නගන්න ඕන නැහැ. පළවෙනි පාරට ඇප් එක ඇරියාම, පියවර හතරක සරල CB POS සැකසුම් විශාරද (Setup Wiz', 'CB POS සෙට් කරගන්න අන්තර්ජාල සම්බන්ධතාවයක්, cloud මාසික ගාස්තුවක්, නැත්නම් කාර්මිකයෙක් ගෙන්නගන්න ඕන නැහැ. පළවෙනි පාරට ඇප් එක ඇරියාම, පියවර හතරක සරල CB POS සැකසුම් විශාරද (Setup Wizard) එකකින් ඔයාගේ කඩේ විස්තර, ව්‍යාපාරයට ගැළපෙන පෙරනිමි සැකසුම්, ප්‍රින්ටරය, සහ පෞද්ගලික Admin PIN එක සකස් කරලා දෙනවා.

මුල්ම install එකේදී එන Windows SmartScreen පණිවිඩය: CB POS කියන්නේ Ceylon Byte ආයතනයෙන් කෙලින්ම නොමිලේ දෙන ප්‍රජා සංස්කරණයක් නිසා, මුල්ම වතාවට installer එක රන් කරනකොට Windows Defender SmartScreen එකෙන් “Windows protected your PC” කියලා පෙන්වන්න පුළුවන්. ඔයා installer එක ගත්තේ නිල CeyByte වෙබ් පිටුවෙන්ද කියලා තහවුරු කරගෙන, More info ඔබලා ඊළඟට Run anyway ක්ලික් කරන්න.

## පියවර 4 සැකසුම් විශාරද (Setup Wizard)

## පියවරෙන් පියවර බලමු

- පියවර 1/4 — කඩයේ තොරතුරු: සාප්පුවේ නම * (අනිවාර්යයි), ලිපිනය , දුරකථන අංකය, සහ තියෙනවා නම් VAT අංකය දාන්න. මේ විස්තර හැම රිසිට්පතකම සහ ඉන්වොයිසයකම උඩින් ප්‍රින්ට් වෙනවා. ඊළඟ ඔබන්න.

- පියවර 2/4 — කඩයේ වර්ගය: ඔයාගේ කඩේට ළඟම වර්ගය තෝරන්න: සිල්ලර කඩ, ෆාමසි, හාඩ්වෙයාර්, රෙදිපිළි, දුරකථන/ඉලෙක්ට්‍රොනික්, පොත්හල, බේකරි, හෝ වෙනත්. CB POS ඉබේම ප්‍රයෝජනවත් විශේෂාංග ඔන් කරනවා — උදාහරණයක් විදිහට ෆාමසියකට කාණ්ඩ ඉකුත්වීම, ඉලෙක්ට්‍රොනික් කඩයකට වගකීම් ලුහුබැඳීම. මේක පස්සේ ඕනම වෙලාවක සැකසුම් වලින් වෙනස් කරගන්න පුළුවන්.

- පියවර 3/4 — උපකරණ සැකසුම: රිසිට්පත් මුද්‍රණ යන්ත්‍රය (Windows ප්‍රින්ටරය, IP එකෙන් නෙට්වර්ක් ප්‍රින්ටරය, හෝ VID:PID පාවිච්චි කරලා USB කෙලින්ම), ඉන්වොයිස් වලට අවශ්‍ය නම් A4 මුද්‍රණ යන්ත්‍රය , සහ කඩදාසි පළල ( 80mm හෝ 58mm ) තෝරන්න. ප්‍රින්ටරය තාම පෙට්ටිය ඇතුළේ නම් නැත — පසුව සකසන්න තියලා සෙටප් එක ඉවර කරන්න.

- පියවර 4/4 — ආරක්ෂාව: ඔයාගේ පරිපාලක PIN * එක (ඉලක්කම් විතරයි, ඉලක්කම් 4 ඉඳන් 6 දක්වා) හදාගෙන, PIN තහවුරු කරන්න * කොටුවේ ආයෙත් ඒකම දාලා අවසන් කරන්න ඔබන්න.

## මුල් දවසේ ඉක්මන් චෙක්ලිස්ට් එක

- ඔයාගේ බිල් පොතේ හෝ ලියාපදිංචියේ තියෙන විදිහටම හරි කඩේ නම දැම්මද බලන්න.

- පාරිභෝගිකයන්ට රිසිට් එක බලලා කතා කරන්න පුළුවන් වෙන්න ප්‍රදේශ කේතයත් එක්ක දුරකථන අංකය දාන්න.

- කඩේ VAT ලියාපදිංචි නම් විතරක් VAT අංකය දාන්න.

- රිසිට් රෝලේ පළල තහවුරු කරගන්න: 80mm (සාමාන්‍ය පළල) හෝ 58mm (පොඩි රෝල).

- Admin PIN එක මතක තියාගෙන ආරක්ෂිත තැනක ලියලා තියන්න — කවදාවත් මොනිටරේ අලවන්න එපා.

පෙරනිමි මුරපද ආරක්ෂක පරීක්ෂාව: කවදාහරි අලුත් දත්ත සමුදායක් wizard එකෙන් පිටත හැදුණොත්, CB POS එකෙන් පෙරනිමි Admin ගිණුමක් (username admin , PIN 1234 ) හැදෙනවා. කවදාවත් 1234 තියාගෙන සැබෑ කඩයක් දුවන්න එපා. ඉක්මනට Admin PIN එක වෙනස් කරලා, 13 වෙනි පරිච්ඡේදයේ විදිහට හැම කැෂියර්ටම තමන්ගේම වෙනම PIN එකක් හදලා දෙන්න.

## හැමදාම උදේට ලොග් වෙන හැටි

- ත්‍රිභාෂා පිළිගැනීම: Welcome / ආයුබෝවන් / வணக்கம் කියලා පෙන්වන නිසා හැම කාර්ය මණ්ඩල සාමාජිකයෙක්ටම මුල් තත්පරේ ඉඳන්ම හුරුපුරුදු ගතියක් දැනෙනවා.

- PIN ඇතුළත් කරන කොටුව: කීබෝඩ් එකෙන් ඔයාගේ ඉලක්කම් 4–6 PIN එක ගහලා Enter ඔබන්න. හැම PIN එකක්ම අයිති එක්කෙනෙක්ට විතරයි — ඒ නිසා ලැයිස්තුවකින් username තෝරන්න ඕන නැහැ.

- තිරයේ අංක පුවරුව (Numpad): Touchscreen වලට හරිම ලේසියි. 0–9 ඉලක්කම් තට්ටු කරන්න, C එකෙන් මකන්න, Enter ඔබලා ඇතුළු වෙන්න.

- ලොක් වීම සහ රඳවාගත් බිල් ආරක්ෂාව: දිගටම වැරදි PIN ගැහුවොත්, කවුන්ටරය ටික වෙලාවකට ලොක් වෙන්න කලින් තව කී පාරක් ට්‍රයි කරන්න පුළුවන්ද කියලා ගණන් කරලා පෙන්වනවා. කරත්තේ බඩු තියෙද්දී ඔයා ලොග් අවුට් වුණොත්, CB POS ඒක ඉබේම රඳවගෙන F7 වලින් ආපහු ගන්න පුළුවන් බිල් අංකය පෙන්වනවා.

මහරගම සාමාන්‍ය සඳුදා උදෑසනක්: ඔයා උදේ 7:45ට ඇවිත් PC එක ඔන් කරලා, ඔයාගේ ඉලක්කම් 4 Admin PIN එක ගහලා ඊයේ වැසීමේ ගණන් ටික බලනවා. උදේ 8:00ට කැෂියර් එයාගේම PIN එකෙන් ලොග් වෙනවා. දවල් 1:00ට කෑම වෙලාවට තව කෙනෙක් මාරු වෙද්දී පුරුදු පාරිභෝගිකයෙක් තාම බඩු තෝරමින් හිටියත්, ලොග් අවුට් වෙනකොටම ඒ විවෘත කරත්තය රඳවාගත් බිලක් විදිහට සුරැකෙනවා — එකම අයිතමයක්වත් නැති වෙන්නේ නැහැ.

වෙන වෙනම PIN තියාගන්න එක වැදගත් ඇයි? මුල් සතියේ හැමෝම එකම Admin PIN එක පාවිච්චි කරන එක ලේසියි වගේ පෙනෙයි — හැබැයි කවදාහරි ලාච්චුවේ සල්ලි අඩු වුණොත් හෝ අමුතු වට්ටමක් දාලා තිබුණොත් තමයි ප්‍රශ්නේ තේරෙන්නේ. 13 වෙනි පරිච්ඡේදයේදී වෙනම PIN හදන්න යන්නේ විනාඩි දෙකයි. එතකොට හැම බිලකම, අවලංගු කිරීමකම, සහ මුදල් ගැනීමකම ඇත්තටම ඒක කරපු කෙනාගේ නම සටහන් වෙනවා.

සම්බන්ධ වෙන්නේ: කඩේ විස්තර ප්‍රින්ට් වෙන්නේ රිසිට්පත් සහ VAT ඉන්වොයිස් (පරි. 11) වල · ප්‍රින්ටර් පාවිච්චි වෙන්නේ POS බිල් දැමීම (පරි. 3) සහ ලේබල් මුද්‍රණය (පරි. 5) වලට · වෙනම PIN හදන්නේ පරිශීලකයින් සහ භූමිකා (පරි. 13) වලින්.', 'published', '100', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-dashboard-si', 'manual-dashboard', 'si', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'dashboard', 'මඟ හොයාගැනීම සහ දෛනික උපකරණ පුවරුව', '“හවස කැල්කියුලේටරයක් අරන් වාඩි වෙනවට වඩා, උදේ උපකරණ පුවරුව දිහා විනාඩි පහක් බැලුවාම ගොඩක් දේවල් පේනවා.”', '“හවස කැල්කියුලේටරයක් අරන් වාඩි වෙනවට වඩා, උදේ උපකරණ පුවරුව දිහා විනාඩි පහක් බැලුවාම ගොඩක් දේවල් පේනවා.”

CB POS වල හැම මෙවලමක්ම තියෙන්නේ වම් පැත්තේ එකම නිස්කලංක පැති තීරුව (sidebar) ඇතුළේ — හැංගුණු මෙනු හෝ කලබලකාරී බොත්තම් පේළි නැහැ. උඩින් සිහින් ස්ථිර තීරුවක සජීවී ඔරලෝසුව, කෙලින්ම කවුන්ටරයට යන POS / විකුණුම් බොත්තම, උදව් සහ විස්තර ( Shift+F1 ), සහ ලොග් අවුට් තියෙනවා. ඔයාගේ මුල් තිරය වෙන උපකරණ පුවරුව (Dashboard), ඉවර වුණු රිසිට්පත් පැහැදිලි විකුණුම් රටා, බදු ගණන්, සහ කල්තියා අනතුරු අඟවන කාඩ් බවට ඉබේම හරවනවා.

- වම් පැති තීරුව (Navigation Sidebar): ඔයාගේ ප්‍රධාන අංශ අතර ලේසියෙන් මාරු වෙන්න පුළුවන් — උපකරණ පුවරුව, තොග කළමනාකරණය, මිලදී ගැනීම්, පාරිභෝගිකයන්, වාර්තා, ලේඛන, පරිශීලකයින්, මිල ලැයිස්තු, ප්‍රවර්ධන, තොග පාලනය, සහ වගකීම් සහ අලුත්වැඩියා. ලැප්ටොප් තිරයක වගු පළලට බලන්න ඕන වුණාම පැති තීරුව හකුලන්න බොත්තම ඔබන්න.

- උඩ තීරුව සහ ඉක්මන් උදව්: සජීවී දිනය සහ වේලාව එක්ක කෙලින්ම කවුන්ටරයට යන්න POS / විකුණුම් බොත්තම තියෙනවා. ඕනම තිරයකදී Shift+F1 ඔබලා උදව් සහ විස්තර අරින්න (වර්ෂන් අංකය, බලපත්‍ර විස්තර, සහ මාර්ගෝපදේශ සබැඳි බලන්න; සාමාන්‍ය F1 එකෙන් POS ඇතුළේ කෙටිමං යතුරු පෙන්වනවා).

- මාසික විකුණුම් ප්‍රස්ථාරය: අවුරුද්දේ මාතෘකාව ළඟ තියෙන වම්/දකුණු ඊතල වලින් මේ අවුරුද්ද ගිය අවුරුද්ද එක්ක සංසන්දනය කරන්න. ළඟින්ම මුළු විකුණුම් සහ වැඩිම විකුණුම් වුන මාසය පේනවා.

- කාලීන වාර්තා දින පරාසය: කැමති ආරම්භක සහ අවසන් දිනයක් තෝරලා, අනිත් කවුන්ටර වලින් අලුතින් වැටුණු බිල් ගන්න රිෆ්‍රෙෂ් ඔබන්න.

- KPI සාරාංශ පේළිය සහ පැයෙන් පැය විකුණුම්: සාමාන්‍ය ඇණවුම් වටිනාකම , විකුණපු අයිතම , වෙනස් පාරිභෝගිකයෝ , ගනුදෙනු , ශුද්ධ ආදායම , එකතු කරපු VAT , සහ SSCL බැඳීම පෙන්වනවා. පැයෙන් පැය විකුණුම් ප්‍රස්ථාරයෙන් ඔයාගේ කඩේ ඇත්තටම කලබල පැය මොනවද කියලා හරියටම පේනවා.

- ප්‍රමුඛ ශ්‍රේණිගත කිරීම් සහ අනතුරු ඇඟවීම් කාඩ්: තෝරපු කාලයට ප්‍රමුඛ භාණ්ඩ , වැඩිම විකුණුම් කාණ්ඩ , සහ වැඩිම මිලදී ගත් පාරිභෝගිකයෝ පෙළගස්වලා තියෙනවා. ඊට යාබදව ළඟදීම ඉකුත් වේ ( කාණ්ඩ බලන්න ඔබලා කෙලින්ම 6 වෙනි පරිච්ඡේදයට යන්න) සහ වගකීම් හිමිකම් ( විවෘත හිමිකම් , භාරදීමට සූදානම් , සහ සැපයුම්කරු ළඟ (දින 14ට වැඩි) ) කාඩ් දෙක තියෙනවා.

## උදේ තත්පර 60ක කියවීමේ පුරුද්ද

- ළඟදීම ඉකුත් වේ කාඩ් එක දිහා බලලා බෙහෙත්, කෑම පැකට් හෝ කිරිපිටි ඉකුත් වෙන්න ළඟ නම් කාණ්ඩ බලන්න ඔබන්න.

- වගකීම් හිමිකම් බලන්න — භාරදීමට සූදානම් හෝ සැපයුම්කරු ළඟ දින 14කට වඩා තියෙන බඩු වලට ඉක්මන් කෝල් එකක් දෙන්න.

- කාලීන වාර්තා දිනය ඊයේට මාරු කරලා, ගනුදෙනු සහ ශුද්ධ ආදායම ඊයේ Z-වාර්තාවට ගැළපෙනවද තහවුරු කරගන්න.

- කවුන්ටරය අරින්න උඩ තීරුවේ POS / විකුණුම් ඔබන්න.

## පැති තීරුවේ ටැබ් පේන්නේ කාටද?

පැති තීරුවේ අංශය / කැෂියර් / අයිතිකරු / කළමනාකරු

POS / විකුණුම් / හැමදාම පේනවා / හැමදාම පේනවා

තොග කළමනාකරණය සහ පාලනය / අවසර දුන්නොත් විතරයි / සම්පූර්ණ ප්‍රවේශය

වාර්තා සහ ලේඛන / සීමිතයි හෝ සැඟවිලා / සම්පූර්ණ ප්‍රවේශය + ලාභ ආන්තික

පරිශීලකයින් සහ සැකසුම් / සැඟවිලා / Admin (හෝ කළමනාකරු අනුමැතිය)

තිරය හිර නොවී වේගවත්ව තියෙන්නේ ඇයි? උපකරණ පුවරුවේ ගණන් ටික පසුබිමෙන් ලෝඩ් වෙන්නේ වින්ඩෝ එක හිර නොකරයි. අවුරුදු ගාණක රිසිට් තිබුණත්, ප්‍රස්ථාර රිෆ්‍රෙෂ් වෙන අතරෙම ඔයාට වෙන තිරයකට මාරු වෙන්න හෝ POS කවුන්ටරය අරින්න ක්ෂණිකව පුළුවන්.

සම්බන්ධ වෙන්නේ: සජීවී ගණන් එන්නේ POS බිල් දැමීම (පරි. 3) , කාණ්ඩ ඉකුත්වීම (පරි. 6) , සහ වගකීම් හිමිකම් (පරි. 10) වලින් · ප්‍රින්ට් කරන්න පුළුවන් ගැඹුරු සාරාංශ තියෙන්නේ වාර්තා නාමාවලියේ (පරි. 12) .', 'published', '101', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-checkout-si', 'manual-checkout', 'si', (SELECT id FROM docs_categories WHERE slug='cashiering'), 'checkout', 'කවුන්ටරයේ ප්‍රවීණයා — POS බිල් දැමීම', 'POS තිරය හදලා තියෙන්නේ කීබෝඩ් එකේ සහ බාර්කෝඩ් ස්කෑනරේ ස්ථාවර වේගයට — මවුස් එක අල්ලන්නෙවත් නැතුව මුළු බාස්කට් එකක්ම බිල් කරන්න පුළුවන්. බර අනුව විකුණන බඩු, කාණ්ඩ ඉකුත්වීම් තේරීම, අන', 'POS තිරය හදලා තියෙන්නේ කීබෝඩ් එකේ සහ බාර්කෝඩ් ස්කෑනරේ ස්ථාවර වේගයට — මවුස් එක අල්ලන්නෙවත් නැතුව මුළු බාස්කට් එකක්ම බිල් කරන්න පුළුවන්. බර අනුව විකුණන බඩු, කාණ්ඩ ඉකුත්වීම් තේරීම, අනුක්‍රමික අංක, කොටස් වශයෙන් ගෙවීම්, ලෝයල්ටි ලකුණු අඩු කිරීම්, සහ නිල VAT බදු ඉන්වොයිස් මේ ඔක්කොම මෙතනින් ලේසියෙන් වෙනවා. ඒ අතරේ හදිසි කරන්ට් කැපීමකදීවත් දත්ත නැති නොවෙන්න කරත්තය නිහඬව බැකප් වෙනවා.

- ඒකාබද්ධ සෙවුම් සහ ස්කෑන් තීරුව: ඕනම USB බාර්කෝඩ් ස්කෑනරයක් හෝ කීබෝඩ් එකක් එක්ක වැඩ කරනවා. සෙවුම් ක්‍රම සියල්ල , බාර්කෝඩ් , කේතය , හෝ නම අතර මාරු කරගන්න. ඕනම වෙලාවක F3 ඔබලා උසස් සෙවීම අරින්න.

- සජීවී කරත්තය සහ පේළි පාලනය: ඊතල යතුරු වලින් (හෝ PgUp / PgDn ) පේළි අතර යන්න. ප්‍රමාණය, ඒකක මිල, යොදපු වට්ටම්, පේළියේ බදු, සහ දුවන එකතුව පේනවා. ඉක්මන් වැඩ වලට ඕනම පේළියක right-click කරන්න.

- පාරිභෝගික සහ ලෝයල්ටි කොටස: පටන් ගන්නේ සාමාන්‍ය පාරිභෝගික විදිහට. පුරුදු පාරිභෝගිකයෙක් දාගන්න, එයාගේ තොග මිල ලැයිස්තුව ඉබේම යොදන්න, ලෝයල්ටි ලකුණු බලන්න, නැත්නම් ණය විකුණුමක් දාන්න + තෝරන්න ඔබන්න (නැත්නම් F2 ).

- ඇණවුම් සහ ගනුදෙනු පැනලය: පාරිභෝගික , සොයන්න , ප්‍රමාණය , තැන්පත් ( F6 ), නැවත ගන්න ( F7 ), ලාච්චුව ( F8 ), අවලංගු , ආපසු , සහ ගෙවීම ( F5 / F10 ) වලට එක ක්ලික් එකෙන් යන්න.

## ස්කෑන් කරන තැන ඉඳන් රිසිට් එක දක්වා බිලක් දාන හැටි

- ස්කෑන් කරන්න නැත්නම් සොයන්න: බඩුවක් ස්කෑන් කරන්න හරි නමේ අකුරු කිහිපයක් ටයිප් කරලා Enter ඔබන්න. කිරලා දෙන බඩු (පරිප්පු, සීනි, එළවළු වගේ) ඇහුවාම හරි බර ටයිප් කරන්න.

- විශේෂ අයිතම විමසීම්: කාණ්ඩ අනුව යන බඩු වලට (ෆාමසි බෙහෙත් වගේ) ඉකුත් දිනය සහ MRP එක්ක හරි කාණ්ඩය තෝරන්න අහනවා. අනුක්‍රමික බඩු වලට IMEI හෝ serial අංකය අහනවා. වයස් සීමා බඩු වලට ඉක්මන් තහවුරු කිරීමක් අහනවා.

- පේළි වේගයෙන් හදාගන්න: ප්‍රමාණය වෙනස් කරන්න F4 , අයිතමයට වට්ටමක් දාන්න Ctrl+L , බිල්පත් වට්ටමට Ctrl+B , මිල වෙනස් කරන්න Ctrl+P (ස්ථාවර MRP බඩු වලට ඉබේම අවහිරයි), සටහනක් දාන්න Ctrl+N , පේළියක් අයින් කරන්න Ctrl+Backspace , නැත්නම් වැරදිලා අයින් කළොත් ආපහු ගන්න Ctrl+Z .

- ගෙවීම ගන්න: ගෙවීමේ කවුළුව අරින්න F5 හෝ F10 ඔබන්න — නැත්නම් සැකසුම් වල ඔන් කරලා තියෙනවා නම් ඉක්මන් කෑෂ් ගෙවීමට F12 ඔබන්න.

## අත්‍යවශ්‍ය කවුන්ටර කෙටිමං ( F1 එකෙන් ඔක්කොම පේනවා)

යතුර / ක්‍රියාව

F1 / කවුන්ටරේ යතුරුපුවරු කෙටිමං තිරය අරින්න

F2 / පාරිභෝගිකයා තෝරන්න හෝ වෙනස් කරන්න

F3 / උසස් අයිතම සෙවීම

F4 / තේරූ පේළියේ ප්‍රමාණය වෙනස් කරන්න

F5 / F10 / ගෙවීමේ කවුළුව අරින්න

F6 / දැන් තියෙන බිල තැන්පත් කරන්න (Hold)

F7 / තැන්පත් කළ බිලක් ආපහු ගන්න (Recall)

F8 / මුදල් ලාච්චුව අරින්න

F9 / වගකීම් පරීක්ෂාව

F11 / දෛනික මිල පුවරුව (ඔන් කරලා තියෙනවා නම්)

F12 / ඉක්මන් කෑෂ් ගෙවීම (ගෙවීම ඇතුළේ: විකුණුම අවසන් කරන්න)

Ctrl+Alt+C / ඇතුළේ තියෙන ගණක යන්ත්‍රය අරින්න

## තැන්පත් බිල vs. කෝටේෂන් vs. ණය විකුණුම — මොකක්ද පාවිච්චි කරන්නේ?

කවුන්ටරේදී වෙන සිද්ධිය / මේක පාවිච්චි කරන්න / තොගෙන් අඩු වෙනවද? / ගෙවීම ගන්නවද? / පස්සේ කොහෙන්ද හොයාගන්නේ?

අනිත් අය බලන් ඉද්දී පාරිභෝගිකයා සීනි ගේන්න ආපහු ගියා / තැන්පත් බිල ( F6 ) / නැහැ — කරත්තය රඳවලා විතරයි / නැහැ / කවුන්ටරේදීම නැවත ගන්න ( F7 ) ඔබන්න

පාසලක්, ඔෆිස් එකක් හෝ කොන්ත්‍රාත්කරුවෙක් ලිඛිත මිල ගණනක් ඉල්ලුවා / කෝටේෂන් / Proforma / නැහැ — මිල ගණනක් විතරයි / නැහැ / ලේඛන බ්‍රව්සරය → කෙලින්ම විකුණුමකට හරවන්න (පරි. 11)

විශ්වාසවන්ත පුරුදු පාරිභෝගිකයෙක් අද බඩු අරන් මාසේ අන්තිමට ගෙවනවා / ණය විකුණුම / ඔව් — විකුණුම ඉවරයි / පාරිභෝගික ශේෂයට වැටෙනවා / පාරිභෝගිකයන් ණය ලෙජරය සහ ප්‍රින්ට් කළ හැකි ස්ටේට්මන්ට් එක (පරි. 8)

## කොටස් වශයෙන් ගෙවීම්, ලෝයල්ටි සහ බදු ඉන්වොයිස් ගැනීම

- ගෙවීම් ක්‍රමය සහ කොටස් ගෙවීම්: ක්‍රමයක් තෝරලා, මුදල දාලා ගෙවීම එකතු කරන්න (↵) ඔබන්න. Rs. 4,500ක බිලක් කාඩ් සහ මුදල් වලින් බෙදලා ගන්නවා නම්, මුලින් Rs. 2,000 කාඩ් දාන්න — CB POS ඒ වෙලාවෙම ඉතිරි: Rs. 2,500.00 කියලා පෙන්වනවා. වැරදිලා කාඩ් එකකින් හෝ ණය ගිණුමකින් වැඩියෙන් අය නොවෙන්න මුදල් නොවන ගෙවීම් ආරක්ෂිතව සීමා කරලා තියෙනවා.

- ලෝයල්ටි ලකුණු අඩු කිරීම: පාරිභෝගිකයෙක් දාලා, ලෝයල්ටි ඔන් කරලා තියෙනවා නම් ලකුණු භාවිතා කරන්න ඔබලා එයාගේ ලකුණු වටිනාකම කෙලින්ම බිල් එකෙන් අඩු කරන්න.

- VAT බදු ඉන්වොයිස් විකල්පය: VAT ලියාපදිංචි ව්‍යාපාරික ගැනුම්කරුවන්ට නිල VAT බදු ඉන්වොයිසයක් දෙන්න ටික් එක දාලා එයාලගේ නම, ලිපිනය සහ ඉලක්කම් 9 TIN එක දාන්න (11 වෙනි පරිච්ඡේදයේ සම්පූර්ණයෙන් තියෙනවා).

- අවසන් කරලා ප්‍රින්ට් කරන්න: ඉතිරි මුදල 0.00 වුණාම විකුණුම අවසන් කරන්න (F12) ඔබන්න. දිය යුතු ඉතිරි මුදල පැහැදිලිව පේනවා, රිසිට් එක ප්‍රින්ට් වෙනවා, මුදල් ලාච්චුව ඇරෙනවා. ප්‍රින්ටරේ පොඩි ප්‍රශ්නයක් ආවත් සුරැකුණු විකුණුම කවදාවත් නැති වෙන්නේ නැහැ.

## අවලංගු කිරීම (Void) vs. ආපසු ගෙවීම (Refund) — වැරදි පිළිවෙළට හදන්න

අවලංගු (Void) පාවිච්චි කරන්නේ ගෙවන්න කලින් දැන් විවෘත කරත්තය අවලංගු කරන්න විතරයි (නැත්නම් ඉන්වොයිස් නොවුණු වැරැද්දකට කළමනාකරු අනුමැතිය එක්ක, හැමදාම හේතුවක් සටහන් කරලා). පාරිභෝගිකයා ගෙවලා රිසිට් එකත් අරන් ගියාට පස්සේ, තොග ගණන්, මුදල් එකතු, සහ බදු වාර්තා පිරිසිදුව තියාගන්න ආපසු ගෙවීම (Refund) පාවිච්චි කරන්න. නිල VAT බදු ඉන්වොයිසයක් නිකුත් කරලා තියෙනවා නම්, ඔයාගේ නීතිමය බදු වාර්තාව ආරක්ෂා කරන්න CB POS එකෙන් කෙලින්ම void කරන එක අවහිර කරනවා.

- POS පැනලයේ ආපසු ඔබලා, රිසිට් අංකය දාලා මුල් විකුණුම හොයාගන්න (නැත්නම් පහළ විකුණුම් ඉතිහාසය එකෙන් ළඟදී දාපු බිල් බලන්න).

- ආපසු එන හැම ප්‍රමාණයක්ම දාලා (නැත්නම් ඉතිරි සියල්ල ආපසු ගන්න ඔබලා) පැහැදිලි හේතුවක් තෝරන්න: හානි වූ , වැරදි භාණ්ඩය , පාරිභෝගිකයා අදහස වෙනස් කළා , කල් ඉකුත් වූ , හෝ වෙනත් . Serial තියෙන බඩු වලට ආපහු එන හරි serial/IMEI අංකය ටික් කරන්න අහනවා.

- සල්ලි ආපහු යන විදිහ තහවුරු කරන්න — මුදල්, ණය පොත, හෝ කාඩ්/QR ආපසු හැරවීම. අවසර තියෙන කළමනාකරුවන්ට හේතුවක් සටහන් කරලා ආපසු ගෙවන ක්‍රමය වෙනස් කරන්න පුළුවන්.

- ආපසු ගෙවීම ඉවර කරන්න. තොගය ඉබේම ආපහු තොග කළමනාකරණයට එකතු වෙනවා, මුල් රිසිට් තත්ත්වය කොටසක් ආපසු ගෙවූ හෝ ආපසු ගෙවූ විදිහට යාවත්කාලීන වෙනවා.

කරන්ට් කැපුණත් බය වෙන්න දෙයක් නැහැ (Autosave): හිතන්නකෝ අකුණු ගහන හවසක අයිතම 30ක බඩු මල්ලක් බිල් කර කර ඉද්දී — කවුන්ටරේ UPS එකක්වත් නැතුව — ලයිට් ගියා කියලා. CB POS ඔයාගේ සක්‍රිය කරත්තය පසුබිමෙන් නිහඬව Power-Cut Autosave යටතේ සුරකිනවා. PC එක ආයෙත් ඔන් කරලා ලොග් වුණාම, හැම පැකට් එකක්ම ආයෙත් ස්කෑන් කරන්නේ නැතුවම බාස්කට් එක ආපහු ගන්න ලෑස්ති වෙලා තියෙනවා.

ආරක්ෂිත නීතිය (Fail-closed): දුර්ලභ දෝෂයක් නිසා විකුණුමක් දත්ත සමුදායට සුරකින්න බැරි වුණොත්, විකුණුම සටහන් වුණේ නැහැ කියලත් බඩු දෙන්න එපා කියලත් CB POS පැහැදිලිව අනතුරු අඟවනවා. කරත්තය ආරක්ෂිතව තියාගන්න F6 ඔබන්න, නැත්නම් ප්‍රශ්නේ විසඳුණාම ආයෙත් උත්සාහ කරන්න.

සම්බන්ධ වෙන්නේ: ගෙවීම් එකතු වෙන්නේ මුර (පරි. 4) වලට · තොග යාවත්කාලීන වෙන්නේ තොග කළමනාකරණය (පරි. 5) ඇතුළේ · ණය විකුණුම් වැටෙන්නේ පාරිභෝගිකයන් (පරි. 8) වලට · බදු ඉන්වොයිස් සේව් වෙන්නේ ලේඛන (පරි. 11) වල.', 'published', '102', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-shifts-si', 'manual-shifts', 'si', (SELECT id FROM docs_categories WHERE slug='cashiering'), 'shifts', 'මුර, මුදල් ලාච්චුව සහ දවස අවසන් කිරීම', 'හැම උදේකම පටන් ගන්නේ ලාච්චුවේ පොඩි මාරු සල්ලි ටිකක් එක්ක, ගොඩක් දවස් වලට පාන් වෑන් එකට හරි කිරි සැපයුම්කරුට හරි පොඩි ගෙවීමක්වත් කරන්න වෙනවා. CB POS හැම කැෂියර් කෙනෙක්ම වෙනම මුරයක් ', 'හැම උදේකම පටන් ගන්නේ ලාච්චුවේ පොඩි මාරු සල්ලි ටිකක් එක්ක, ගොඩක් දවස් වලට පාන් වෑන් එකට හරි කිරි සැපයුම්කරුට හරි පොඩි ගෙවීමක්වත් කරන්න වෙනවා. CB POS හැම කැෂියර් කෙනෙක්ම වෙනම මුරයක් (Shift) ඇතුළේ තියලා, පටන් ගන්නකොටත් වහනකොටත් අන්ධ ගණන් කිරීමකින් (blind count), පැහැදිලි මුදල් දාන්න/ගන්න සටහන් වලින්, දවල්ට X-වාර්තාවකින්, සහ රෑට නිල Z-වාර්තාවකින් හැම රුපියලක්ම හරියට බලාගන්නවා.

## මුරයක් පටන් ගැනීම (ආරම්භක මුදල)

- දවසේ මුල්ම ලොගින් එකෙන් පස්සේ මුරය පටන් ගන්න කවුළුව ඉබේම ඇරෙනවා — හැම විකුණුමක්ම ඇත්ත ආරම්භක මුදලකට අයිති වෙන්න ඕන නිසා ඒක මඟහරින්න බැහැ.

- ලාච්චුව ඇතුළේ තියෙන නෝට්ටු සහ කාසි ගණන් කරලා (මුදල් වර්ග කොටුව හෝ එකතු කොටුව පාවිච්චි කරලා) ආරම්භක මුදල තහවුරු කරන්න.

- කවුන්ටරය අරින්න මුරය පටන් ගන්න ඔබන්න.

## X-වාර්තාව vs. Z-වාර්තාව එක බැල්මෙන්

කොළය / ප්‍රින්ට් කරන්නේ කවද්ද? / මුරය වහනවද?

X-වාර්තාව / දවල්ට බලන්න හෝ කෑම මාරුවට කෙටි පරීක්ෂාවකට / නැහැ — විකුණුම් සාමාන්‍ය විදිහටම යනවා

Z-වාර්තාව / කැෂියර් මුරය ඉවර වෙද්දී හෝ කඩේ වහනකොට / ඔව් — එකතු ලොක් කරලා වෙනස සටහන් කරනවා

## දවස තුළ මුදල් කළමනාකරණය කිරීම

- මේ මුරයේ මෙතෙක්: මුදල්, කාඩ්, ණය, QR/ජංගම, චෙක්පත්, සහ බැංකු මාරු විකුණුම් වලින් බෙදපු සජීවී එකතු, එක්ක ගනුදෙනු සහ අවලංගු කිරීම් ගණන.

- මුදල් දාන්න (Cash In): විකුණුම් නොවන මුදල් ලාච්චුවට දැම්මාම සටහන් කරන්න — උදාහරණයක් විදිහට මාරු සල්ලි වලට ගෙනාපු රු. 100 නෝට්ටු Rs. 5,000ක්.

- මුදල් ගන්න (Cash Out): ඕනම පොඩි ගෙවීමක් කරන වෙලාවෙම සටහන් කරන්න — උදාහරණයක් විදිහට බේකරි වෑන් එකට ගෙවපු Rs. 1,200ක්. හැමදාම කෙටි, පැහැදිලි හේතුවක් ලියන්න.

- X-වාර්තාව ප්‍රින්ට් කරන්න: මුරයට බාධාවක් නොවී දවල් සාරාංශ කොළයක් ප්‍රින්ට් කරනවා.

- කල් ඉකුත් වූ මුරය අනතුරු ඇඟවීම: ඊයේ මුරය පැය 24කට වඩා විවෘතව තිබුණොත් (හෝ වෙන ටර්මිනලයක ඇරලා තිබුණොත්), CB POS ඒකට කල් ඉකුත් වූ මුරය කියලා සලකුණු කරනවා. කළමනාකරුවන්ට වෙනත් කල් ඉකුත් වූ මුර බලන්න හරහා බලලා අනිවාර්ය හේතුවක් දාලා බලහත්කාරයෙන් අවසන් කරන්න… ඔබලා පිළිවෙළට වහන්න පුළුවන්.

## සැහැල්ලු පියවර දෙකකින් දවස අවසන් කරන්න

- මුරය කවුළුව ඇරලා මුරය ඉවර කරන්න ඔබන්න.

- පියවර 1: කෑෂ් ගණන් කරන්න (අන්ධ ගණන් කිරීම): පද්ධතියේ අපේක්ෂිත ගණන මුලින් නොබලා, ඔයාගේ ආරම්භක මුදලත් එක්ක ලාච්චුවේ තියෙන හැම ඇත්ත නෝට්ටුවක්ම සහ කාසියක්ම ගණන් කරන්න. අන්ධ ගණන් කිරීමකින් අනුමාන ගහන එක නතර වෙලා සැබෑ වගවීමක් හැදෙනවා. ඊළඟ ඔබන්න.

- පියවර 2: සමාලෝචනය & වසන්න: CB POS එකෙන් අපේක්ෂිත , සැබෑ , සහ වෙනස එක ළඟ පෙන්වනවා. වෙනස 0.00 නොවන ඕනම ගණනක් නම්, හේතු කාණ්ඩයක් ( මුදල් පෙට්ටියේ වැරැද්දක් , වැරදි ගණන් කිරීමක් , හේතුවක් නැති හිඟයක් , හෝ වෙනත් ) තෝරලා වෙනසට හේතුව යටතේ පැහැදිලි සටහනක් ලියන්න.

- Z-වාර්තාව ප්‍රින්ට් කරලා බැකප් කරන්න: මුරය වසන්න & ප්‍රින්ට් කරන්න ඔබන්න. ප්‍රින්ටරය ඕෆ් නම් හෝ කොළ ඉවර නම්, මුරය ආරක්ෂිතව වැහුණා කියලා කියලා ආයෙත් උත්සාහ කරන්න හෝ ප්‍රින්ට් නොකර ඉස්සරහට යන්න තෝරන්න දෙනවා. ඊළඟට එන පණිවිඩය පිළිගෙන USB ඩ්‍රයිව් එකකට හෝ වෙන ෆෝල්ඩරයකට ලොක් කළ බැකප් එකක් සේව් කරගන්න.

Rs. 200ක හිඟයක් කලබල නොවී හොයාගන්න හැටි: හොරකමක් ගැන බය වෙන්න කලින් සුලභ හේතු තුනක් බලන්න: ඩිලිවරි රයිඩර් කෙනෙක්ට දුන්නු සටහන් නොකරපු මුදල් පිටවීමක් , කාසි තැටිය යටට ගිය නෝට්ටුවක්, නැත්නම් පාරිභෝගිකයෙක්ට වැඩියෙන් ගිය ඉතිරි සල්ලි. ඇත්ත ගණන් කිරීම අවංකව සටහන් කරලා හොයාගත්ත දේ ලියන්න — සතියක් යද්දී Shift Variance Report (පරිච්ඡේදය 12) එකෙන් ඒක අහම්බයක්ද නැත්නම් දිගටම වෙන රටාවක්ද කියලා පේනවා.

නුවර සිල්ලර කඩයක හොඳ පුරුද්දක්: Rs. 5,000ක ආරම්භක මාරු සල්ලි පෙට්ටියක් වෙනම තියාගන්න. වහන වෙලාවට මුලින්ම හෙට ආරම්භක පෙට්ටියට Rs. 5,000ක් ගණන් කරලා දාන්න. ඊළඟට ඉතුරු සල්ලි ටික Z-වාර්තාවේ ශුද්ධ ගණනට ගැළපෙන්න ලියුම් කවරෙක දාගන්න. පහුවදා උදේ කඩේ අරින්න යන්නේ විනාඩියකටත් අඩු වෙලාවක්.

සම්බන්ධ වෙන්නේ: ගෙවීම් එකතු ගන්නේ POS බිල් දැමීම (පරි. 3) වලින් · ලොක් කළ බැකප් (පරි. 15) ආරම්භ කරනවා · වෙනස සහ මුදල් චලන ඉතිහාසය යන්නේ වාර්තා (පරි. 12) සහ Audit ලොග් (පරි. 13) වලට.', 'published', '103', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-product-catalog-si', 'manual-product-catalog', 'si', (SELECT id FROM docs_categories WHERE slug='products-inventory'), 'product-catalog', 'තොග කළමනාකරණය, භාණ්ඩ, කාණ්ඩ, ඒකක, CSV ආයාතය සහ ලේබල්', 'ඔයාගේ තොග කළමනාකරණය (Inventory) කොටසේ කඩෙන් ගන්න සහ විකුණන හැම බඩුවක්ම එකම පිළිවෙළ නාමාවලියක තියෙනවා. භාණ්ඩ එකින් එක එකතු කරන්න, Excel හෝ CSV එකකින් දහස් ගණන් ආයාත කරන්න, 50 kg මල්', 'ඔයාගේ තොග කළමනාකරණය (Inventory) කොටසේ කඩෙන් ගන්න සහ විකුණන හැම බඩුවක්ම එකම පිළිවෙළ නාමාවලියක තියෙනවා. භාණ්ඩ එකින් එක එකතු කරන්න, Excel හෝ CSV එකකින් දහස් ගණන් ආයාත කරන්න, 50 kg මල්ලෙන් හාල් අරන් 500 g පැකට් වලින් විකුණන්න, කොම්බෝ පැක් සහ සේවා වාර්තා කරන්න, ඉංග්‍රීසි එක්ක සිංහල සහ දෙමළ නම් තියාගන්න, සහ ඔයාගේ කවුන්ටරේම පැහැදිලි බාර්කෝඩ් ස්ටිකර් ප්‍රින්ට් කරගන්න.

- නාමාවලි සෙවීම සහ වගුව: බාර්කෝඩ් එකක් හෝ නමේ කොටසක් ටයිප් කරලා ඒ වෙලාවෙම පෙරන්න. විස්තර වෙනස් කරන්න හෝ තොග ඉතිහාසය බලන්න ඕනම පේළියක් ක්ලික් කරන්න.

- එකතු කිරීම සහ සකස් කිරීම: අලුත් අයිතම හදන්න, කෙලින්ම ඉක්මන් තොග සකස් කිරීමට යන්න ( Ctrl+J , 6 වෙනි පරිච්ඡේදයේ විස්තර තියෙනවා), නැත්නම් අවසරය තියෙනවා නම් පිරිවැය අතින් වෙනස් කරන්න.

- සැකසුම් සහ තොග මෙවලම්: තිරයෙන් එළියට යන්නේ නැතුවම කාණ්ඩ කළමනාකරණය , ඒකක , භාණ්ඩ ආයාතය (Excel / CSV) , සහ ලේබල් මුද්‍රණය අරින්න.

## විකුණන්න පුළුවන් භාණ්ඩ වර්ග

භාණ්ඩ වර්ගය / සාමාන්‍ය උදාහරණය / CB POS මේක හසුරුවන හැටි

සාමාන්‍ය භාණ්ඩ / බිස්කට් පැකට්, සබන් කැට, ඉබ්බා / සාමාන්‍ය බාර්කෝඩ් ස්කෑන් එක, විකුණුමේදී ගණන අඩු වෙනවා.

බර අනුව විකුණන අයිතම / රතු පරිප්පු, ළූණු, කිලෝ එකට විකුණන ඇණ / බර අහනවා (දශම 3ක් දක්වා) නැත්නම් තරාදි බාර්කෝඩ් කියවනවා.

සේවා අයිතම / ෆොටෝකොපි, ෆෝන් රෙපෙයාර් ගාස්තු, ඩිලිවරි ගාස්තු / තොග ගණන් කිරීමක් නැතුවම කවුන්ටරේ විකුණනවා.

සංයුක්ත (Bundle / Hamper) / අවුරුදු හැම්පර්, තෑගි පැක්, කොම්බෝ මීල් / විකුණුවාම ඇතුළේ තියෙන හැම උප අයිතමයක්ම තොගෙන් ඉබේම අඩු වෙනවා.

කාණ්ඩ සහිත භාණ්ඩ / බෙහෙත් පෙති පටි, කිරිපිටි, යෝගට් / කාණ්ඩ අංක, ඉකුත් දින සහ MRP සටහන් කරනවා; කැෂියර්ට කාණ්ඩය තෝරන්න අහනවා.

Serial / IMEI භාණ්ඩ / ස්මාර්ට්ෆෝන්, බ්ලෙන්ඩර්, පවර් ඩ්‍රිල් / වගකීම් පරීක්ෂාවට සහ ආපසු ගැනීම් වලට විකුණනකොට හැම වෙනම serial/IMEI අංකයක්ම ගන්නවා.

## ටැබ් 5 භාණ්ඩ සංස්කාරකය ඇතුළේ

- සාමාන්‍ය ටැබ්: නම (ඉංග්‍රීසි)* (අනිවාර්යයි) දාලා, පාරිභෝගිකයන් කියවන භාෂාවෙන් රිසිට් සහ රාක්ක ලේබල් ලස්සනට ප්‍රින්ට් වෙන්න නම (සිංහල) සහ නම (දෙමළ) දාන්න. ඉබේම බාර්කෝඩ් එකක් හැදෙන්න බාර්කෝඩ්* හිස්ව තියන්න. කාණ්ඩය , විකුණුම් මිල* දාලා මේ බිල් දැමීමේ නීති ඔන්/ඕෆ් කරන්න: ගෙවීමේදී මිල වෙනස් කරන්න දෙන්න (ස්ථාවර MRP බඩු වලට ඕෆ් කරන්න), නිතර මිල වෙනස් වේ (මිල පුවරුව) (බිත්තර, එළවළු වගේ දේවල් F11 මිල පුවරුවට දානවා), කාණ්ඩ සහ කල් ඉකුත්වීම සටහන් කරන්න , සහ වයස් සීමා අයිතමය .

- තොග ටැබ්: තොග ප්‍රමාණය , නැවත ඇණවුම් මට්ටම , කැමති ප්‍රමාණය , පෙරනිමි සැපයුම්කරු , සහ මිනුම් ඒකකය සකස් කරන්න. පෙට්ටියෙන් අරන් කෑල්ලෙන් විකුණනවද? මිලදී ගැනීමේ ඒකකය තෝරලා පරිවර්තන සාධකය දාන්න (උදාහරණයක් විදිහට 1 Case = 24 pcs ). ඒ වගේම මෙතනින් බර අනුව විකුණන අයිතමය හෝ සේවා අයිතමය කියලා සලකුණු කරන්නත් පුළුවන්.

- සංයුතිය ටැබ්: උප අයිතම වල බාර්කෝඩ් සහ ප්‍රමාණ දාලා හැම්පර් හෝ කොම්බෝ බන්ඩල් හදාගන්න.

- රූපය ටැබ්: ඉක්මනින් අඳුරගන්න භාණ්ඩයේ ඡායාරූපයක් අප්ලෝඩ් කරන්න (ඕනම වෙලාවක අයින් කරන්නත් පුළුවන්).

- වගකීම ටැබ්: ඔයාගේ කඩ වර්ගයට වගකීම් ඔන් කරලා තියෙනකොට පේනවා (පහළ පින්තූරයේ තියෙනවා).

## කාණ්ඩ සහ ඒකක පිළිවෙළට හදාගැනීම

## තොග වශයෙන් Excel / CSV ආයාතය

## පියවර 4 පිරිසිදු ආයාත ක්‍රමය

- Excel ටෙම්ප්ලේට් (.xlsx) බාගන්න (කැමති නම් CSV) — Excel එකේ ඔයාගේ භාණ්ඩ ටික පිළිවෙළට පුරවගන්න.

- ෆයිල් එක තෝරන්න ඔබලා සේව් කරපු ස්ප්‍රෙඩ්ෂීට් එක තෝරන්න.

- දැනටමත් තියෙන බාර්කෝඩ් වලට කරන දේ තෝරන්න: මඟ හරින්න (ආරක්ෂිතයි) හෝ විස්තර යාවත්කාලීන කරන්න (තොග සහ පිරිවැය තියාගන්න) . අලුත් කාණ්ඩ ඉබේම හැදෙන්න ඕන නම් නැති කාණ්ඩ ඉබේම හදන්න ටික් කරන්න.

- ආයාත කරන්න ඔබන්න. අලුත්, යාවත්කාලීන, මඟ හැරුණ, සහ අසාර්ථක ගණන් බලන්න — පේළියක වැරැද්දක් තිබුණොත් වැරදි පේළි බාගන්න (.csv) ඔබලා ඒ පේළි ටික විතරක් හදලා ආයෙත් ආයාත කරන්න.

ආරක්ෂිත නැවත ආයාත උපක්‍රමය: කඩේ දැනටමත් දුවන ගමන් භාණ්ඩ 500කට සිංහල හෝ දෙමළ නම් ටික විතරක් එකතු කරන්න ඕනද? භාණ්ඩ ටික export කරලා, Excel එකේ නම් තීරු පුරවලා, විස්තර යාවත්කාලීන කරන්න (තොග සහ පිරිවැය තියාගන්න) තෝරලා ආයාත කරන්න. ඔයාගේ සජීවී රාක්ක තොග සහ AVCO පිරිවැය වලට කිසිම වෙනසක් වෙන්නේ නැහැ.

ටර්මිනල් කිහිපයක් තියෙන කඩ වලට සටහනක්: Main PC එකට සම්බන්ධ කරපු දෙවෙනි කවුන්ටරයක භාණ්ඩ ලැයිස්තුව තියෙන්නේ කියවන්න විතරයි (read-only) — එතකොට කවුන්ටර දෙකක් එකිනෙකාගේ දත්ත උඩ ලියන්නේ නැහැ. අයිතම එකතු කරන සහ වෙනස් කරන දේවල් Main PC එකෙන් කරන්න; හැම කවුන්ටරයකටම ඉබේම සින්ක් වෙනවා.

## බාර්කෝඩ් සහ රාක්ක ලේබල් මුද්‍රණය

- ලේබල් මුද්‍රණය ඇතුළේ හැම භාණ්ඩයක්ම ස්කෑන් කරලා හරි හොයලා, ප්‍රමාණය යටතේ ඕන ස්ටිකර් ගණන දාන්න.

- ලේබල් ප්‍රමාණය ( 50 × 30 mm , 40 × 25 mm , 58 mm (රිසිට්) , නැත්නම් 25 × 15 mm දක්වා කැමති ප්‍රමාණයක්) සහ කැමති භාෂා සැකැස්ම තෝරන්න.

- ස්ටිකර් රෝල් අපතේ යන්නේ නැති වෙන්න, පෙළගැස්ම සහ සිංහල/දෙමළ අකුරු පැහැදිලිද බලන්න ලේබල් පෙරදසුන ඔබන්න.

- ලේබල් මුද්‍රණය ( Ctrl+P ) ඔබන්න. ප්‍රින්ට් වෙන්නේ නැත්නම් සැකසුම් → දෘඩාංග යටතේ ප්‍රින්ටර තේරීම බලන්න.

සම්බන්ධ වෙන්නේ: පිරිවැය ඉබේම යාවත්කාලීන වෙන්නේ GRN (පරි. 7) හරහා · තොග සකස් කිරීම් සහ ගණන් කිරීම් තියෙන්නේ තොග පාලනය (පරි. 6) වල · බිල් දැමීමේ විමසීම් මේ නීති වලට අනුව වැඩ කරන්නේ POS බිල් දැමීම (පරි. 3) වල.', 'published', '104', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-stock-control-si', 'manual-stock-control', 'si', (SELECT id FROM docs_categories WHERE slug='products-inventory'), 'stock-control', 'තොග පාලනය, තොග ගණන් කිරීම, නැවත ඇණවුම් & කල් ඉකුත්වන කාණ්ඩ', 'තිරයේ පොල්තෙල් බෝතල් 18ක් කියලා පෙන්නුවත් රාක්කයේ තියෙන්නේ 11ක් නම්, අනුමාන කර කර ඉඳලා වැඩක් නැහැ. තොග පාලනය පිටුව ඇතුළේ වැඩ ලේසි කරන ප්‍රධාන ටැබ් තුනක් එකට තියෙනවා — නැවත ඇණවුම් ,', 'තිරයේ පොල්තෙල් බෝතල් 18ක් කියලා පෙන්නුවත් රාක්කයේ තියෙන්නේ 11ක් නම්, අනුමාන කර කර ඉඳලා වැඩක් නැහැ. තොග පාලනය පිටුව ඇතුළේ වැඩ ලේසි කරන ප්‍රධාන ටැබ් තුනක් එකට තියෙනවා — නැවත ඇණවුම් , තොග ගණන් කිරීම , සහ තොග සකස් කිරීම් — ඒ වගේම කල් ඉකුත්වන සහ ඉකුත් වූ කාණ්ඩ කවුළුවත් තියෙනවා. කරන හැම වෙනසකටම කවුද කළේ, ඇයි කළේ, වෙලාව කීයද කියන විස්තර එක්ක ස්ථිර තොග සටහනක් ලියැවෙනවා. ඒ නිසා කිසිම දෙයක් හොරෙන් අතුරුදහන් වෙන්නේ නැහැ.

## 6.1 තොග පාලනය ඇතුළේ වැඩ කරන විදිය

රාක්කයේ තියෙන ගාණයි සිස්ටම් එකේ ගාණයි හරියටම සමානව තියාගන්න වම් පැත්තේ සයිඩ්බාර් එකෙන් තොග පාලනය අරින්න. භාණ්ඩ ලැයිස්තුව බලන අතරතුර හානි වුණ පැකට් එකක් දැක්කොත්, තොග කළමනාකරණය පිටුවේ ඉඳන්ම Ctrl+J ඔබලා කෙලින්ම තොගය සකස් කරන්නත් පුළුවන්.

1 ප්‍රධාන ටැබ් තුනක් මේ පිටුවෙන් එළියට යන්නේ නැතුවම නැවත ඇණවුම් , තොග ගණන් කිරීම , සහ තොග සකස් කිරීම් අතර පහසුවෙන් මාරු වෙන්න පුළුවන්.

2 ඉතිහාසය සොයන්න සහ පෙරන්න ඕනෑම භාණ්ඩ නමකින්, බාර්කෝඩ් එකකින් හෝ ලියපු හේතුවකින් සොයලා, කවුද තොගය වෙනස් කළේ, අලුත් ප්‍රමාණය කීයද කියලා බලාගන්න.

3 තොග සකසන්න බොත්තම තොග සකසන්න ඔබලා කැඩීම්, කල් ඉකුත්වීම්, සොරකම්, හමු වූ භාණ්ඩ හෝ ආරම්භක නිවැරදි කිරීම් අනිවාර්ය හේතුවක් එක්ක සටහන් කරන්න.

ටැබ් එක / මේකෙන් කරන දේ / කවදද අරින්න ඕනේ / සම්බන්ධ වෙන කොටස

නැවත ඇණවුම් / තොගය නැවත ඇණවුම් මට්ටමට හෝ ඊට අඩු වෙච්ච භාණ්ඩ සැපයුම්කරු අනුව වෙන් කරලා පෙන්වනවා. / දිනපතා හෝ බෙදාහරින්නාට කෝල් කරන්න කලින්. / මිලදී ගැනීම් (සැපයුම්කරු ගානේ එක PO එකක් හදනවා).

තොග ගණන් කිරීම / කටු සටහන ඉබේම සේව් වෙන, කඩේ ඇරලා තියෙද්දීම කරන විකුණුම් ගණන් බලන, වෙනස්කම් පරීක්ෂා කරන ගණන් කිරීම. / සතියකට සැරයක් කොටසක් හෝ මාසෙකට සැරයක් මුළු කඩේම. / තොග තක්සේරුව & තොග චලන විගණනය .

තොග සකස් කිරීම් / හානි වීම්, කල් ඉකුත්වීම්, සොරකම්, හමු වූ තොග වගේ එකපාර කරන අතින් වෙනස් කිරීම්. / අඩු වුණ හෝ නරක් වුණ භාණ්ඩයක් දැක්ක ගමන්ම. / Audit Log & ලාභ & අලාභ ප්‍රකාශනය වාර්තා.

## 6.2 කඩේ වහන්නේ නැතුව තොග ගණන් කරමු

ගොඩක් පොඩි කඩවල අයිතිකාරයෝ ස්ටොක් ගණන් කරන්න කම්මැලියි, මොකද පාරිභෝගිකයෝ එන වෙලාවට කඩේ වහන්න වෙයි කියලා බයයි. CB POS එකේ එහෙම කරන්න ඕනේ නැහැ. ඉස්සරහා කවුන්ටරයේ බිල් දදා ඉද්දීම, නිදහස් උදේ වරුවක ඔයාට එක රාක්ක පේළියක් හිමීට ගණන් කරගන්න පුළුවන්.

1 එක කාණ්ඩයක් හෝ මුළු කඩේම බීම වර්ග වගේ එක රාක්ක කාණ්ඩයක් හෝ සියලුම කාණ්ඩ තෝරලා එක ක්ලික් එකෙන් අයිතම ලෝඩ් කරගන්න, නැත්නම් කෙලින්ම රාක්කේ දිගේ බාර්කෝඩ් ස්කෑන් කරගෙන යන්න.

2 ඉබේම සේව් වෙන කටු සටහන් කස්ටමර්ස්ලා වැඩි වෙලා බාගෙට නවත්තන්න වුණත් කමක් නැහැ. ආපහු එනකම් ඔයාගේ කටු සටහන ඉතිහාසය ටැබ් එකේ ආරක්ෂිතව තියෙනවා.

3 කඩේ වැඩ කරද්දීම ආරක්ෂාව ඔයා භාණ්ඩයක් ගණන් කළාට පස්සේ ඒක විකිණුණොත් හෝ GRN එකකින් කඩේට ආවොත්, CB POS ඒ වෙනස ඉබේම අල්ලගෙන අවසාන ගණනයට එකතු කරගන්නවා.

- තොග පාලනය → තොග ගණන් කිරීම → නව ගණන් කිරීම අරින්න. “මැයි සහල් සහ වියළි ආහාර ගණන් කිරීම” වගේ පොඩි සටහනක් දාන්න.

- කාණ්ඩය: තෝරලා (නැත්නම් සියලුම කාණ්ඩ ) අයිතම ලෝඩ් කරන්න ඔබන්න. රාක්කේ ළඟට ගිහින් ඇත්තටම තියෙන ගාණ ටයිප් කරන්න.

- ඔයා දාන හැම ගාණක්ම ඉබේම කටු සටහන විදියට සේව් වෙනවා. කස්ටමර් කෙනෙක් ආවොත් ගිහින් බිල දාලා, පස්සේ නැවැත්තුව තැනින්ම පටන් ගන්න.

- ගණන් කිරීම අවසන් කරන්න ඔබලා ශුද්ධ වෙනස (වැඩි ටිකෙන් අඩු ටික අඩු කරාම, ගත්ත මිලට) සහ මුළු අඩු-වැඩි (දෙකක් එකිනෙක කැපී ගියත් හැම වෙනසක්ම) දෙකම බලන්න.

- ගණන් ටික හරි කියලා තහවුරු වුණාම අනුමත & යොදන්න ඔබන්න. CB POS හැම වෙනසක්ම එක ආරක්ෂිත ගනුදෙනුවකින් තොගයට යොදනවා.

## අනුමත & යොදන්න ඔබන්න කලින්

- ලොකු මුදලක් වටින බඩු අඩු වෙලා තියෙනවා නම් ස්ටෝර් රූම් එකේ දෙපාරක් බලලා තහවුරු කරගන්න.

- ගණන් කරන අතරේ විකිණුණු හෝ ලැබුණු භාණ්ඩ ගැන පණිවිඩයක් වැටුණොත් බලන්න — CB POS ඒවා ඉබේම ගණනට දානවා.

- මුළු අඩු-වැඩි වැදගත් වෙන්නේ ඇයි කියලා මතක තියාගන්න: එක තෙල් වර්ගයක් +5ක් වෙලා තව එකක් −5ක් වුණොත් ශුද්ධ වෙනස Rs. 0.00ක් වගේ පෙනුනට, එතන ස්කෑන් කරද්දී වෙච්ච පැටලිල්ලක් තියෙනවා.

- අයිතම 2,000ක් එක ඉරිදාවක ගණන් කරලා මහන්සි වෙනවට වඩා, සතියකට එක වේගයෙන් විකිණෙන කාණ්ඩයක් ගණන් කරන්න.

## 6.3 බඩු ඉවර වෙන්න කලින් නැවත ඇණවුම් කරන්න

වැඩියෙන්ම යන කිරිපිටි හරි සබන් හරි කඩේ නැති වුණොත් පුරුදු කස්ටමර්ස්ලා එහා පැත්තේ කඩේට යනවා. නැවත ඇණවුම් ටැබ් එකෙන් නැවත ඇණවුම් මට්ටමට හෝ ඊට අඩු වෙච්ච හැම භාණ්ඩයක්ම එක තැනකට එකතු කරලා, පෙරනිමි සැපයුම්කරු අනුව පිළිවෙළට වෙන් කරලා පෙන්වනවා.

1 සැපයුම්කරු අනුව වෙන් කරලා අඩු වෙච්ච භාණ්ඩ ඒවායේ බෙදාහරින්නා යටතේම තියෙන නිසා, කෝල් එකක් ගන්න ගමන් ලේසියෙන්ම ඕඩර් ලිස්ට් එක කියන්න පුළුවන්.

2 වෙන වෙනම PO හදනවා වෙනස් සැපයුම්කරුවන් තුන්දෙනෙක්ගේ භාණ්ඩ ටික් කරලා ඇණවුම් සාදන්න ඔබන්න — CB POS සැපයුම්කරු ගානේ පිළිවෙළට එක PO එක බැගින් ඉබේම හදනවා.

3 ඉක්මනින් මට්ටම වෙනස් කරන්න පාසල් නිවාඩු කාලෙට හරි අවුරුදු කාලෙට හරි ඉල්ලුම වැඩි වෙද්දී, ඒ පේළියෙන්ම මට්ටම සකසන්න පාවිච්චි කරලා නැවත ඇණවුම් මට්ටම වෙනස් කරන්න.

## 6.4 කාණ්ඩ (Batch) ලුහුබැඳීම, FEFO සහ කල් ඉකුත්වීමේ රැකවරණය

ෆාමසි, ග්‍රොසරි, කොස්මැටික් සහ පැකට් කළ ආහාර කඩවලට CB POS එකෙන් හැම තොග කාණ්ඩයක්ම කාණ්ඩ අංකය , කල් ඉකුත්වන දිනය ( MM/YY විදියට දානවා, ඒ මාසේ අන්තිම දවස විදියට සේව් වෙනවා), සහ අවශ්‍ය නම් කාණ්ඩයට වෙනම උපරිම සිල්ලර මිල (MRP) එක්ක තියාගන්නවා. විකුණද්දී CB POS FEFO (First-Expiry-First-Out) ක්‍රමය පාවිච්චි කරනවා: ළඟදීම කල් ඉකුත් වෙන කාණ්ඩ මුලින්ම පෙන්වනවා, ඊට පස්සේ කලින් ලැබුණු තොග පෙන්වනවා. ඒ නිසා අලුත් බඩු ඉස්සරහට දාලා පරණ පැකට් පිටිපස්සේ හිරවෙන්නේ නැහැ.

## පැහැදිලි කාල සීමා හතරක්

අවදානම කලින්ම අල්ලගන්න දින 30 ට අඩු , දින 60 ට අඩු , දින 90 ට අඩු , සහ කල් ඉකුත් වූ ටැබ් අතර මාරු වෙන්න. හැම පේළියකම භාණ්ඩය, කාණ්ඩ අංකය , කල් ඉකුත්වන දිනය , උපරිම සිල්ලර මිල , දැනට ඇති ප්‍රමාණය , සහ තත්ත්ව ලේබලය පෙන්නනවා.

## දැනට වැඩ කරන ක්‍රියාමාර්ග දෙක

- වට්ටම් / නිෂ්කාශනය: පාවිච්චි කරන්න පුළුවන් කාලේදීම වට්ටමක් දාලා ළඟදීම ඉකුත් වෙන බඩු ඉක්මනින් විකුණලා සල්ලි ටික බේරගන්න.

- ඉවත් කිරීම / කල් ඉකුත් වූ ලෙස සටහන් කිරීම: දැනටමත් කල් ඉකුත් වුණ කාණ්ඩ වාර්තාගත තොග වෙනසක් එක්ක විකුණන තොගයෙන් අයින් කරන්න, එතකොට කැෂියර්ට වැරදිලාවත් ඒවා බිල් කරන්න බැහැ.

කල් ඉකුත් වූ කාණ්ඩ ආපසු යැවීම ගැන අවංක සටහනක් (v1.5.0): කල් ඉකුත්වන සහ ඉකුත් වූ කාණ්ඩ ඇතුළේ තියෙන සැපයුම්කරුට ආපසු යැවීම බොත්තම v1.5.0 අනුවාදයේ හිතාමතාම අක්‍රිය කරලා තියෙන්නේ ( “මෙම අනුවාදයේ සැපයුම්කරු වෙත ආපසු යැවීම ලබා ගත නොහැක.” ). බෙදාහරින්නා කල් ඉකුත් වුණ බඩු ආපහු අරගෙන වෙන බඩු හරි ක්‍රෙඩිට් එකක් හරි දුන්නොත්, මුලින්ම ඉවත් කිරීම / කල් ඉකුත් වූ ලෙස සටහන් කිරීම ඔබලා ඒ කාණ්ඩය අයින් කරන්න. ඊට පස්සේ මිලදී ගැනීම් → ගෙවිය යුතු මුදල් යටතේ ශේෂය සකස් කරන්න පාවිච්චි කරලා සැපයුම්කරු දුන්න ක්‍රෙඩිට් එක සටහන් කරගෙන, ක්‍රෙඩිට් ස්ලිප් අංකයත් සටහනේ ලියාගන්න.

ගම්පහ ෆාමසියක පුරුද්ද: හැම මාසෙම පළවෙනි සඳුදා දින 90 ට අඩු ටැබ් එක බලන්න. දවස් 90ක් තියෙන නිසා ඒ බඩු කල් ඉකුත් වූ ටැබ් එකට වැටිලා අපතේ යන්න ගොඩක් කලින් රෙප්ට කතා කරන්න හෝ හෙමින් යන ක්‍රීම් වර්ග වලට වට්ටමක් දාන්න හොඳටම වෙලාව තියෙනවා.

මේ පරිච්ඡේදය සම්බන්ධ වෙන විදිය: නැවත ඇණවුම් ටැබ් එකේ අඩු තොග කෙලින්ම මිලදී ගැනීම් (7 පරිච්ඡේදය) වෙත යනවා. කාණ්ඩ සහ කල් ඉකුත්වන දින GRN ලබාගනිද්දී (7 පරිච්ඡේදය) ඇතුළත් වෙලා, POS Checkout එකේදී (3 පරිච්ඡේදය) FEFO ක්‍රමයට තෝරගන්න උදව් වෙනවා. හැම වෙනසක්ම සහ ඉවත් කිරීමක්ම තොග චලන විගණනය (12 පරිච්ඡේදය) වාර්තාවේ පෙන්නනවා.', 'published', '105', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-purchase-orders-si', 'manual-purchase-orders', 'si', (SELECT id FROM docs_categories WHERE slug='purchasing'), 'purchase-orders', 'මිලදී ගැනීම් — සැපයුම්කරුවෝ, PO, GRN සහ ගෙවිය යුතු මුදල්', 'බඩු පෙට්ටි 40ක් එක්ක ලොරියක් ඇවිත් අතින් ලියපු බිලක් දීලා ගියාම, ඒ කොළ කෑල්ල ලාච්චුවේ ඔබලා තිබ්බොත් සති තුනකින් පස්සේ හොයාගන්න බැරිව අවුල් වෙනවා. මිලදී ගැනීම් කොටසේ ඇණවුම දාන තැන ඉ', 'බඩු පෙට්ටි 40ක් එක්ක ලොරියක් ඇවිත් අතින් ලියපු බිලක් දීලා ගියාම, ඒ කොළ කෑල්ල ලාච්චුවේ ඔබලා තිබ්බොත් සති තුනකින් පස්සේ හොයාගන්න බැරිව අවුල් වෙනවා. මිලදී ගැනීම් කොටසේ ඇණවුම දාන තැන ඉඳන් සැපයුම්කරුට චෙක් එක ගෙවන තැන දක්වා හැම පියවරක්ම පිළිවෙළට ටැබ් හතරකින් බෙදලා තියෙනවා: සැපයුම්කරුවෝ , මිලදී ගැනීමේ ඇණවුම් , ලැබුණු භාණ්ඩ , සහ ගෙවිය යුතු මුදල් .

## 7.1 පියවර 1 — සැපයුම්කරුවෝ සහ මිලදී ගැනීමේ ඇණවුම් (PO)

මුලින්ම ඔයාගේ බෙදාහරින්නන්ව එක පාරක් සැපයුම්කරුවෝ ටැබ් එකේ සේව් කරගන්න — සම්බන්ධ කරගන්න පුද්ගලයා, දුරකථන අංකය, බදු/TIN අංකය සහ ණය ගෙවීම් කාලය (දවස්) එක්ක. ඊට පස්සේ බඩු ගේන්න ඕන වෙලාවට + අලුත් ඇණවුමක් ඔබලා අතින් හරි, 6 වන පරිච්ඡේදයේ නැවත ඇණවුම් පිටුවෙන් කෙලින්ම හරි නිල මිලදී ගැනීමේ ඇණවුම් (PO) හදාගන්න.

1 සැපයුම්කරු නාමාවලිය සමාගම් නමින් හෝ දුරකථන අංකයෙන් හොයන්න. පරණ GRN හෝ ලෙජර් නැති නොකරම පරණ බෙදාහරින්නන්ව ආරක්ෂිතව අක්‍රිය කරන්න පුළුවන්.

2 ගෙවීම් කාලය (දවස්) එක් එක් සැපයුම්කරුගේ ණය කාලය (උදා: දින 14 හෝ 30) සේව් කරගත්තම, කල් පිරුණු බිල් CB POS හරියටම පෙන්වනවා.

3 බදු / TIN සටහන මාසික බදු ගැලපීම් පිරිසිදුව කරගන්න, VAT ලියාපදිංචි බෙදාහරින්නන්ගේ TIN අංක හැම ඉන්වොයිසියක් එක්කම ළඟින් තියාගන්න.

1 පැහැදිලි ඇණවුම් ගමන් මඟ එකම දේ දෙපාරක් ඇණවුම් නොවෙන්න, කටු සටහන , ඇණවුම් කළා , කොටසක් ලැබුණා , සම්පූර්ණයෙන් ලැබුණා , සහ අවලංගු කළා කියලා තත්ත්වය බලාගන්න.

2 ප්‍රින්ට් හෝ PDF බෙදාගැනීම බෙදාහරින්නාගේ රෙප්ට WhatsApp හෝ ඊමේල් එකෙන් කෙලින්ම යවන්න පිරිසිදු PO PDF එකක් අපනයනය කරගන්න.

3 එක ක්ලික් එකෙන් භාණ්ඩ ලබාගන්න විවෘත PO එකක් තෝරලා භාණ්ඩ ලබා ගන්න ඔබන්න — ආපහු ටයිප් කරන්නේ නැතුව ඒ පේළි ටික කෙලින්ම අලුත් GRN එකට ලෝඩ් වෙනවා.

## 7.2 පියවර 2 — බඩු ලබාගැනීම (GRN), ඒකක පරිවර්තනය සහ වෙනස්කම් පරීක්ෂාව

Goods Received Note (GRN) කියන්නේ කඩේට ආපු බඩු නිල වශයෙන් CB POS ඇතුළට එන මොහොතයි. මේකෙන් අතේ තියෙන තොගය වැඩි වෙනවා, බර තැබූ සාමාන්‍ය පිරිවැය (AVCO) නැවත ගණනය වෙනවා, කාණ්ඩ සහ කල් ඉකුත්වීමේ විස්තර සේව් වෙනවා, අඩු කරගන්න පුළුවන් Input VAT එක සටහන් වෙනවා, සැපයුම්කරුට ගෙවන්න තියෙන ගාණත් යාවත්කාලීන වෙනවා — ඔක්කොම එකම ගනුදෙනුවකින්.

1 ඇණවුමට එරෙහිව ලබාගන්න සැපයුම්කරු තෝරලා ඇණවුමට එරෙහිව ලබා ගන්න: ළඟ තියෙන පූරණය කරන්න ඔබන්න. ඊට පස්සේ සැපයුම්කරුගේ බිලේ අංකය යොමු #: එකට දාන්න.

2 මිලදී ගන්නා ඒකක & කාණ්ඩ ලැබුණු පෙට්ටි හෝ මලු ගාණ, කාණ්ඩ අංකය, කල් ඉකුත්වීම ( MM/YY ) සහ MRP දාන්න. CB POS ඒවා ඉබේම විකුණන තනි ඒකක වලට හරවනවා.

3 Input VAT & තොග කමිට් කරන්න අඩු කරගන්න පුළුවන් Input VAT එක ගණන් බලාගන්න සැපයුම්කරුගේ වලංගු බදු ඉන්වොයිසියේ තියෙන ඉන්වොයිසියේ VAT: අගය දාලා තොග කමිට් කරන්න ඔබන්න.

## ඒකක පරිවර්තනය: පෙට්ටියෙන් ගන්න, කෑල්ලෙන් විකුණන්න

භාණ්ඩ සංස්කාරකය (5 පරිච්ඡේදය) ඇතුළේ එක පාරක් මිලදී ගැනීමේ ඒකකය සහ පරිවර්තන සාධකය සකසලා තියන්න. උදාහරණයක් විදියට ඔයා සබන් ගන්නේ කැට 24 පෙට්ටියෙන් නම් ( 1 Case = 24 pcs ), GRN එකේ පෙට්ටි 5 ක් සහ පෙට්ටියකට Rs. 3,840.00 ක් කියලා දාන්න. CB POS ඒක ඉබේම කැට 120 pcs විදියට තොගයට එකතු කරලා, එක කැටයක පිරිවැය Rs. 160.00 ක් කියලා හදාගන්නවා. කිලෝ 50 හාල් මිටියක් කිලෝ හෝ ග්‍රෑම් වලින් විකුණන්නත් ඒ විදියටම පුළුවන්.

## PO සහ GRN අතර වෙනස්කම් පරීක්ෂාව

සැපයුම්කරුවෝ හැම වෙලාවෙම ඇණවුම් කරපු හැම දේම හරියටම එවන්නේ නැහැ — පෙට්ටි දෙකක් අඩු වෙන්න හරි කාණ්ඩයක මිල වැඩි වෙන්න හරි පුළුවන්. PO එකකට එරෙහිව තොග කමිට් කරන්න ඔබද්දී, සේව් කරන්න කලින් ඇණවුම් කරපු ගාණයි ලැබුණු ගාණයි සසඳලා වෙනස්කම් ලැයිස්තුවක් CB POS පෙන්වනවා. ලොරි බිල ආපහු බලලා ඇත්ත ගාණ තහවුරු කරන්න; ඉතුරු ටික ඊළඟ සතියේ ලැබෙනකම් පිළිවෙළට කොටසක් ලැබුණා කියලා විවෘතව තියෙනවා.

## උදාහරණයක් — AVCO සාමාන්‍ය පිරිවැය වැඩ කරන හැටි

ඔයාගේ කඩේ දැනටමත් කිරිපිටි ටින් 10ක් තියෙනවා කියමු, ගත්තේ එකක් Rs. 900.00 ගානේ (තොග වටිනාකම = Rs. 9,000.00 ).

අද ලොරියෙන් ටින් 10ක් තව එනවා, අලුත් තොග මිල එකක් Rs. 1,000.00 යි (අලුත් තොගය = Rs. 10,000.00 ).

CB POS මේ දෙකම එකතු කරනවා: (Rs. 9,000 + Rs. 10,000) ÷ 20 tins = ටින් එකක් Rs. 950.00 යි.

දැන් ඔයාගේ ලාභ වාර්තා පාවිච්චි කරන්නේ Rs. 950.00 කියන ඇත්තම පිරිවැය — අලුත් මිලෙන් ලාභය අඩුවෙන් පෙන්වන්නෙත් නැහැ, පරණ මිලෙන් ලාභය වැඩියෙන් පෙන්වන්නෙත් නැහැ.

## 7.3 පියවර 3 — සැපයුම්කරුවන්ට ගෙවිය යුතු මුදල් සහ ලෙජරය

ණයට ගත්ත හැම කමිට් කරපු GRN එකක්ම ඉබේම ඒ සැපයුම්කරුගේ ලෙජරයට එකතු වෙනවා. කොයි චෙක් එකද පාස් වුණේ, කොයි බිලද දවස් 10ක් පහුවෙලා තියෙන්නේ කියලා මතක තියාගන්න වෙනම පොතක් තියාගන්න ඕනේ නැහැ.

1 ශේෂය සහ කල් පිරීම පැහැදිලිව කාටද ගෙවන්න තියෙන්නේ, බිල ගෙවීම් කාලය පහුවෙලා දවස් කීයද, අන්තිමට ගිණුම පියව්වේ කවදද කියලා පිළිවෙළට බලන්න.

2 කොටස් වශයෙන් හෝ සම්පූර්ණයෙන් ගෙවන්න ගෙවීමක් කරන්න ඔබලා සම්පූර්ණ ශේෂයම ගෙවන්න ටික් කරන්න හෝ කොටසක් දාන්න. මුදල්, චෙක්පත් හෝ බැංකු හුවමාරුව තෝරලා යොමු අංකය සේව් කරන්න.

3 ක්‍රෙඩිට් මුදල් පේන්න තියෙනවා සැපයුම්කරුට වැඩිපුර ගෙව්වද හරි ආපසු දුන්න බඩුවල ක්‍රෙඩිට් එකක් තියෙනවද? කිසිම ක්‍රෙඩිට් එකක් අමතක නොවෙන්න CB POS “සැපයුම්කරු ඔබට Rs. X ක් ගෙවිය යුතුය” කියලා පැහැදිලිව පෙන්නනවා.

විගණනයට සූදානම් ආරම්භක ශේෂ: අතින් ලියපු පරණ පොතකින් CB POS වලට මාරු වෙනවාද? සැපයුම්කරුගේ ලෙජරය ඇතුළේ ශේෂය සකස් කරන්න පාවිච්චි කරලා දැනට ගෙවන්න තියෙන ගාණ එක පාරක් දාන්න. ඒකට “පරණ ලෙජර් පොතේ 18 පිටුවෙන් ගත් ආරම්භක ශේෂය” වගේ පැහැදිලි සටහනක් දාන්න. හැම වෙනසක්ම ඔයාගේ නමයි දිනයයි එක්ක ස්ථිරව සේව් වෙලා තියෙනවා.

මේ පරිච්ඡේදය සම්බන්ධ වෙන විදිය: නැවත ඇණවුම් (6 පරිච්ඡේදය) ඉබේම කටු සටහන් PO හදනවා. GRN එකක් කමිට් කළාම තොග කළමනාකරණය (5 & 6 පරිච්ඡේද) තොග සහ කාණ්ඩ යාවත්කාලීන වෙනවා, ලාභ & අලාභ වාර්තාවට AVCO යනවා, අඩු කරගන්න පුළුවන් Input VAT එක බදු වගකීම් වාර්තාව සහ බදු ගොනු කිරීමේ සාරාංශය (12 පරිච්ඡේදය) වෙත යනවා.', 'published', '106', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-credit-and-loyalty-si', 'manual-credit-and-loyalty', 'si', (SELECT id FROM docs_categories WHERE slug='customers'), 'credit-and-loyalty', 'පාරිභෝගිකයන්, ණය පොත, ස්ටේට්මන්ට් සහ ලෝයල්ටි ලකුණු', 'හොඳ පුරුදු කස්ටමර් කෙනෙක් “මම ගිය සිකුරාදා Rs. 3,000ක් දුන්නා නේද?” කියලා ඇහුවම ඇතිවෙන අපහසු නිහඬතාවය හැම ලාංකික කඩ හිමියෙක්ම දන්නවා. පාරිභෝගිකයන් කොටස මගින් පිටු ගැලවිච්ච පරණ අභ්‍', 'හොඳ පුරුදු කස්ටමර් කෙනෙක් “මම ගිය සිකුරාදා Rs. 3,000ක් දුන්නා නේද?” කියලා ඇහුවම ඇතිවෙන අපහසු නිහඬතාවය හැම ලාංකික කඩ හිමියෙක්ම දන්නවා. පාරිභෝගිකයන් කොටස මගින් පිටු ගැලවිච්ච පරණ අභ්‍යාස පොත් වෙනුවට ලෙජරයෙන්ම ගණනය වෙන ණය පොතක්, පැහැදිලි ණය සීමා, කල් පිරුණු බිල් පෙන්වීම, ප්‍රින්ට් කරන්න පුළුවන් ස්ටේට්මන්ට් සහ ඉබේම එකතු වෙන ලෝයල්ටි ලකුණු ලබා දෙනවා.

## 8.1 ණය පොත සහ ලෙජරයෙන්ම ගණනය වෙන ශේෂ

පාරිභෝගිකයෙක් ගෙවන්න තියෙන හැම රුපියලක්ම කෙලින්ම එයාගේ ලෙජර් සටහන් වලින්ම තමයි ගණනය වෙන්නේ — ණය විකුණුම්, ආපසු ගෙවපු මුදල්, ලැබුණු ගෙවීම් සහ හේතු දාලා අතින් කරපු නිවැරදි කිරීම්. ඕන වෙලාවක වෙනස් කරලා අවුල් කරගන්න පුළුවන් තනි ශේෂ කොටුවක් මත CB POS කවදාවත් විශ්වාසය තියන්නේ නැහැ. මුළු ගාණ ගැන සැකයක් ආවොත්, දින පිළිවෙළට තියෙන ලෙජරයෙන් රිසිට් අංකයත් එක්කම හැම රුපියලක්ම පැහැදිලිව බලාගන්න පුළුවන්.

1 පාරිභෝගික සාරාංශ KPI දැනට කොච්චර ණයක් තියෙනවද, සීමාව ඇතුළේ තව කොච්චර ගන්න පුළුවන්ද, ලෝයල්ටි ලකුණු කීයක් තියෙනවද කියලා එක බැල්මෙන් බලාගන්න.

2 දින අනුව පෙරූ ලෙජරය ලෙජරය අරින්න ඇතුළේදී පසුගිය දින 30 , මෙම මාසය , සිට: / දක්වා: දින හෝ සියල්ල බලන්න අතර මාරු වෙලා ඕනම ප්‍රශ්නයකට තත්පර ගාණකින් උත්තර දෙන්න.

3 පිරිසිදු ස්ටේට්මන්ට් මාසේ අන්තිමට සල්ලි එකතු කරන්න කලින්, බිල් සහ ගෙවීම් විස්තර වෙන වෙනම තියෙන PDF හෝ ප්‍රින්ට් සාරාංශයක් ගන්න ස්ටේට්මන්ට් එක ප්‍රින්ට් කරන්න ඔබන්න.

## 8.2 ණය සීමාව vs කල් පිරුණු අනතුරු ඇඟවීම්

හොඳ කස්ටමර්ස්ලාව අපහසුතාවයට පත් නොකරම කඩේ මුදල් ප්‍රවාහය හොඳින් බලාගන්න පුළුවන් වෙන්න, CB POS හැම ණය ගිණුමක් ගැනම ප්‍රශ්න දෙකක් වෙන වෙනම පරීක්ෂා කරනවා.

ආරක්ෂාව / මේකෙන් බලන්නේ මොකක්ද / සකසන්නේ කොහෙන්ද / බලාගන්න තැන

ණය සීමාව / දැනට තියෙන මුළු හිඟ ණය, මේ කස්ටමර්ට ණය දෙන්න ඔයා අවසර දීපු උපරිම ගාණට වඩා වැඩිද කියලා. / පාරිභෝගිකයා අනුව (කඩේ පෙරනිමි සීමාව සැකසුම් → විකුණුම් & බදු ; 0 කියන්නේ ණය නැහැ). / POS Checkout එකේදී සහ පාරිභෝගික ණය වාර්තාව ඇතුළේ.

කල් පිරීම නිරීක්ෂණය / නොගෙවූ පරණම ණය බිලට, එයාගේ ගෙවීම් කාලයත් එක්ක බලද්දී දවස් කීයක් පහු වෙලාද කියලා. / පාරිභෝගිකයාගේ ගෙවීම් කාලය (දවස්): කොටුවෙන්. / කල් පිරුණු දවස් අනුව පෙළගැස්වූ පැහැර හැරුනු පාරිභෝගිකයෝ වාර්තාවේ.

## උදාහරණයක් — වෙනස් අවදානම් දෙකක්

පෙරේරා මහතා (කොන්ත්‍රාත්කරු) — ණය සීමාව Rs. 50,000.00 යි, ගෙවීම් කාලය දවස් 30 යි. ගිය සතියේ ගත්ත සිමෙන්ති වලට අද එයා Rs. 48,000.00 ක් ණයයි — බිල තාම කල් පිරිලා නැහැ , හැබැයි තව Rs. 5,000.00ක ණය බිලක් දැම්මොත් ණය සීමාව පනිනවා.

සිල්වා ටී රූම් — ණය සීමාව Rs. 20,000.00 යි, ගෙවීම් කාලය දවස් 14 යි. එයාලා ණය Rs. 4,500.00 ක් විතරයි, සීමාවට ගොඩක් අඩුයි — හැබැයි බිලට දවස් 38ක් පරණයි. ඒ නිසා පැහැර හැරුනු පාරිභෝගිකයෝ වාර්තාවේ උඩින්ම දවස් 24ක් කල් පිරිලා කියලා එයාලව පෙන්නනවා.

## 8.3 ආපසු ලැබෙන ගෙවීම් ආරක්ෂිතව සටහන් කරන්න

පුරුදු කස්ටමර් කෙනෙක් සල්ලි, චෙක් එකක් හෝ බැංකු ට්‍රාන්ස්ෆර් ස්ලිප් එකක් අරන් ආවම, පාරිභෝගික ලැයිස්තුවෙන් හෝ ලෙජරයෙන් ගෙවීම ලබාගන්න ඔබන්න.

- පාරිභෝගිකයා තෝරලා කවුළුව ඇතුළේ පෙන්නන එයාගේ දැනට තියෙන මුළු හිඟ: ගාණ තහවුරු කරගන්න.

- කොටසක් ගෙවන ගාණක් ටයිප් කරන්න, නැත්නම් මුළු ගාණම පියවන්න පූර්ණයෙන් ගෙවන්න ඔබන්න.

- මුදල්, කාඩ්පත්, බැංකු හුවමාරුව හෝ චෙක්පත් තෝරන්න (තවත් ණයකින් ණය ගෙවන්න බැරි වෙන්න CB POS ණය ක්‍රමය අවහිර කරනවා). චෙක් අංකය හෝ ට්‍රාන්ස්ෆර් යොමුව සහ කැමති නම් සටහනක් දාන්න.

- ගෙවීම වාර්තා කරන්න ඔබන්න. CB POS ලෙජර් සටහන ලියලා ඒ වෙලාවෙම ලබාගත හැකි ණය ගාණ යාවත්කාලීන කරනවා.

## 8.4 ලෝයල්ටි ලකුණු: වියදමට එකතු වෙයි, වට්ටමක් විදියට අඩු වෙයි

සැකසුම් → සිස්ටම් එක ඇතුළේ ලෝයල්ටි ඔන් කරලා තියෙනකොට, බිලට සම්බන්ධ කරපු පාරිභෝගිකයන්ට හැම වට්ටමක්ම සහ ලකුණු අඩු කිරීමක්ම කළාට පස්සේ ඉතුරු අවසාන බිල් මුදලට ( සැකසුම් → විකුණුම් & බදු ඇතුළේ දාපු අනුපාතයට අනුව) ඉබේම සම්පූර්ණ ලකුණු එකතු වෙනවා. ගෙවන වෙලාවට ලකුණු අඩු කිරීම ක්‍රියා කරන්නේ බිලට ලැබෙන ඇත්තම රුපියල් වට්ටමක් විදියට — බොරු ගෙවීම් ක්‍රමයක් විදියට නෙවෙයි.

- අවම සීමාව සහ උපරිමය: ලකුණු පාවිච්චි කරන්න කලින් කඩේ අවම ලකුණු සීමාව සපිරිලාද කියලා CB POS බලනවා, ඒ වගේම රුපියල් වට්ටම බිලේ මුළු ගාණට වඩා වැඩි නොවෙන්න වගබලා ගන්නවා.

- පිරිසිදු ආපසු හැරවීම්: විකුණුමක් රිෆන්ඩ් හෝ අවලංගු කළොත්, ලැබුණු ලකුණු ඉබේම අඩු වෙලා පාවිච්චි කරපු ලකුණු ආපහු පාරිභෝගිකයාගේ ශේෂයට යනවා (මුලින් පාවිච්චි කරපු ගාණට සීමා වෙලා).

- හොඳ හිතට වෙනස් කිරීම්: කළමනාකරුවන්ට පාරිභෝගිකයාගේ ලෙජරය ඇතුළේ ලකුණු වෙනස් කරන්න ඔබලා බෝනස් ලකුණු දෙන්න හෝ කලින් වෙච්ච වැරැද්දක් හේතුවක් දාලා නිවැරදි කරන්න පුළුවන්.

මීගමුව හාඩ්වෙයාර් ටිප් එකක්: කොන්ත්‍රාත්කරුවෙක්ගේ ගිණුමකට තොග මිල ලැයිස්තුවක් (9 පරිච්ඡේදය) සහ පැහැදිලි ණය සීමාවක් දාන්න. කැෂියර් F2 ඔබලා එයාගේ නම තෝරපු ගමන්ම තොග මිල ටික ඉබේම වැටෙනවා, ණය සීමාවත් ආරක්ෂා වෙනවා — කවුන්ටරේ කිසිම අපහසු අනුමාන කිරීමක් නැහැ.

මේ පරිච්ඡේදය සම්බන්ධ වෙන විදිය: ණය විකුණුම්, විශේෂ මිල ලැයිස්තු සහ ලෝයල්ටි ලකුණු සඳහා POS Checkout එකේදී ( F2 , 3 පරිච්ඡේදය) පාරිභෝගිකයන් සම්බන්ධ කරන්න. ස්ටේට්මන්ට් මෙතනින් ප්‍රින්ට් කරගන්න, සතියකට සැරයක් මුළු කඩේම ලැබිය යුතු ණය පාරිභෝගික ණය වාර්තාව සහ පැහැර හැරුනු පාරිභෝගිකයෝ (12 පරිච්ඡේදය) වාර්තා වලින් බලාගන්න.', 'published', '107', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-pricing-si', 'manual-pricing', 'si', (SELECT id FROM docs_categories WHERE slug='products-inventory'), 'pricing', 'මිල බලය — මිල ලැයිස්තු, තොග ගැලපුම්, මිල පුවරුව සහ ප්‍රවර්ධන', 'එළවළු, බිත්තර, මාළු, පොල්තෙල් මිල හැමදාම වගේ උදේට වෙනස් වෙනවා. තොග ගන්න හෝටල් අය විශේෂ මිල බලාපොරොත්තු වෙනවා. සෙනඟ අඩු හවස් වරුවට බේකරියේ පොඩි වට්ටමක් දාන්න ඕන වෙනවා. CB POS මේ ඔක්', 'එළවළු, බිත්තර, මාළු, පොල්තෙල් මිල හැමදාම වගේ උදේට වෙනස් වෙනවා. තොග ගන්න හෝටල් අය විශේෂ මිල බලාපොරොත්තු වෙනවා. සෙනඟ අඩු හවස් වරුවට බේකරියේ පොඩි වට්ටමක් දාන්න ඕන වෙනවා. CB POS මේ ඔක්කොම මෙවලම් තුන එකම වහලක් යටට ගේනවා — මිල ලැයිස්තු , F11 දෛනික මිල පුවරුව , සහ කාලසටහන් ප්‍රවර්ධන — හැම කැෂියර්ම හරිම මිලට බිල් දාන්න පැහැදිලි නීතිත් එක්ක.

## 9.1 මිල ලැයිස්තු සහ ආරක්ෂිත තොග ගැලපුම්

තොග ගැනුම්කරුවන්, හෝටල්, කාර්ය මණ්ඩලය හෝ VIP සාමාජිකයන් වගේ නිතර එන පාරිභෝගික කණ්ඩායම් වලට, නම තෝරපු ගමන්ම ක්‍රියාත්මක වෙන වෙනම මිල ගණන් දෙන්න මිල ලැයිස්තු පාවිච්චි කරන්න. කාලීන දීමනා වලට කැමති නම් පටන් ගන්න දිනය: සහ අවසන් වෙන දිනය: දාන්නත් පුළුවන්.

1 ක්‍රියාත්මක සහ දින දාපු ලැයිස්තු සයිඩ්බාර් එකේ නම් දාලා ලැයිස්තු හදන්න, ක්‍රියාත්මකයි ඔන්/ඕෆ් කරන්න, තාවකාලික දීමනා වෙලාවට ඉවර වෙන්න පටන් ගන්න/අවසන් දින දාන්න.

2 එක් එක් භාණ්ඩයේ විශේෂ මිල විශේෂ මිලක් දාන්න භාණ්ඩයක් උඩ දෙපාරක් ක්ලික් කරන්න (හෝ මිල දාන්න ඔබන්න). ආපහු සාමාන්‍ය සිල්ලර මිලට ගන්න විශේෂ මිල අයින් කරන්න ඔබන්න.

3 පෙරදසුනක් එක්ක තොග වශයෙන් සකසන්න ඇත්ත මිල ගණන් වෙනස් කරන්න කලින්ම, තෝරගත් අයිතම, එක ප්‍රවර්ගයක් හෝ සියලුම භාණ්ඩ ප්‍රතිශත වට්ටම (-%) , ස්ථාවර වට්ටම (- රු.) , ස්ථාවර මිල වැඩිවීම (+ රු.) , හෝ පිරිවැය මත ලාභ ආන්තිකය (පිරිවැය + %) වලින් වෙනස් කරලා බලන්න.

## වටකුරු කිරීමේ ක්‍රම

තොග වශයෙන් සකසන්න... ඇතුළේ රාක්ක ලේබල් ලස්සනට තියාගන්න වටකුරු කිරීමේ ක්‍රම හතරක් තියෙනවා:

- නිශ්චිත දශම 2 (නිවැරදි තොග ඉන්වොයිසි වලට).

- ළඟම ඇති Rs. 1.00 (සාමාන්‍ය දෛනික මුදල් මිලට).

- ළඟම ඇති Rs. 5.00 (කාර්යබහුල වෙළඳපොළක ඉතුරු සල්ලි දෙන්න ලේසියි).

- ආකර්ශනීය මිලකරණය (.99) (සිල්ලර රාක්ක වල ලස්සනට පේන්න).

පිරිවැයට අඩු වෙන එකෙන් ආරක්ෂාව: ගැලපීම් යොදන්න ඔබන්න කලින් පෙරදසුන වගුව බලන්න. අලුත් මිල ගත්ත මිලට වඩා අඩු වෙන හැම භාණ්ඩයකම පැහැදිලිව පිරිවැයට අඩුයි (−Rs. X) කියලා අනතුරු ඇඟවීමක් වැටෙනවා. ඒ නිසා කවදාවත් නොදැනුවත්වම පාඩුවට විකිණෙන්නේ නැහැ.

## 9.2 තත්පර 30න් උදේ මිල අප්ඩේට් — දෛනික මිල පුවරුව ( F11 )

එළවළු, බිත්තර, මාළු, ගෑස්, සිමෙන්ති වගේ නිතර මිල වෙනස් වෙන භාණ්ඩ වලට, භාණ්ඩ සංස්කාරකය (5 පරිච්ඡේදය) ඇතුළේ නිතර මිල වෙනස් වේ (මිල පුවරුව) ටික් කරලා තියන්න. හැමදාම උදේට POS කවුන්ටරේ ඉඳන්ම F11 එබුවම ඔක්කොම මිල එකට වෙනස් කරන්න පුළුවන් ලස්සන වගුවක් ඇරෙනවා ( සැකසුම් → විශේෂාංග වලින් ඔන් කරලා තියෙන, මිල වෙනස් කරන්න පුළුවන් ටර්මිනල් වල වැඩ කරනවා).

## 9.3 කාලසටහන් ප්‍රවර්ධන සහ “හොඳම මිල” නීතිය

උත්සව සති අන්ත වලට, ක්ලියරන්ස් දීමනා වලට හෝ සෙනඟ අඩු හවස් වරුවට ප්‍රවර්ධන කළමනාකරණය යටතේ කාල සීමාවක් දාලා කැම්පේන් හදන්න. හැම ප්‍රවර්ධනයක්ම සියලුම අයිතම වලට හෝ එක කාණ්ඩයකට දාන්න, තෝරපු දවස් වලට සීමා කරන්න ( සියලු දින , සතියේ දින , සති අන්තය කෙටි බොත්තම් තියෙනවා), ඒ වගේම දවසේ නිශ්චිත වේලාවකට සීමා කරන්නත් පුළුවන් (රෑට පැතිරෙන 22:00 සිට 04:00 වගේ වේලාවන් ඇතුළුව).

1 ඉක්මන් ඔන්/ඕෆ් පාලනය දින හෝ කාණ්ඩ සැකසුම් මකන්නේ නැතුවම, එක ස්විච් එකකින් ඕනෑම ප්‍රවර්ධනයක් නවත්තන්න හෝ ආපහු පටන් ගන්න.

2 කාලසටහන සහ විෂය පථය දෛනික වේලාව (හෝ දවස පුරා ), පටන් ගන්න/අවසන් වේලාවන් සහ මුළු කඩේටමද නැත්නම් එක කාණ්ඩයකටද කියලා පැහැදිලිව බලාගන්න.

3 තත්ත්ව ලේබල එන්න යනවා , කල් ඉකුත් වුනා , සහ තාම සහාය නොදෙන පරණ ප්‍රවර්ධන වර්ග පැහැදිලි ලේබල් වලින් පෙන්නනවා.

## මිල ලැයිස්තු සහ ප්‍රවර්ධන එකට වැඩ කරන හැටි — හොඳම මිල නීතිය (පෙරනිමිය)

පෙරනිමියෙන් CB POS පාවිච්චි කරන්නේ හොඳම මිල මාදිලිය ( සැකසුම් → විකුණුම් & බදු ඇතුළේ ප්‍රවර්ධන සහ මිල ලැයිස්තු එකතු කරන්න (Stack) අක්‍රිය කරලා තියෙන්නේ). පාරිභෝගිකයාට ඉබේම ලැබෙන්නේ අඩුම එක මිල විතරයි — නොදැනුවත්වම වට්ටම් දෙකක් එකට වැටෙන්නේ නැහැ:

පිටි මල්ලක සාමාන්‍ය මිල Rs. 1,000.00 යි කියමු. හෝටල් ගැනුම්කරුගේ තොග මිල ලැයිස්තුවෙන් ඒක Rs. 920.00 යි. සිකුරාදා හවස 10% Happy Hour ප්‍රවර්ධනයෙන් සිල්ලර මිල Rs. 900.00 ට බහිනවා.

හොඳම මිල මාදිලියේදී , එයා ගෙවන්නේ Rs. 900.00 යි (Rs. 1,000, Rs. 920, Rs. 900 අතරින් අඩුම ගාණ). ඔයා සැකසුම් වලින් Stack ඔන් කළොත් විතරයි, Rs. 920 ලැයිස්තු මිලෙන් තව 10%ක් අඩු වෙලා Rs. 828.00 වෙන්නේ.

පරණ BOGO ප්‍රවර්ධන ගැන අවංක සටහනක් (v1.5.0): v1.5.0 අනුවාදයේ අලුත් ප්‍රවර්ධන වලට සහාය දෙන්නේ ප්‍රතිශතය සහ නියත මුදල වට්ටම් වලට විතරයි. පරණ එකක් ගන්න එකක් ෆ්‍රී (Buy One Get One) සටහන් ඉතිහාසය නැති නොවෙන්න පේන්න තියෙනවා, හැබැයි ඒවායේ යෙදෙන්නේ නැහැ (මේ වර්ගය තාම වැඩ කරන්නේ නැහැ) කියලා වැටෙනවා, කවුන්ටරේදී ඉබේම යෙදෙන්නෙත් නැහැ. ප්‍රවර්ධන දෙකක් එකම වෙලාවට වැටුණොත්, CB POS හැම වෙලාවෙම පාරිභෝගිකයාට අඩුම මිල තෝරලා දෙනවා, සේව් කරද්දීත් අනතුරු අඟවනවා.

කොළඹ බේකරියක උපක්‍රමයක්: පාන් සහ පේස්ට්‍රි කාණ්ඩයට සියලු දින වල 18:30 සිට 20:30 දක්වා බේකරි හවස 20% Off ප්‍රවර්ධනයක් හදලා තියන්න. කඩේ වහන්න කලින් ඉතුරු බනිස් ටික ඉක්මනින්ම විකිණෙනවා, කැෂියර්ට ඔළුවෙන් ගණන් හදන්න ඕනෙත් නැහැ.

මේ පරිච්ඡේදය සම්බන්ධ වෙන විදිය: පාරිභෝගික මිල ලැයිස්තු සහ ප්‍රවර්ධන POS Checkout (3 පරිච්ඡේදය) ඇතුළේ නිහඬවම ගණනය වෙනවා. අප්ඩේට් කරපු දෛනික මිල පුවරුව අයිතම කෙලින්ම ලේබල් මුද්‍රණය (5 පරිච්ඡේදය) වෙත යනවා. අඩු කරපු හැම රුපියලක්ම වට්ටම් සහ මිල වෙනස්කම් (12 පරිච්ඡේදය) වාර්තාවට එකතු වෙනවා.', 'published', '108', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-warranty-claims-si', 'manual-warranty-claims', 'si', (SELECT id FROM docs_categories WHERE slug='warranty'), 'warranty-claims', 'වගකීම්, අනුක්‍රමික අංක, හිමිකම් පුවරුව සහ දීර්ඝ කළ සැලසුම්', 'බ්ලෙන්ඩරයක් හරි ෆෝන් එකක් හරි අරන් මාස අටකින් කස්ටමර් කෙනෙක් ආපහු ආවම, මැකුණු කොළ කෑලි හොය හොය ඉන්න එක කාලයත් නාස්තියක්, හිතවත්කමත් නැති වෙන වැඩක්. සැකසුම් → විශේෂාංග ඇතුළේ වගකීම් ', 'බ්ලෙන්ඩරයක් හරි ෆෝන් එකක් හරි අරන් මාස අටකින් කස්ටමර් කෙනෙක් ආපහු ආවම, මැකුණු කොළ කෑලි හොය හොය ඉන්න එක කාලයත් නාස්තියක්, හිතවත්කමත් නැති වෙන වැඩක්. සැකසුම් → විශේෂාංග ඇතුළේ වගකීම් සහ අලුත්වැඩියා (සහ අනුක්‍රමික / IMEI අංක සටහන් කිරීම ) ඔන් කරගත්තම, බිල දාන වෙලාවෙම පොරොන්දුව ස්ථිරව සේව් වෙනවා, F9 ඔබලා තත්පර දෙකෙන් ඕනම එකක් හොයාගන්න පුළුවන්, අලුත්වැඩියාවක් හරි සැපයුම්කරු RMA එකක් හරි ආපහු භාරදෙන තැන දක්වාම බලාගන්නත් පුළුවන්.

## 10.1 නැවත පාවිච්චි කරන වගකීම් ප්‍රතිපත්ති සහ ස්ථිර ස්නැප්ෂොට් පොරොන්දුව

වගකීම් ප්‍රතිපත්ති යටතේ ඔයාගේ සාමාන්‍ය වගකීම් සැකිලි එක පාරක් හදාගන්න. හැම ප්‍රතිපත්තියකම ඉංග්‍රීසි, සිංහල, දෙමළ නම්, කාලය (දින, මාස, හෝ වසර), ප්‍රතිකාරය ( අලුත්වැඩියාව හෝ ආදේශනය , අලුත්වැඩියාව පමණි , ආදේශනය පමණි , හෝ මුදල් ආපසු ගෙවීම ), සපයන්නාගේ විස්තර සහ වතුර/භෞතික හානි වගේ බැහැර කිරීම් සේව් වෙනවා. විකුණුම ඉවර වුණ ගමන්ම CB POS ඒ කොන්දේසි ටික ස්ථිරව ස්නැප්ෂොට් එකක් විදියට කස්ටමර්ගේ වගකීම් සටහනේ ලියනවා — ඒ නිසා ලබන අවුරුද්දේ ප්‍රතිපත්තිය වෙනස් කළත් ගිය අවුරුද්දේ දුන්න පොරොන්දුව කවදාවත් කැඩෙන්නේ නැහැ.

1 ප්‍රතිපත්ති වර්ග තුන කඩෙන්ම කරන අලුත්වැඩියා වලට කඩේ වගකීම , බ්‍රෑන්ඩ්/ඒජන්ට් ආවරණයට නිෂ්පාදක වගකීම , සහ මුදල් ගෙවා ගන්න අමතර කාලයට දීර්ඝ කළ වගකීම පාවිච්චි කරන්න.

2 AFTER_BASE දීර්ඝ කළ නීතිය මුදල් ගෙවා ගන්න දීර්ඝ කළ සැලසුම් පෙරනිමියෙන්ම AFTER_BASE විදියට වැඩ කරනවා. ඒ කියන්නේ අමතර ආවරණය පටන් ගන්නේ මූලික වගකීම ඉවර වුණාට පස්සෙයි , එක උඩ එක වැටිලා දවස් නාස්ති වෙන්නේ නැහැ.

3 ස්නැප්ෂොට් කළ බැහැර කිරීම් එක පාරක් ටයිප් කරපු කොන්දේසි ඉබේම ප්‍රින්ට් කරන වගකීම් කාඩ් වල, සෙවීම් වල සහ අදාළ තැන්වල නීතිමය බදු ඉන්වොයිසි වලත් පෙන්නනවා.

## උදාහරණයක් — AFTER_BASE ඔයාගේ පොරොන්දුව රකින හැටි

කස්ටමර් කෙනෙක් 2026 මාර්තු 1 වෙනිදා මාස 12 නිෂ්පාදක වගකීමක් තියෙන රයිස් කුකර් එකක් ගන්නවා ( 2027 පෙබරවාරි 28 දක්වා වලංගුයි), ඒ එක්කම මුදල් ගෙවලා මාස 12 දීර්ඝ කළ වගකීම් සැලැස්මකුත් ගන්නවා.

දීර්ඝ කළ ප්‍රතිපත්තිය AFTER_BASE පාවිච්චි කරන නිසා, පළවෙනි අවුරුද්ද එක්ක එක දවසක්වත් නාස්ති වෙන්නේ නැහැ. ඒක පටන් ගන්නේ 2027 මාර්තු 1 වෙනිදා ඉඳන් 2028 පෙබරවාරි 29 දක්වා — සම්පූර්ණ අවුරුදු දෙකක ආරක්ෂාවක්.

## 10.2 හිමිකම් පුවරුවේ අලුත්වැඩියා සහ සැපයුම්කරු RMA නිරීක්ෂණය

කස්ටමර්ගේ කිසිම බඩුවක් කඩේ පිටිපස්සේ රාක්කයක හරි බෙදාහරින්නාගේ WhatsApp චැට් එකක් ඇතුළේ හරි අතුරුදහන් වෙන්න බැහැ. වගකීම් හිමිකම් පුවරුව සරල master-detail සැලසුමකින් ආවරණ ලේබල ( වගකීම් ආවරණය සහිතයි vs. වගකීම් රහිත / ගාස්තු අයවේ ) සහ භාරගත් තැන ඉඳන් ආපහු දෙන තැන දක්වා පැහැදිලි කාලරේඛාවක් පෙන්වනවා.

1 පෝලිම් පෙරහන් පරක්කු වෙන බෙදාහරින්නන්ට වෙලාවට කෝල් කරලා අහන්න කෙලින්ම විවෘත හිමිකම් , සැපයුම්කරු වෙත , හෝ සැපයුම්කරු ළඟ (දින 14ට වැඩි) ට යන්න.

2 සම්පූර්ණ විස්තර පැනලය කස්ටමර්ගේ දුරකථන අංකය, හරිම අනුක්‍රමික/IMEI අංකය, කියපු දෝෂය, සැපයුම්කරු RMA යොමුව සහ පියවරෙන් පියවර සම්පූර්ණ ඉතිහාසය බලන්න.

3 තොගයට ආරක්ෂිත විසඳුම තොගයෙන් ආදේශ කරන්න තෝරපු ගමන්, CB POS ඉබේම ඒ ප්‍රමාණය තොගයෙන් අඩු කරලා නිවැරදි StockMovement එකක් ලියනවා.

හිමිකම් තත්ත්වය / කඩේ ඇතුළේ මේකේ තේරුම / ඊළඟට සාමාන්‍යයෙන් කරන දේ

INTAKE / කස්ටමර් භාණ්ඩය භාර දුන්නා; දෝෂ සටහන් ලියලා භාරගැනීමේ රිසිට් එක ප්‍රින්ට් කළා. / පරීක්ෂාවට යොමු කරන්න, සැපයුම්කරුට යවන්න හෝ බැහැර කළ එකක් නම් ප්‍රතික්ෂේප කරන්න.

IN_INSPECTION / ඔයාගේ කාර්මිකයා දෝෂය ඇත්ත එකක්ද නැත්නම් වතුර/භෞතික හානියක්ද කියලා බලනවා. / බෙදාහරින්නාට යවන්න, කඩේම හදලා විසඳන්න, හෝ හේතුව දාලා ප්‍රතික්ෂේප කරන්න.

SUPPLIER_DISPATCHED / අලුත්වැඩියාවට හෝ මාරු කරගන්න බ්‍රෑන්ඩ් ඒජන්ට්ට හරි බෙදාහරින්නාට හරි යවලා තියෙනවා. / ආපහු එනකම් සැපයුම්කරු ළඟ (දින 14ට වැඩි) පෙරහන බලාගෙන ඉන්න.

SUPPLIER_RETURNED / භාණ්ඩය ආපහු කඩේට ආවා; සැපයුම්කරුගේ ක්‍රෙඩිට් හෝ අලුත්වැඩියා වියදම සටහන් කළා. / අවසාන ප්‍රතිඵලය සටහන් කරලා RESOLVED වලට මාරු කරන්න.

RESOLVED / අලුත්වැඩියා කළා, තොගයෙන් මාරු කළා, හෝ මුදල් ආපසු දුන්නා. වගකීම් රහිත නම් පාරිභෝගික ගාස්තුව සටහන් කළා. / භාණ්ඩය ගෙනියන්න කස්ටමර්ට කෝල් කරන්න.

COLLECTED / කස්ටමර් භාණ්ඩය භාරගත්තා, හිමිකම පිළිවෙළට අවසන්. / සම්පූර්ණයි (හිමිකම් ලේඛනය සහ වියදම් වාර්තා වල තැන්පත් වෙනවා).

## 10.3 තත්පර දෙකේ කවුන්ටර් සෙවීම ( F9 ) සහ අනුක්‍රමික අංක නිවැරදි කිරීම්

හවස කලබල පෝලිමක් මැද්දේ වුණත් POS Checkout එකේ ඕන තැනක F9 ඔබලා වගකීම් සෙවීම සහ තත්ත්වය අරින්න. කර්සරය කෙලින්ම සෙවුම් කොටුවට වැටෙන නිසා, පෙට්ටියේ තියෙන අනුක්‍රමික/IMEI බාර්කෝඩ් එක කෙලින්ම ස්කෑන් කරන්න — නැත්නම් රිසිට් අංකය, වගකීම් අංකය, කස්ටමර්ගේ නම හෝ දුරකථන අංකය ටයිප් කරන්න.

විගණනය කරන සීරියල් නිවැරදි කිරීම්: කලබලේට බිල දාද්දී IMEI එකේ එක ඉලක්කමක් වැරදුණාද? අවසර තියෙන කළමනාකරුවන්ට වගකීම් සෙවීම ඇතුළෙන්ම ඒ අංකය නිවැරදි කරන්න පුළුවන්. හැබැයි CB POS ඒකට පැහැදිලි ලිඛිත හේතුවක් ඉල්ලනවා ( “විකිණීමේදී වැරදියට ඇතුළත් කළ අනුක්‍රමික අංකය නිවැරදි කිරීම” වගේ), ඒ වගේම පරණ අංකයයි අලුත් අංකයයි දෙකම Audit Log එකේ සටහන් කරනවා.

සරල පුරුද්දක්: සැකසුම් → රිසිට් → දර්ශනය ඇතුළේ වගකීම් කාඩ්පත් මුද්‍රණය ගෙවීමෙන් පසු විමසන්න හෝ සෑමවිටම මුද්‍රණය කරන්න කියලා දාන්න. ඊට පස්සේ හැම මාසෙම කල් ඉකුත්වන වගකීම් වාර්තාව බලලා, ආවරණය ඉවර වෙන්න කලින් සතුටු කස්ටමර්ස්ලාව මතක් කරන්න.

මේ පරිච්ඡේදය සම්බන්ධ වෙන විදිය: ප්‍රතිපත්ති භාණ්ඩ වලට හෝ කාණ්ඩ වලට සම්බන්ධ කරන්නේ තොග කළමනාකරණය (5 පරිච්ඡේදය) ඇතුළේ. සීරියල්/IMEI අංක ගන්නේ POS Checkout (3 පරිච්ඡේදය) වෙලාවෙදි. වගකීම් ආවරණ සහ අලුත්වැඩියා වියදම් හිමිකම් ලේඛනය සහ හිමිකම් වියදම් විශ්ලේෂණය ඇතුළු වගකීම් වාර්තා 5කට (12 පරිච්ඡේදය) යනවා.', 'published', '109', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-invoices-si', 'manual-invoices', 'si', (SELECT id FROM docs_categories WHERE slug='receipts'), 'invoices', 'ලේඛන බ්‍රව්සරය, කෝටේෂන් සහ 2026 නීතිමය VAT බදු ඉන්වොයිසි', 'ඔයාගේ කඩෙන් හැදුණ හැම රිසිට් එකක්ම, කෝටේෂන් එකක්ම, මිලදී ගැනීමේ සටහනක්ම සහ අවලංගු කළ බිලක්ම හොයන්න ලේසි එකම ලේඛන බ්‍රව්සරය ඇතුළට එකතු වෙනවා. VAT ලියාපදිංචි ව්‍යාපාර වලට, ශ්‍රී ලංකා', 'ඔයාගේ කඩෙන් හැදුණ හැම රිසිට් එකක්ම, කෝටේෂන් එකක්ම, මිලදී ගැනීමේ සටහනක්ම සහ අවලංගු කළ බිලක්ම හොයන්න ලේසි එකම ලේඛන බ්‍රව්සරය ඇතුළට එකතු වෙනවා. VAT ලියාපදිංචි ව්‍යාපාර වලට, ශ්‍රී ලංකාවේ 2002 අංක 14 දරන VAT පනත (20 වන වගන්තිය) සහ 2026 ගැසට් නීති වලට ගැළපෙන විදියට, හිඩැස් නැති අනුක්‍රමික අංක, දැඩි [ ORIGINAL ] / [ COPY ONLY ] මුද්‍රා සහ ඉතා පැහැදිලි සිංහල/දෙමළ vector අකුරු එක්ක නීතිමය A4 PDF බදු ඉන්වොයිසිත් CB POS හදනවා.

## 11.1 එකම ලේඛන බ්‍රව්සරය පාවිච්චි කරන හැටි

ඔයාගේ සම්පූර්ණ ලේඛන ඉතිහාසය සරල master-detail තිරයකින් බලන්න සයිඩ්බාර් එකෙන් ලේඛන අරින්න. වම් පැත්තේ ලැයිස්තුවේ ඊතල යතුරු (Arrow keys) වලින් උඩට පහළට යද්දී, අයිතම, බදු ගණන්, ගෙවීම්, සටහන් සහ පාර්ශ්ව විස්තර දකුණු පැත්තේ ඒ වෙලාවෙම අප්ඩේට් වෙනවා.

1 වර්ගය, තත්ත්වය & දින පෙරහන් වර්ගය: ( සියල්ල , විකුණුම් , මිලදී ගැනීම් , කෝටේෂන් ), තත්ත්වය: ( සම්පූර්ණ , අවලංගු , කටු සටහන , කෝටේෂන් , කල් ඉකුත් වුනා , පරිවර්තනය උනා ), සහ සිට: / දක්වා: දින වලින් ඉක්මනින් පෙරාගන්න.

2 සජීවී විස්තර පැනලය පොප්-අප් වින්ඩෝ අරින්නේ නැතුවම හැම අයිතමයක්ම, ඒකක මිල, වට්ටම, VAT (18%), SSCL (2.5%), ශුද්ධ ආදායම, කල් ඉකුත්වන දිනය සහ ගෙවීම් ක්‍රමය බලාගන්න.

3 සෘජු ක්‍රියාමාර්ග යළි මුද්‍රණය , විකුණුමකට හරවන්න (කෝටේෂන් වලට), ආපසු ගෙවන්න , අවලංගු කරන්න , හෝ මාරු කරන්න (වෙනත් ක්‍රියාකාරී පරිශීලකයෙක්ට ඇණවුම මාරු කරන්න) ක්ලික් කරන්න.

ලේඛන වර්ගය / මේක පාවිච්චි කරන්නේ මොකටද / සාමාන්‍ය තත්ත්වයන් / ප්‍රධාන ක්‍රියා

විකුණුම් (රිසිට් සහ බිල්) / ඉවර කරපු කවුන්ටර් බිල්, මුල් විකුණුමට සම්බන්ධ ආපසු ගෙවීම් සහ අවලංගු කරපු බිල්. / Completed , Void / යළි මුද්‍රණය, ආපසු ගෙවන්න, අවලංගු කරන්න, මාරු කරන්න.

මිලදී ගැනීම් (GRN සටහන්) / සැපයුම්කරුවන්ගෙන් ලැබුණු බඩු වල සටහන්, ඉන්වොයිස් යොමු සහ එකතු. / Completed , Draft / අයිතම, පිරිවැය එකතු සහ සැපයුම්කරු සබැඳිය බලන්න.

කෝටේෂන් (Proforma) / පාසල්, කාර්යාල, කොන්ත්‍රාත්කරුවන් හෝ තොග ගැනුම්කරුවන්ට දෙන නිල මිල ගණන්. / Quote , Converted , Expired / + අලුත් කෝටේෂන් එකක් , යළි මුද්‍රණය, POS කරත්තයට විකුණුමකට හරවන්න .

## 11.2 2026 නීතිමය VAT බදු ඉන්වොයිසි

සැකසුම් → විකුණුම් & බදු ඇතුළේ VAT ඔන් කරලා, කඩේ ඉලක්කම් 9 TIN අංකයත් දාලා තියෙනකොට, බිල දාද්දී නිල වැට් බදු ඉන්වොයිසියක් නිකුත් කරන්න ටික් කළාම දැඩි ශ්‍රී ලාංකික IRD නීති වලට අනුකූල A4 බදු ඉන්වොයිසියක් හැදෙනවා.

## හිඩැස් නැති අනුක්‍රමික ආකෘතිය: YYMMM_QQQQ_XXXXX

හැම බදු ඉන්වොයිසියකටම ඩේටාබේස් එකෙන් ලොක් කරපු, මාසිකව මුල ඉඳන් යන හිඩැස් නැති අංකයක් ලැබෙනවා:

- YYMMM — ඉලක්කම් 2ක අවුරුද්ද සහ වෙනස් නොවන ඉංග්‍රීසි අකුරු 3ක මාසය (උදා: 26DEC ).

- QQQQ — ඔයාගේ රෙජිස්ටරයේ අනන්‍ය ටර්මිනල් අංකය ( සැකසුම් → ලේඛන වලින් දානවා, උදා: MAIN හෝ TERM01 ).

- XXXXX — හැම මාසෙම මුල ඉඳන් පටන් ගන්න ඉලක්කම් 5ක අනුක්‍රමික අංකය (උදා: 00042 ).

- ක්‍රෙඩිට් නෝට්: බදු ඉන්වොයිසියකට ආපසු ගෙවීමක් කළොත් ඉබේම CN_ මුලට එකතු වෙනවා (උදා: CN_26DEC_TERM01_00001 ).

## [ ORIGINAL ] vs. [ COPY ONLY ] ආරක්ෂාව

ඔයාගේ විගණන වාර්තා පිරිසිදුව තියාගන්න, එක ORIGINAL පිටපතක් විතරක් නිකුත් කරන නීතිය CB POS ඉබේම රකිනවා:

- පළවෙනි සාර්ථක ප්‍රින්ට් එකට හෝ PDF අපනයනයට විතරයි [ ORIGINAL ] මුද්‍රාව වැදිලා original_printed_at සේව් වෙන්නේ.

- PDF එක සේව් කරද්දී ඩිස්ක් එකේ දෝෂයක් ආවොත්, ORIGINAL අවස්ථාව නාස්ති වෙන්නේ නැහැ — ෆෝල්ඩරේ හරි ප්‍රින්ටරේ හරි හදලා ආපහු උත්සාහ කරන්න පුළුවන්.

- ඊට පස්සේ ගන්න හැම පිටපතකම ඉබේම [ COPY ONLY ] කියලා වැදිලා, ප්‍රින්ට් කරපු වාර ගණනත් සටහන් වෙනවා.

## අනිවාර්ය ගැනුම්කරු පරීක්ෂාව සහ දින 28 සීමාව

නීතිමය බදු ඉන්වොයිසියක් නිකුත් කරන්න කලින් CB POS ගැනුම්කරුගේ විස්තර තුනක් අනිවාර්යයෙන් බලනවා: නම , ලිපිනය , සහ හරියටම ඉලක්කම් 9ක TIN අංකය (ඉලක්කම් විතරයි). ඒ වගේම මුල් විකිණුම් දිනයේ ඉඳන් දින 28ක නීතිමය කාල සීමාව ඇතුළත බදු ඉන්වොයිසිය නිකුත් කරන්න ඕනේ. හදන හැම A4 PDF එකකම නිකුත් කළ දිනය, සැපයූ දිනය, අයිතම අනුව වටිනාකම්, VAT/SSCL බෙදීම, ගෙවීම් ක්‍රමය, අදාළ නම් වගකීම් ස්නැප්ෂොට් එක, අත්සන් කොටු සහ අවම වශයෙන් අවුරුදු 5ක් වාර්තා තියාගන්න කියන සිහිකැඳවීමත් තියෙනවා.

පැහැදිලි සිංහල & දෙමළ Vector PDF: බොඳ වෙච්ච ස්ක්‍රීන්ෂොට් වෙනුවට, CB POS සිංහල සහ දෙමළ (தமிழ்) අකුරු හදන්නේ HarfBuzz + Noto Sans vector glyphs හරහා. ඒ නිසා නම්, ලිපින සහ අයිතම කොච්චර zoom කළත් කැපිලා යන්නේ නැතුව පැහැදිලිව තියෙනවා, PDF එක ඇතුළේ search කරන්නත් පුළුවන්, පොඩි ෆයිල් එකක් නිසා ඉක්මනින් ඊමේල් කරන්නත් පුළුවන්.

ටර්මිනල් කිහිපයක් තියෙන කඩවලට ආරක්ෂක නීතිය: LAN Sync හෝ PostgreSQL එක්ක පරිගණක දෙකක් හෝ වැඩි ගාණක් පාවිච්චි කරනවාද? සැකසුම් → ලේඛන ඇතුළේ හැම රෙජිස්ටරයකටම වෙනස් ටර්මිනල් අංකයක් දාන්න (උදා: TERM01 , TERM02 ). එතකොට ටිල් අතර අංක එකිනෙක හැප්පෙන්නේ නැහැ, හැම බදු ඉන්වොයිසි පෙළක්ම පිරිසිදුව සහ හොයාගන්න ලේසියෙන් තියෙනවා.

මේ පරිච්ඡේදය සම්බන්ධ වෙන විදිය: ඉන්වොයිසි සහ කෝටේෂන් පටන් ගන්නේ POS Checkout (3 පරිච්ඡේදය) වලින් හෝ මෙතන + අලුත් කෝටේෂන් එකක් ඔබලා. බදු ඉන්වොයිසි එකතු, ක්‍රෙඩිට් නෝට් සහ මිලදී ගැනීම් (7 පරිච්ඡේදය) වල Input VAT ඔක්කොම බදු වගකීම් වාර්තාව සහ බදු ගොනු කිරීමේ සාරාංශය (12 පරිච්ඡේදය) ඇතුළේ එකට ගැලපෙනවා.', 'published', '110', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-reports-si', 'manual-reports', 'si', (SELECT id FROM docs_categories WHERE slug='reports'), 'reports', 'ඔයාගේ ගණන් හිලව් හරියටම දැනගන්න: වාර්තා මධ්‍යස්ථානය සහ වාර්තා 23', 'මාසේ අන්තිමට ගොඩක් කඩේ අයිතිකාරයෝ මුළු ඉරිදා දවසම නාස්ති කරගන්නේ කඩදාසි බිල් ටික spreadsheet එකකට කොපි කරන්න. CB POS එකෙන් ඒ කරදරේ සම්පූර්ණයෙන්ම ඉවරයි. කළමනාකරණය → වාර්තා ඇතුළේ, හැ', 'මාසේ අන්තිමට ගොඩක් කඩේ අයිතිකාරයෝ මුළු ඉරිදා දවසම නාස්ති කරගන්නේ කඩදාසි බිල් ටික spreadsheet එකකට කොපි කරන්න. CB POS එකෙන් ඒ කරදරේ සම්පූර්ණයෙන්ම ඉවරයි. කළමනාකරණය → වාර්තා ඇතුළේ, හැමදාම ඔයාට අහන්න තියෙන විකුණුම්, තොග, බදු, ණය, විගණන සහ වගකීම් ගැන ප්‍රශ්න වලට තත්පර කීපයකින් උත්තර දෙන සූදානම් වාර්තා 23ක් තියෙනවා — සජීවී ෆිල්ටර්, ප්‍රින්ට් කරපු පැක්, Excel ගොනු සහ කෙලින්ම ඊමේල් යැවීමේ පහසුකමත් එක්කමයි.

## 12.1 වාර්තා මධ්‍යස්ථානය ඇතුළේ තියෙන දේවල්

ඔයා වාර්තා තිරය ඇරියම, කඩේ වැඩවලට හරියන පිළිවෙළකට කාඩ් වලින් සකසපු ලස්සන ලැයිස්තුවක් පෙන්නනවා. English, සිංහල, தமிழ் කොයි භාෂාවට මාරු කළත් මේ පිළිවෙළ වෙනස් වෙන්නේ නෑ: විකුණුම් → තොග → මූල්‍ය → විගණනය → වගකීම් සහතික .

උඩ තියෙන සෙවුම් කොටුවෙන් ඕනම වාර්තාවක නම ටයිප් කරලා එකපාරටම ඒකට යන්න පුළුවන්. හැමදාම බලන වාර්තාවක් නම්, ඒ කාඩ් එකේ කෙළවරේ තියෙන පොඩි තරු ලකුණ ක්ලික් කරලා තිරයේ උඩම තියෙන ප්‍රියතම කොටසට පින් කරගන්න. ඔයා ඕෆ් කරලා තියෙන විශේෂාංග වලට අදාළ වාර්තා — උදාහරණයක් විදිහට ණය පොත, වගකීම් හෝ VAT වාර්තා — ඔයා ඒවා ඔන් කරනකම් පිළිවෙළට හැංගිලා තියෙනවා. ඒ නිසා ඔයාගේ සේවකයින්ට පේන්නේ කඩේ ඇත්තටම පාවිච්චි කරන දේවල් විතරයි.

## 12.2 Auto-Run ෆිල්ටර්, මුළු එකතු සහ වේගවත් වැඩ කිරීම

හැම වාර්තාවක්ම ඇරෙන්නේ දිග වගු ඇහැට අමාරුවක් නැතුව කියවන්න හදපු පුළුල් තිරයක. වෙනම “Generate” බොත්තමක් හොය හොය ඉන්න ඕන නෑ. දින පරාසයක්, කැෂියර් කෙනෙක්, කාණ්ඩයක් හෝ සැපයුම්කරුවෙක් මාරු කරපු ගමන්, වාර්තාව පසුබිමෙන් ඉබේම ආයෙත් run වෙනවා — අවුරුද්දක බිල් තිබුණත් තිරය හිර වෙන්නේ නෑ.

වගුවට උඩින් තියෙන KPI කාඩ් වලින් පෙන්නන්නේ තිරයේ පේන පිටුවේ විතරක් නෙවෙයි, ෆිල්ටර් කරපු සියලුම වාර්තාවල මුළු එකතුව. වගුවට යටින් තියෙන මුළු එකතු පේළිය ඔයා පහළට scroll කරද්දිත් එහෙමම පේන්න තියෙනවා. පොඩි ලැප්ටොප් තිර වල වුණත් දෙපැත්තට scroll කරන එක ලේසියි, රුපියල් ගණන්, ප්‍රමාණ සහ ප්‍රතිශත එක කෙළින් තියෙන නිසා එක බැල්මෙන් තේරෙනවා.

1 Auto-Run ෆිල්ටර්: දින පරාස, කැෂියර්, කාණ්ඩ හෝ සැපයුම්කරු වෙනස් කරලා වගුව එකපාරටම අප්ඩේට් වෙන හැටි බලන්න.

2 KPI කාඩ් තීරුව: තිරයේ පේන පිටුව විතරක් නෙවෙයි, ෆිල්ටර් කරපු මුළු ප්‍රතිඵලයේම එකතුව ගණන් හදලා පෙන්නනවා.

3 පහළින් රැඳෙන එකතු පේළිය: පේළි සිය ගාණක් පහළට scroll කරද්දිත් මුළු එකතුව හැමවෙලේම යට කෙළවරේ පේන්න තියෙනවා.

4 එක ක්ලික් එකෙන් පිටතට යවන්න: ෆිල්ටර් කරගත්ත වාර්තාව කෙලින්ම ප්‍රින්ටරයට, Corporate Navy PDF, Excel ( .xlsx ) හෝ ඊමේල් එකකට යවන්න.

## 12.3 සම්පූර්ණ වාර්තා 23 පිළිබඳ විස්තරය

හැම වාර්තාවක්ම ලොග් වෙලා ඉන්න පරිශීලකයාගේ අවසර අනුව පරීක්ෂා වෙනවා. ඔයා අවසර දුන්නොත් විතරක් කැෂියර්වරුන්ට දෛනික වාර්තා බලන්න පුළුවන්; ලාභ ප්‍රතිශත සහ බදු වාර්තා වගේ රහස්‍ය දේවල් අයිතිකරුට සහ කළමනාකරුවන්ට විතරක් සීමා වෙලා තියෙනවා.

# / වාර්තාවේ නම / උත්තර දෙන ප්‍රශ්නය / බලන්න ඕන වෙලාව / අවසර / විශේෂාංගය

විකුණුම් වාර්තා (6)

1 / දිනපතා විකුණුම් සාරාංශය

daily_sales_summary / හැමදාම කඩෙන් කොච්චර ආදායමක් ආවද, ඉවර කරපු බිල් කීයක් දැම්මද? / හැමදාම හවස / හැමවෙලේම · view_sales

2 / කාණ්ඩය අනුව විකුණුම්

sales_by_category / වැඩිම ආදායමක් ගේන්නේ කොයි කාණ්ඩයෙන්ද, අඩු වේගෙන් යන්නේ කොයිවද? / සතියකට / මාසෙකට සැරයක් / හැමවෙලේම · view_sales

3 / භාණ්ඩ අනුව විකුණුම්

sales_by_product / වේගෙන්ම විකිණෙන හොඳම භාණ්ඩ මොනවද, එක එක භාණ්ඩයෙන් මුළු ආදායමෙන් කොච්චර කොටසක් එනවද? / සතියකට සැරයක් / PO දාන්න කලින් / හැමවෙලේම · view_sales

4 / කැෂියර් කාර්යසාධනය

cashier_performance / තෝරපු කාලය ඇතුළත හැම සේවකයෙක්ම බිල් කීයක් සහ කොච්චර විකුණුමක් කළාද? / සතියකට සැරයක් / පඩි ගෙවද්දී / හැමවෙලේම · view_sales

5 / වට්ටම් සහ මිල වෙනස්කම්

discounts_overrides / අයිතම වට්ටම්, බිල් වට්ටම්, ලොයල්ටි වට්ටම් හෝ අතින් කරපු මිල අඩු කිරීම් නිසා ලාභය කොහෙන්ද අහිමි වෙන්නේ? / සතිපතා විගණනය / හැමවෙලේම · view_sales

6 / ගෙවීම් ක්‍රම සාරාංශය

payment_method_summary / මුදල්, කාඩ්පත්, ණය, චෙක්පත්, බැංකු හුවමාරු හෝ QR හරහා කොච්චර මුදල් ලැබුණද? / දිනපතා / බැංකු පරීක්ෂාව / හැමවෙලේම · view_sales

තොග වාර්තා (2)

7 / තොග තක්සේරුව

inventory_valuation / සාමාන්‍ය පිරිවැය (AVCO) අනුව රාක්ක වල කොච්චර වටිනාකමක තොග හිරවෙලා තියෙනවද, සිල්ලර මිලට වික්කොත් ඒක කීයද? / මාසිකව / විගණනය / හැමවෙලේම · inventory.view

8 / අඩු තොග අනතුරු ඇඟවීම

low_stock / යළි ඇණවුම් මට්ටමට වඩා අඩු වුණ භාණ්ඩ මොනවද, ඉස්සෙල්ලම කතා කරන්න ඕන සැපයුම්කරු කවුද? / දිනපතා / PO දාන්න කලින් / හැමවෙලේම · inventory.view

මූල්‍ය වාර්තා (6)

9 / ලාභ & අලාභ ප්‍රකාශනය

profit_loss / භාණ්ඩ පිරිවැය සහ SSCL වියදම අඩු කළාට පස්සේ ඇත්ත දළ ලාභය සහ ලාභ ප්‍රතිශතය කීයද? / සතිපතා / මාසිකව / අයිතිකරු/කළමනාකරු · view_profit

10 / බදු වගකීම් වාර්තාව

tax_liability / හැම ඉන්වොයිසියකම Output VAT, SSCL වියදම සහ GRN Input VAT අනුව ගෙවන්න තියෙන ශුද්ධ VAT වගකීම කීයද? / මාසිකව / බදු සමාලෝචනය / VAT ඔන් කරලා තියෙන්න ඕන · view_sales

11 / බදු ගොනු කිරීමේ සාරාංශය

tax_filing_summary / දේශීය ආදායම් බදු වාර්තා දාන්න ගණකාධිකාරීට දෙන්න පුළුවන් පිළිවෙළට වෙන් කරපු මුළු එකතු මොනවද? / මාසිකව / කාර්තුමය / VAT ඔන් කරලා තියෙන්න ඕන · view_sales

12 / මුදල් ප්‍රවාහ වාර්තාව

cash_flow / විකුණුම්, ණය අයවීම්, වියදම් සහ සැපයුම්කරු ගෙවීම් බැලුවම කඩේට ආපු මුදල් ගිය මුදල් වලට වඩා වැඩිද? / සතිපතා / මාසිකව / හැමවෙලේම · view_sales

13 / පාරිභෝගික ණය වාර්තාව

customer_credit / ණය ගිණුම් තියෙන පාරිභෝගිකයින්ට කොච්චර ණය දීලා තියෙනවද, හැම සීමාවක් ඇතුළෙම තව කොච්චර ඉඩ තියෙනවද? / සතිපතා / විශේෂාංගය: credit_book · view_sales

14 / පැහැර හැරුනු පාරිභෝගිකයෝ

overdue_customers / කල් ඉකුත් වෙලත් තවම නොගෙවපු ණය පාරිභෝගිකයෝ කවුද, දවස් කීයක් පරක්කුද, අන්තිමට ගෙව්වේ කවදද? / දිනපතා / සතිපතා / විශේෂාංගය: credit_book · view_sales

විගණන සහ පාඩු වළක්වන වාර්තා (4)

15 / තොග චලන විගණනය

stock_movement / භාණ්ඩයක තොග ගණන වෙනස් වුණේ ඇයි — විකුණුමක්ද, GRN එකක්ද, හානියක්ද, ආපසු එවීමක්ද, තොග සකස් කිරීමක්ද — ඒක කළේ කවුද? / ගණන් වෙනස් වුණ හැමවෙලේම / හැමවෙලේම · view_sales

16 / මුදල් ප්‍රවාහන විගණනය

cash_movement_audit / ලාච්චුවට දාපු float මුදල් සහ පොඩි වියදම් වලට ගත්ත cash-out මුදල් මොනවද, ගත්ත කෙනා සහ හේතුව මොකක්ද? / දිනපතා / මුරය ඉවර වෙද්දී / හැමවෙලේම · view_sales

17 / මුර වෙනස්කම් වාර්තාව

shift_variance / තිබිය යුතු මුදලට වඩා අඩුවෙන් හෝ වැඩියෙන් ඉවර වුණ මුර මොනවද, කැෂියර් දාපු සටහන් මොනවද? / දිනපතා / සතිපතා / හැමවෙලේම · view_sales

18 / අවලංගු & ආපසු ගෙවීම් වාර්තාව

void_refund / බිල් අවලංගු කළේ හෝ ආපසු ගෙව්වේ කවුද, මුල් රිසිට්පත මොකක්ද, හේතුව සහ අනුමත කරපු කෙනා කවුද? / දිනපතා / සතිපතා / හැමවෙලේම · view_sales

වගකීම් සහ RMA වාර්තා (5)

19 / ක්‍රියාකාරී වගකීම්

warranty_active / දැනට වගකීම් ආවරණය තියෙන විකුණපු භාණ්ඩ සහ serial අංක මොනවද, කවදා වෙනකම් වලංගුද, දීර්ඝ කළ ප්ලෑන් වලින් ආදායම කීයද? / සතිපතා / පරීක්ෂාවට / විශේෂාංගය: warranty · warranty.view

20 / කල් ඉකුත්වන වගකීම්

warranty_expiring / ඊළඟ දින 30, 60 හෝ 90 ඇතුළත කල් ඉකුත් වෙන වගකීම් මොනවද (පාරිභෝගිකයන්ට දැනුම් දෙන්න හෝ අලුත් කරන්න)? / මාසිකව / විශේෂාංගය: warranty · warranty.view

21 / හිමිකම් ලේඛනය

warranty_claims_register / විවෘත, සැපයුම්කරුට යවපු සහ විසඳලා ඉවර හැම අලුත්වැඩියා හිමිකමකම දැන් තත්ත්වය, විසඳුම සහ දින ගණන මොකක්ද? / දිනපතා / සතිපතා / විශේෂාංගය: warranty · warranty.view

22 / භාණ්ඩ / සැපයුම්කරු අනුව හිමිකම්

warranty_claims_by_product_supplier / වැඩියෙන්ම දෝෂ එන්නේ, මාරු කරන්න වෙන්නේ සහ වැඩිම කාලයක් යන්නේ කොයි මාදිලියටද නැත්නම් සැපයුම්කරුටද? / මාසිකව / මිලදී ගැනීමට කලින් / විශේෂාංගය: warranty · warranty.view

23 / හිමිකම් වියදම් විශ්ලේෂණය

warranty_claim_cost / පාරිභෝගිකයාගෙන් අය කරපු ගාස්තු සහ සැපයුම්කරුගෙන් ලැබුණු බැර අඩු කළාට පස්සේ අලුත්වැඩියා වලට කඩේට ඇත්තටම කීයක් වියදම් වුණාද? / මාසිකව / මූල්‍ය / විශේෂාංගය: warranty · view_profit + warranty.view

ශ්‍රී ලංකාවේ ලාභය සහ SSCL ගැන සටහනක්: CB POS එක SSCL සලකන්නේ පාරිභෝගිකයාගේ බිලට උඩින් එකතු කරන අමතර ගාස්තුවක් විදිහට නෙවෙයි, ඔයාගේ ව්‍යාපාරයේ පිරිවැටුම් පදනම අනුව ගණන් හැදෙන ව්‍යාපාර වියදමක් විදිහටයි. ඒ නිසා ලාභ & අලාභ ප්‍රකාශනය ආදායමෙන් සහ භාණ්ඩ පිරිවැයෙන් SSCL වියදම කෙලින්ම අඩු කරලා පෙන්නනවා. එතකොට ඔයාට පේන දළ ලාභය ඇත්තටම අතට ඉතුරු වෙන ගාණයි.

## 12.4 පැහැදිලි අපනයන සහ “වාර්තාව ඊමේල් කරන්න” කවුළුව

ඔයාගේ ගණකාධිකාරීට, හවුල්කරුට හෝ බැංකු කළමනාකරුට ගණන් හිලව් යවන්න විනාඩි දහයක් යන්න ඕන නෑ — තත්පර දහයක් ඇති. හැම වාර්තාවකින්ම පිටතට යවන්න පිළිවෙළ ක්‍රම තුනක් තියෙනවා:

## ඒකාබද්ධ Corporate Navy PDF

ඔයාගේ කඩේ නම, දාපු දින ෆිල්ටර්, KPI සාරාංශ තීරුව, තද නිල් වගු ශීර්ෂ, දකුණට පෙළගස්වපු මුදල් තීරු සහ HarfBuzz මගින් සකසපු Noto Sans vector අකුරු එක්ක පැහැදිලි A4 ලේඛන හැදෙනවා. කොච්චර zoom කළත් සිංහල සහ දෙමළ භාණ්ඩ නම් බොඳ වෙන්නේ නෑ — තියුණුවට පේනවා.

## ගණකාධිකාරී Excel ( .xlsx ) සහ කෙලින්ම ප්‍රින්ට්

Excel ගොනු වල අංක සේව් වෙන්නේ text විදිහට නෙවෙයි, ඇත්ත සංඛ්‍යාත්මක අගයන් විදිහටයි. ඒ නිසා ගණකාධිකාරීට කිසිම සුද්ද කිරීමක් නැතුව කෙලින්ම sum, pivot සහ filter කරගන්න පුළුවන්. සිංහල සහ දෙමළ අකුරු වලට ගැළපෙන්න තීරු පළල ඉබේම හැදෙනවා; හදිසියේ කරන්ට් ගියත් කැඩුණු ගොනුවක් ඉතුරු වෙන්නේ නැති විදිහට සුරැකෙනවා.

## වාර්තා ඊමේල් එකකින් යවන්න

ඕනම වාර්තාවක ඊමේල් බොත්තම ඔබලා අලුත් වාර්තාව ඊමේල් කරන්න කවුළුව අරින්න. උඩම තියෙන තත්ත්ව තීරුවෙන් ඔයාගේ SMTP මේල් සර්වරය සූදානම්ද කියලා එකපාරටම පේනවා. ලබන්නාගේ ඊමේල් එකක් හෝ කොමා වලින් වෙන් කරලා කීපයක් දාන්න, PDF වාර්තාව , Excel (.xlsx) හෝ දෙකම (PDF + Excel) තෝරන්න, ඉබේම සකසපු මාතෘකාවයි KPI සාරාංශ සටහනයි බලලා Ctrl + Enter ඔබන්න (නැත්නම් ඊමේල් යවන්න ක්ලික් කරන්න). ඊමේල් එක යැවෙන්නේ පසුබිමෙන් නිසා කවුන්ටරේ වැඩ නතර වෙන්නේ නෑ. ඉන්ටර්නෙට් කැපුණොත් හෝ මුරපදය වැරදුණොත්, කවුළුව වැහෙන්නේ නැතුව පැහැදිලි ඉඟියක් පෙන්නනවා — ආයෙත් ටයිප් නොකර එක ක්ලික් එකකින් ආයෙත් යවන්න පුළුවන්.

දිනපතා ස්වයංක්‍රීය වාර්තාව: සැකසුම් → සාප්පුවේ තොරතුරු → ඊමේල් යටතේ Gmail SMTP එක සැරයක් සකසලා දිනපතා ස්වයංක්‍රීය වාර්තාව ඔන් කරන්න ටික් කරන්න (උදාහරණයක් විදිහට රාත්‍රී 21:00 ට). එතකොට CB POS හැමදාම රෑට දිනපතා විකුණුම් සාරාංශය ඉබේම ඊමේල් කරනවා — ඔයා කඩේ නැති වෙලාවකත් හිත නිදහසින් ඉන්න පුළුවන්.

මේක සම්බන්ධ වෙන විදිහ: විකුණුම් සහ මුර → GRN සහ AVCO පිරිවැය → වාර්තා 23 → ඒකාබද්ධ PDF / Excel / ප්‍රින්ට් → ඊමේල් කවුළුව සහ දිනපතා ස්වයංක්‍රීය වාර්තාව.', 'published', '111', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-users-and-roles-si', 'manual-users-and-roles', 'si', (SELECT id FROM docs_categories WHERE slug='administration'), 'users-and-roles', 'පරිශීලකයින්, භූමිකා, කළමනාකරු අනුමැතිය සහ විගණන ලොග්', 'හැමෝම එක “Admin” ගිණුමක් පාවිච්චි කරනකොට ප්‍රශ්න දෙකක් එකපාර එනවා: සේවකයන්ට අත්වැරැද්දකින් මිල වෙනස් වෙන්න හෝ ලාභ බැලෙන්න පුළුවන්; අනිත් එක මොකක් හරි වැරදුණොත් කළේ කවුද කියලා හොයාග', 'හැමෝම එක “Admin” ගිණුමක් පාවිච්චි කරනකොට ප්‍රශ්න දෙකක් එකපාර එනවා: සේවකයන්ට අත්වැරැද්දකින් මිල වෙනස් වෙන්න හෝ ලාභ බැලෙන්න පුළුවන්; අනිත් එක මොකක් හරි වැරදුණොත් කළේ කවුද කියලා හොයාගන්න බෑ. කළමනාකරණය → පරිශීලකයින් ඇතුළේ හැම සේවකයෙකුටම තමන්ගේම වේගවත් PIN එකක්, ගැළපෙන අවසර ටිකක් සහ පැහැදිලි වගවීමක් ලැබෙනවා.

## 13.1 සේවක ගිණුම්, භූමිකා සහ අවසර

හැම අයිතිකරුටම, සුපර්වයිසර්ටම සහ කැෂියර්ටම වෙනම ගිණුමක් හදන්න. සේවකයෙක් කඩෙන් අයින් වුණොත්, එයාගේ ගිණුම මකන්නේ නැතුව අක්‍රීය කරන්න — එතකොට එයා කරපු පරණ බිල්, මුර අවසන් කිරීම් සහ තොග සටහන් ඔක්කොම අවුරුදු ගාණක් යනකම් පිරිසිදුවට ඉතුරු වෙනවා.

CB POS ආරක්ෂක නීති ඉබේම රකිනවා. හැම සක්‍රීය පරිශීලකයෙකුටම අනන්‍ය PIN එකක් තියෙන්න ඕන — එතකොට කවුන්ටරේ ඉන්නේ කවුද කියලා හරියටම හඳුනාගන්න පුළුවන්. පරණ සේවකයෙක්ව ආයෙත් සක්‍රීය කරද්දී අලුත් PIN එකක් ඉල්ලනවා. අත්වැරැද්දකින් තමන්ම lock out වෙන එක නවත්වන්න, අවසාන සක්‍රීය Admin ගිණුම මකන්න හෝ තනතුර පහළ දාන්න CB POS ඉඩ දෙන්නේ නෑ. ඒ වගේම කාටවත් තමන්ගේ තනතුර තමන්ටම වෙනස් කරන්න හෝ තමන්ට නැති අවසරයක් අනිත් කෙනෙකුට දෙන්න බෑ.

## භූමිකා සැසඳීමේ වගුව

පහළ තියෙන මූලික භූමිකා තුනෙන් පටන් ගන්න, නැත්නම් කඩේ ලොකු වෙද්දී භූමිකා කළමනාකරණය ඇතුළෙන් ගබඩාකරු හෝ ගණකාධිකාරී වගේ අලුත් භූමිකා හදාගන්න.

ක්‍රියා ක්ෂේත්‍රය / පරිපාලක (Admin) / කළමනාකරු (Manager) / කැෂියර් (Cashier)

POS විකුණුම්, ස්කෑන්, තැන්පත් සහ නැවත ගැනීම / ඔව් / ඔව් / ඔව්

තමන්ගේ මුරය ඇරීම, Cash In/Out සහ වැසීම / ඔව් / ඔව් / ඔව්

බිල් අවලංගු, ආපසු ගෙවීම් සහ මිල වෙනස්කම් / ඔව් / ඔව් (PIN අනුමැතිය) / කළමනාකරු PIN ඕන

පරණ මුර බලහත්කාරයෙන් වැසීම (> පැය 24) / ඔව් / ඔව් / නැත

තොග, PO, GRN සහ තොග ගණන් කිරීම් / සම්පූර්ණ අවසර / මෙහෙයුම් අවසර / බැලීම විතරයි (ඔන් කළොත්)

වගකීම් හිමිකම් සහ සැපයුම්කරු RMA / සම්පූර්ණ අවසර / සම්පූර්ණ අවසර / කවුන්ටරේ F9 පරීක්ෂාව

දෛනික විකුණුම් සහ තොග වාර්තා / ඔව් / ඔව් / පෙරනිමියෙන් සීමා කරලා

ලාභ & අලාභ සහ හිමිකම් වියදම් වාර්තා / ඔව් / විකල්ප (අවසර දුන්නොත්) / නැත

සැකසුම්, බැකප්, පරිශීලකයින් සහ භූමිකා / සම්පූර්ණ පාලනය / නැත (අවසර දුන්නොත් මිසක්) / නැත

## 13.2 පෝලිම නතර නොකර කළමනාකරු අනුමැතිය

හවස 6:30 ට කඩේ හොඳටම බිසී කියලා හිතන්න. කැෂියර් කෙනෙකුට කිරිපිටි ටින් එකක් දෙපාරක් ස්කෑන් වෙනවා, නැත්නම් එයාගේ සීමාවට වඩා වැඩි වට්ටමක් දෙන්න වෙනවා. රෙජිස්ටරේ වහලා, ලොග් අවුට් වෙලා, මැනේජර් විදිහට ආයෙත් ලොග් වෙන්න ඕන නෑ — CB POS එකෙන් බිලට උඩින් පොඩි කළමනාකරු අනුමැතිය කවුළුව ඇරෙනවා.

සුපර්වයිසර් එතනට ඇවිත් තමන්ගේ PIN එක ගැහුව ගමන් අවසර ඕන ක්‍රියාව ඉබේම සිද්ධ වෙනවා. කැෂියර් එහෙමම ලොග් වෙලා ඉන්නවා, පෝලිම ඉස්සරහට යනවා, CB POS එකේ දෙන්නාගේම නම් — ඉල්ලපු කැෂියර්ගේ නමයි අනුමත කරපු සුපර්වයිසර්ගේ නමයි — සටහන් වෙනවා.

## 13.3 ලොගින් ලොක් වීම, නිෂ්ක්‍රිය අගුළු දැමීම සහ AuditLog එක

## ලොගින් ලොක් වීම සහ ඉබේම අගුළු වැටීම

සැකසුම් → සිස්ටම් එක → ආරක්ෂාව යටතේ, වැරදි PIN උත්සාහ ගණන (පෙරනිමිය වතාවන් 5 , පරාසය 3–20) සහ තාවකාලික ලොක් කාලය (පෙරනිමිය තත්පර 300 , පරාසය 30–3600) සකසන්න. දිගටම වැරදි PIN ගැහුවොත් ලොගින් එක ඉබේම නවතිනවා — ඒ නිසා කාටවත් අනුමාන කර කර PIN හොයන්න බෑ.

හැමෝම පාවිච්චි කරන කවුන්ටර් වල ක්‍රියා විරහිත වූ විට තිරය අගුළු දමන්න (විනාඩි 1–60) ඔන් කරන්න. කැෂියර් ගබඩාවට ගියොත් බිලේ තියෙන එක අයිතමයක්වත් නැති නොවී තිරය ලොක් වෙනවා.

## වෙනස් කරන්න බැරි AuditLog වගවීම

හැම වැදගත් සිදුවීමක්ම පරිගණකයේ AuditLog එකේ ස්ථිරව සටහන් වෙනවා — වේලාව, කරපු කෙනා, අනුමත කරපු කෙනා (අනුමැතියක් ගත්තා නම්), හේතුව සහ කලින්/පස්සේ විස්තර එක්ක. සටහන් වෙන දේවල්:

- අවලංගු කිරීම්, සම්පූර්ණ/කොටස් ආපසු ගෙවීම් සහ අතින් කරන මිල වෙනස්කම්

- බදු අනුපාත, සැකසුම්, විශේෂාංග සහ පරිශීලක භූමිකා වෙනස්කම්

- තොග සකස් කිරීම්, GRN අවලංගු කිරීම් සහ serial අංක නිවැරදි කිරීම්

- වගකීම් හිමිකම් විසඳුම් සහ සැපයුම්කරු RMA යැවීම්

- මුර බලහත්කාරයෙන් වැසීම්, බැකප් සහ දත්ත රිස්ටෝර් කිරීම්

Admin PIN දෙකක් ආරක්ෂිතව පිටත තියාගන්න: අවසාන සක්‍රීය Admin අත්වැරැද්දකින් අයින් වෙන එක CB POS වළක්වනවා. ඒත් එකම අයිතිකරුට තමන්ගේ PIN එක අමතක වුණොත්, ඒක මාරු කරන්න වෙනත් Admin ගිණුමක් ඕන වෙනවා. විශ්වාසවන්ත දෙවෙනි Admin කෙනෙක් (උදාහරණයක් විදිහට බිරිඳ/සැමියා හෝ හවුල්කරු) පත් කරලා, PIN දෙකම ආරක්ෂිතව ලියලා අගුළු දාලා තියාගන්න.

මේක සම්බන්ධ වෙන විදිහ: පරිශීලකයින් සහ භූමිකා → අනන්‍ය PIN ලොගින් සහ නිෂ්ක්‍රිය අගුළු දැමීම → කළමනාකරු අනුමැතිය → ස්ථිර AuditLog → අවලංගු, වට්ටම් සහ මුර වෙනස්කම් වාර්තා.', 'published', '112', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-settings-si', 'manual-settings', 'si', (SELECT id FROM docs_categories WHERE slug='hardware'), 'settings', 'සැකසුම් A–Z: පිටු 11 ම සරලව', 'ටික් කොටු දුසිම් ගාණක් එක ජනේලයකට පුරවනවා වෙනුවට, CB POS හැම සැකසුමක්ම පිළිවෙළ පැති තීරු පිටු 11කට බෙදලා තියෙනවා. මුල් සැකසුම් පිටු 7, සුරැකුවේ නැති වෙනස්කම් මතක තියාගන්නවා — කීප ත', 'ටික් කොටු දුසිම් ගාණක් එක ජනේලයකට පුරවනවා වෙනුවට, CB POS හැම සැකසුමක්ම පිළිවෙළ පැති තීරු පිටු 11කට බෙදලා තියෙනවා. මුල් සැකසුම් පිටු 7, සුරැකුවේ නැති වෙනස්කම් මතක තියාගන්නවා — කීප තැනක් වෙනස් කරලා එකපාර හැම වෙනස්කමක්ම සුරකින්න ඔබන්න පුළුවන්. අන්තිම මෙවලම් පිටු 4 වේගය වැඩි කරන්න අවශ්‍ය වෙලාවට ලෝඩ් වෙලා, හැම වෙනස්කමක්ම ඉබේම සුරකිනවා.

## 14.1 සැකසුම් පිටු 11 ඉක්මන් ලැයිස්තුව

# / පැති තීරු පිටුව / ටැබ් / සැකැස්ම / මෙතන තියෙන දේවල් / සුරැකෙන විදිහ

1 / සාප්පුවේ තොරතුරු / ව්‍යාපාරය · බැංකු · ඊමේල් · පෙනුම / කඩේ නම, ලිපිනය, VAT/TIN, මුදල් සංකේතය ( Rs. ), බැංකු විස්තර, Gmail SMTP, දිනපතා ස්වයංක්‍රීය වාර්තාව, අකුරු ප්‍රමාණය, තේමාව සහ භාෂාව. / හැම වෙනස්කමක්ම සුරකින්න

2 / විකුණුම් & බදු / විකුණුම් · බදු / සෙවුම් ක්‍රමය, කැෂියර් උපරිම වට්ටම, ලොයල්ටි නීති, ණය පෙරනිමි, VAT සහ SSCL අනුපාත, SSCL ව්‍යාපාර වර්ග, බදු නිදහස් කිරීම්. / හැම වෙනස්කමක්ම සුරකින්න

3 / ලේඛන / අංකකරණය / අනන්‍ය ටර්මිනල් අංකය (නෙට්වර්ක් එක්ක සින්ක් වෙනවා), වාර්ෂික/මාසික/කවදාවත් නෑ reset, විකුණුම්, මිලදී ගැනීම් සහ ආපසු එවීම් අංක ආකෘති. / හැම වෙනස්කමක්ම සුරකින්න

4 / හාඩ්වෙයාර් / ප්‍රින්ටර් · කැපීම & ලාච්චුව · කිරුම් යන්ත්‍රය / Spooler / නෙට්වර්ක් IP / USB කෙලින්ම ප්‍රින්ටර් සැකසුම්, 58mm/80mm පළල, කටර්, ලාච්චු පින් එක, කිරුම් බාර්කෝඩ් උපසර්ගය, ටෙස්ට් බොත්තම්. / හැම වෙනස්කමක්ම සුරකින්න

5 / රිසිට් / අන්තර්ගතය · පෙනුම + සජීවී පෙරදසුන / ලාංඡනය, ශීර්ෂ/පාද පෙළ, බාර්කෝඩ්, WhatsApp/වෙබ් QR කේතය, වගකීම් කාඩ් මුද්‍රණය, සහ සිංහල/දෙමළ රිසිට් අකුරු තේරීම. / හැම වෙනස්කමක්ම සුරකින්න

6 / සිස්ටම් එක / ආරක්ෂාව · POS හැසිරීම · විශේෂාංග · බැකප් · යාවත්කාලීන / නිෂ්ක්‍රිය ලොක්, ලොගින් ලොක්, අවලංගු හේතුව, ක්ෂණික ස්කෑන්, ඍණ තොග, ස්වයං බාර්කෝඩ්, වහද්දී බැකප්, අප්ඩේට් චෙක්. / හැම වෙනස්කමක්ම සුරකින්න

7 / නෙට්වර්ක් / ක්‍රමය · සර්වර් · මයිග්‍රේෂන් · LAN සින්ක් / තනියම SQLite, PostgreSQL සර්වර් (port 5432 ), එක වර දත්ත මාරු කිරීම, සහ Multi-Terminal LAN සින්ක් (port 5555 ). / හැම වෙනස්කමක්ම සුරකින්න

8 / ගෙවීම් ක්‍රම / ගෙවීම් ක්‍රම කාඩ් / මුදල්, කාඩ්පත්, ණය, QR, චෙක්පත්, බැංකු හුවමාරු හෝ වෙනත් ක්‍රම, කෙටිමං යතුරු, ලාච්චු විවෘත කිරීම සහ ඉතිහාසය රකින අක්‍රීය කිරීම. / ස්වයං-සුරැකුම

9 / දත්ත ආරක්ෂාව / බැකප් · රිස්ටෝර් · නඩත්තුව · දත්ත අපනයනය / එන්ක්‍රිප්ට් කළ බැකප් මුරපදය, අතින් බැකප්, තහවුරු කරලා රිස්ටෝර්, VACUUM, අඛණ්ඩතා චෙක් සහ Excel/CSV අපනයනය. / ස්වයං-සුරැකුම

10 / පරිපාලන මෙවලම් / දත්ත සමුදාය · දෝෂ ලොග් · හාඩ්වෙයාර් / වර්ෂන් එක සහ අප්ඩේට් චෙක්, DB පාර/පේළි ගණන්/සම්පූර්ණත්ව පරීක්ෂාව, ලෝකල් දෝෂ ලොග් බැලීම සහ අපනයනය, හාඩ්වෙයාර් ටෙස්ට්. / ස්වයං-සුරැකුම

11 / විශේෂාංග / විශේෂාංග කාඩ් / විකල්ප මොඩියුල 9 ම ක්ෂණිකව ඔන්/ඕෆ් කරන්න. සින්ක් වෙන ටර්මිනල් වල කැටලොග් ආරක්ෂාවට කියවීමට විතරක් පේනවා. / ස්වයං-සුරැකුම

යට ක්‍රියා තීරුවේ, තවම සුරැකුවේ නැති වෙනස්කම් තියෙන පිටු වල නම් පොඩි පේළියකින් පෙන්නනවා. මුළු ජනේලයටම බලපාන වෙනස්කම් — භාෂාව, තේමාව, අකුරු ප්‍රමාණය, දත්ත ගබඩා ක්‍රමය හෝ ටර්මිනල් භූමිකාව — සුරැකුවාම දැන්ම ආයෙත් පටන් ගන්න / ඊළඟ පාර ඇරියම කියලා සරල පණිවිඩයක් එනවා (බිලක් දදා ඉන්න වෙලාවට කවදාවත් බලෙන් රීස්ටාර්ට් කරන්නේ නෑ).

## 14.2 සාප්පුවේ තොරතුරු, ලේඛන, සිස්ටම් එක සහ ගෙවීම් ක්‍රම (පිටු 1, 3, 6 & 8)

මේ පිටු හතරෙන් ඔයාගේ කඩේ අනන්‍යතාවය, අංකකරණ පිළිවෙළ, කවුන්ටරේ ආරක්ෂාව සහ ගෙවීම් වර්ග සකසගන්න පුළුවන්.

## පිටුව 1 · සාප්පුවේ තොරතුරු

- ව්‍යාපාරය: කඩේ නීතිමය නම, ලිපිනය, දුරකථනය, VAT අංකය, සමාගමේ බදු අංකය සහ මුදල් සංකේතය (පෙරනිමිය Rs. ). අලුත් මුදල් සංකේතයක් ටයිප් කළාම විකුණුම් & බදු පිටුවෙත් ඒක ඉබේම අප්ඩේට් වෙනවා.

- බැංකු: තොග ඉන්වොයිසි සහ කෝටේෂන් වල ප්‍රින්ට් වෙන බැංකුවේ නම, ගිණුම් අංකය සහ ශාඛාව.

- ඊමේල්: එක ක්ලික් එකකින් Gmail පාවිච්චි කරන්න ( smtp.gmail.com , port 587 ), පියවරෙන් පියවර මාර්ගෝපදේශය, SMTP විස්තර සහ දිනපතා ස්වයංක්‍රීය වාර්තාව ඔන් කරන්න වේලාව හා ඊමේල් ලිපිනය.

- පෙනුම: මූලික අකුරු ප්‍රමාණය (8–24 pt), Ceylon Night (අඳුරු) හෝ Ceylon Day (එළිය) තේමාව, සහ භාෂාව — English, සිංහල, හෝ தமிழ்.

## පිටුව 3 · ලේඛන

- ටර්මිනල් අංකය: මේ රෙජිස්ටරයට අනන්‍ය කේතය (උදා: TERM-01 ). මේක නෙට්වර්ක් පිටුව එක්ක ඉබේම සින්ක් වෙන නිසා එක පිටුවක වෙනස් කළා කියලා අනිත් පිටුවේ අගය මැකෙන්නේ නෑ.

- නැවත පටන් ගන්න කාලය: අංක පිළිවෙළ වාර්ෂිකව , මාසිකව හෝ කවදාවත් නෑ කියලා තෝරන්න.

- අංක ආකෘති: ටයිප් කරද්දීම විකුණුම් ( INV-{Y}-{seq:05d} ), මිලදී ගැනීම් ( GRN-{Y}-{seq:05d} ) සහ ආපසු එවීම් ( CN-{Y}-{seq:05d} ) පෙරදසුන පෙන්නනවා — වැරදි ආකෘති සුරකින්න කලින්ම නවත්වනවා. LAN සින්ක් යටතේ ගැටුම් වළක්වන්න ටර්මිනල් අංකය ඉබේම මුලට එකතු වෙනවා.

## පිටුව 6 · සිස්ටම් එක

බිසී කවුන්ටරයක CB POS වැඩ කරන විදිහ හදන ටැබ් පහක් තියෙනවා:

- ආරක්ෂාව: නිෂ්ක්‍රිය තිර අගුළු දැමීම (විනාඩි 1–60), අවලංගු කරන්න හේතුව අනිවාර්ය කිරීම, උපරිම වැරදි ලොගින් උත්සාහ (3–20), සහ ලොක් කාලය (තත්පර 30–3600).

- POS හැසිරීම: Quick Pay ( F12 ), විකුණුමකින් පසු රිසිට් විකල්ප කවුළුව, බාර්කෝඩ් ස්වයං තේරීම, ක්ෂණික ස්කෑන් (ප්‍රමාණය 1 ඉබේම එකතු වෙනවා), සහ සද්දය.

- විශේෂාංග (තොග): ඍණ තොග වලට ඉඩ දීම, අලුත් භාණ්ඩ වලට ස්වයං බාර්කෝඩ් හැදීම, සහ මූලික වගකීම් ස්විචය.

- බැකප්: CB POS වහනකොට ස්වයංක්‍රීය බැකප්, තියාගන්න ගණන (1–50), සහ වෙනම බැකප් ෆෝල්ඩරයක්.

- යාවත්කාලීන: ඇප් එක අරිද්දී අලුත් වර්ෂන් බැලීම ඔන්/ඕෆ් කරන්න (පොඩි වර්ෂන් ෆයිල් එකක් විතරයි ගන්නේ; කඩේ කිසිම දත්තයක් යවන්නේ නෑ) සහ අලුත් වර්ෂන් තියෙනවද බලන්න බොත්තම.

## පිටුව 8 · ගෙවීම් ක්‍රම

චෙක්අවුට් එකේ කැෂියර්ට පේන හැම ගෙවීම් බොත්තමක්ම පාලනය කරන්න — මුදල් , කාඩ්පත් , ණය , QR/ජංගම , චෙක්පත් , බැංකු හුවමාරුව හෝ අලුත් ගෙවීම් ක්‍රම.

හැම කාඩ් එකකින්ම සක්‍රීය/අක්‍රීය කරන්න, නම හදන්න, කෙටිමං යතුරක් දාන්න (දැනට තියෙන POS යතුරු එක්ක ගැටෙනවද කියලා ඉබේම බලනවා), සහ ගෙවද්දී ලාච්චුව ඇරෙන්න ඕනද කියලා තීරණය කරන්න පුළුවන්. ඔයාගේ ඉතිහාසය රකිනවා: ගෙවීම් ක්‍රමයක් කලින් විකුණුමකට පාවිච්චි කරලා තියෙනවා නම්, ඒක අක්‍රීය කරන්න විතරයි පුළුවන් — මකන්න හෝ නම වෙනස් කරලා පරණ වාර්තා අවුල් කරන්න බෑ.

## 14.3 පිටුව 2 · විකුණුම් & බදු

කවුන්ටරේ පෙරනිමි — සෙවුම් ක්‍රමය, කැෂියර් උපරිම වට්ටම් සීමාව, ලොයල්ටි ලකුණු එකතු/මුදවා ගැනීමේ අනුපාත, සහ ණය සීමා හැසිරීම — ශ්‍රී ලාංකික බදු නීති එක්කම මෙතනින් හදන්න. ඔයාගේ ව්‍යාපාරය VAT ලියාපදිංචි නම්, මෙතන VAT ඔන් කරලා නියමිත අනුපාතය දාන්න (පෙරනිමිය 18% ). බදු තියෙන භාණ්ඩ එක්ක බදු නිදහස් අත්‍යවශ්‍ය ද්‍රව්‍යත් විකුණනවා නම් අයිතම මට්ටමින් බදු නිදහස් කිරීම ඔන් කරන්න.

ඔයාගේ කඩේ SSCL සීමාව පන්නලා නම්, SSCL ලියාපදිංචිය ටික් කරලා ඔයාගේ ව්‍යාපාර වර්ගය තෝරන්න: සිල්ලර / තොග (50%) , තමන්ගේ භාණ්ඩ විකුණන නිෂ්පාදක (85%) , දේශීය නිෂ්පාදකයෙකුගේ ලියාපදිංචි බෙදාහරින්නා (25%) , හෝ වෙනත් (Custom) (පෙරනිමි අනුපාතය 2.5% ). මතක තියාගන්න: CB POS එක SSCL සලකන්නේ පාරිභෝගිකයාගේ බිලට උඩින් එකතු කරන ගාස්තුවක් විදිහට නෙවෙයි, ලාභ & අලාභ සහ බදු වාර්තා ඇතුළේ පෙන්නන ව්‍යාපාර පිරිවැයක් විදිහටයි.

## 14.4 පිටුව 5 · රිසිට් (සජීවී පෙරදසුන)

පාරිභෝගිකයන්ට දෙන්න ආඩම්බර හිතෙන ලස්සන රිසිට් හදාගන්න — හැම වෙනස්කමක්ම දකුණු පැත්තේ තියෙන 58mm හෝ 80mm සජීවී පෙරදසුනේ එකපාරටම පේනවා. පැහැදිලි කළු-සුදු කඩේ ලාංඡනයක් දාන්න, ආදරණීය ශීර්ෂ සහ පාද පෙළ ලියන්න, එකම අයිතම එක පේළියකට එකතු කරන්න, ඉන්වොයිස් බාර්කෝඩ්, VAT/SSCL විස්තර, WhatsApp හෝ වෙබ් QR කේතයක් දාන්න, සහ වගකීම් කාඩ් ඉබේම ප්‍රින්ට් වෙනවද, අහලා ප්‍රින්ට් කරනවද නැත්නම් ඕෆ් කරනවද කියලා තෝරන්න.

සිංහල සහ දෙමළ අකුරු ස්වභාවයෙන්ම ඉංග්‍රීසි අකුරු වලට වඩා උසට සහ පළලට එන නිසා, CB POS විශේෂ රිසිට් අකුරු තේරීම් දෙනවා: 58mm සහ 80mm කොළ වල සමබරව පැහැදිලිව පේන්න Clear (Noto Sans) , පේළියකට 26% ක් දක්වා වැඩියෙන් අකුරු දාන්න පුළුවන් සිහින් Compact (Yaldevi) , සහ Windows Nirmala UI (ඒක install කරලා තියෙන Windows පරිගණක වල විතරක් පේනවා).

## 14.5 පිටුව 4 · හාඩ්වෙයාර් (ප්‍රින්ටර්, ලාච්චුව සහ කිරුම් යන්ත්‍ර)

ඔයාගේ කවුන්ටරේට ගැළපෙන විදිහට තර්මල් රිසිට් ප්‍රින්ටරය සම්බන්ධ කරන්න: Windows / System Spooler (ඩ්‍රයිවර් දාපු ප්‍රින්ටර් වලට ලේසිම විදිහ), නෙට්වර්ක් IP (Ethernet තර්මල් ප්‍රින්ටර්), හෝ USB කෙලින්ම . VAT බදු ඉන්වොයිසි සහ වාර්තා වලට වෙනම A4 ප්‍රින්ටරයක් දාන්න, 80mm හෝ 58mm කඩදාසි පළල, ස්වයංක්‍රීය ප්‍රින්ට් සහ පිටපත් ගණන (1–5) තෝරන්න; CB POS ඇරියට පස්සේ USB කේබල් එක ගැහුවා නම් ප්‍රින්ටර් ලිස්ට් එක රිෆ්‍රෙෂ් කරන්න ඔබන්න.

කැපීම & ලාච්චුව යටතේ, අර්ධ හෝ සම්පූර්ණ කැපීම, කැපීමට කලින් හිස් රේඛා, මුදල් ගෙවීම් වලට විතරක් ලාච්චුව ඇරෙන එක, සහ ලාච්චු පින් එක ( Pin 2 හෝ Pin 5 ) සකසන්න. කිරුම් යන්ත්‍රය යටතේ, සුපර්මාර්කට් කිරුම් ස්ටිකර් බාර්කෝඩ් වල ඉලක්කම් 2ක උපසර්ගය සහ දශම ස්ථාන දාන්න — එතකොට ග්‍රෑම් ගණන් සහ මිල කෙලින්ම කාට් එකට එනවා. කඩේ අරින්න කලින් ටෙස්ට් ප්‍රින්ට් සහ ලාච්චුව අරින්න ඔබලා බලන්න.

## 14.6 පිටුව 7 · නෙට්වර්ක් (තනියම, LAN සින්ක් සහ PostgreSQL)

කඩේ ලොකු වෙන තරමට දත්ත ගබඩාවත් පහසුවෙන්ම දියුණු කරගන්න පුළුවන්. මුලින් තනියම (ලෝකල් SQLite ෆයිල් එක, සර්වර් මොකුත් ඕන නෑ) පටන් ගන්න. දෙවෙනි හෝ තුන්වෙනි කවුන්ටරයක් දාද්දී, LAN සින්ක් ටැබ් එකට ගිහින් ඔෆිස් පරිගණකය මේන් පීසී (Hub) විදිහට (පෙරනිමි port 5555 ) සකසලා, අනිත් ටර්මිනල් ටික එකම Shared Secret එකයි අනන්‍ය ටර්මිනල් අංකයි එක්ක සම්බන්ධ කරන්න. IT සහාය තියෙන ලොකු සුපර්මාර්කට් වලට PostgreSQL නෙට්වර්ක් ක්‍රමය (පෙරනිමි port 5432 ) වලට මාරු වෙලා මයිග්‍රේෂන් ටැබ් එකෙන් පරණ දත්ත ඔක්කොම එකපාර අප්ලෝඩ් කරගන්න පුළුවන්.

## 14.7 පිටුව 9 · දත්ත ආරක්ෂාව (බැකප්, රිස්ටෝර් සහ අපනයනය)

අවුරුදු ගාණක ව්‍යාපාරික දත්ත රකින්න ටැබ් හතරක් තියෙනවා: බැකප් (බැකප් හදන්න, පරණ ඒවා ක්ලීන් කරන්න, මකන්න සහ එන්ක්‍රිප්ට් කරපු කඩේ බැකප් මුරපදය සෙට් කරන්න), රිස්ටෝර් (රිස්ටෝර් කරන්න කලින් ෆයිල් එකයි මුරපදයයි තහවුරු කරන්න, ඊට කලින් ඉබේම ආරක්ෂිත ස්නැප්ෂොට් එකක් සේව් වෙනවා), නඩත්තුව (දත්ත ගබඩාවේ ප්‍රමාණය බලන්න, SQLite VACUUM ඔප්ටිමයිස් කරන්න සහ අඛණ්ඩතාවය චෙක් කරන්න), සහ දත්ත අපනයනය (භාණ්ඩ, පාරිභෝගිකයෝ හෝ විකුණුම් Excel .xlsx හෝ CSV වලට සේව් කරන්න).

## 14.8 පිටුව 11 · විශේෂාංග සහ කඩේ පෙරසැකසුම් 8

කඩේ ඇත්තටම පාවිච්චි කරන මොඩියුල විතරක් ඔන් කරලා තිරය පිරිසිදුව තියාගන්න. මේ විශේෂාංග කාඩ් 9 ම ඔන්/ඕෆ් කරපු ගමන් සුරැකෙනවා: වගකීම් සහ අලුත්වැඩියා , පාරිභෝගික ණය පොත , අනුක්‍රමික / IMEI අංක සටහන් කිරීම , චෙක්පත් ගෙවීම් , විදුලි ඇනහිටීම් ස්වයං-සුරැකුම , මිල පුවරුව (දෛනික මිල) , මිලදී ගැනීමේ ඒකක පරිවර්තනය , කාණ්ඩ සහ තොග අංක නිරීක්ෂණය , සහ කල් ඉකුත් වීමේ දිනයන් නිරීක්ෂණය . LAN සින්ක් වෙන ටර්මිනල් වල මේවා කියවන්න විතරක් පේනවා — විශේෂාංග පාලනය හැමවෙලේම තියෙන්නේ මේන් පීසී එක අතේයි.

## පළමු වතාවේ කඩේ පෙරසැකසුම් 8

CB POS පළවෙනි පාර අරිද්දී කඩේ වර්ගය තේරුවම ගැළපෙන ඒකක, භාෂා තුනෙන්ම කාණ්ඩ සහ අදාළ විශේෂාංග ඉබේම සෙට් වෙනවා — පස්සේ ඕනම වෙලාවක මේ ස්විච් 9 වෙනස් කරගන්නත් පුළුවන්:

කඩේ පෙරසැකසුම / ආරම්භක ඒකක / පෙරනිමියෙන් ඔන් වෙන ප්‍රධාන විශේෂාංග

කඩය (Grocery / Mini-Mart) / pcs , kg , g , pk / කාණ්ඩ (Batches), කිරුම් යන්ත්‍රය, මිල පුවරුව, ණය පොත, ඒකක පරිවර්තනය, විදුලි ඇනහිටීම් ස්වයං-සුරැකුම

ඔසුසල (Pharmacy) / pcs , tab , cap , btl / කල් ඉකුත් දිනයන්, කාණ්ඩ (Batches), ණය පොත, චෙක්පත්, ඒකක පරිවර්තනය, විදුලි ඇනහිටීම් ස්වයං-සුරැකුම

දෘඩාංග (Hardware Store) / pcs , ft , m , kg , roll / කිරුම් යන්ත්‍රය, මිල පුවරුව, ණය පොත, චෙක්පත්, කෝටේෂන්, ඒකක පරිවර්තනය, විදුලි ඇනහිටීම් ස්වයං-සුරැකුම

දුරකථන සහ ඉලෙක්ට්‍රොනික / pcs / වගකීම්, අනුක්‍රමික/IMEI, ණය පොත, චෙක්පත්, කෝටේෂන්, විදුලි ඇනහිටීම් ස්වයං-සුරැකුම

ඇඳුම් පැළඳුම් / pcs / ප්‍රභේද (Variants), විදුලි ඇනහිටීම් ස්වයං-සුරැකුම (පිරිමි, කාන්තා, ළමා සහ අමතර කාණ්ඩ එක්ක)

පොත්හල / pcs / ණය පොත, චෙක්පත්, කෝටේෂන්, විදුලි ඇනහිටීම් ස්වයං-සුරැකුම

බේකරිය / pcs , kg / කල් ඉකුත් දිනයන්, කිරුම් යන්ත්‍රය, මිල පුවරුව, කෝටේෂන්, විදුලි ඇනහිටීම් ස්වයං-සුරැකුම

වෙනත් / pcs / විදුලි ඇනහිටීම් ස්වයං-සුරැකුම ඔන් කරපු සරල හිස් සැකැස්මක්

## 14.9 පිටුව 10 · පරිපාලන මෙවලම් (පරීක්ෂණ සහ ලෝකල් ලොග්)

පරිගණකයේ මොකක් හරි අමුතු දෙයක් පෙනුණොත්, සිස්ටම් ෆෝල්ඩර් අවුස්සන්නේ නැතුව ආරක්ෂිතව, ඔෆ්ලයින්ම උත්තර හොයාගන්න පරිපාලන මෙවලම් උදව් වෙනවා. උඩ තීරුවේ ඔයාගේ CB POS වර්ෂන් එකයි අලුත් වර්ෂන් තියෙනවද බලන්න බොත්තමයි පෙන්නනවා (ස්වයංක්‍රීය අප්ඩේට් චෙක් තියෙන්නේ සිස්ටම් එක → යාවත්කාලීන යටතේ). දෛනික දෝෂ හොයන්න ටැබ් තුනක් තියෙනවා:

- දත්ත සමුදාය: දැනට වැඩ කරන දත්ත ගබඩා ගොනුවේ පාර, SQLite වර්ෂන් එක, වගු වල පේළි ගණන් බලන්න, තිරය හිර නොවී පසුබිමෙන් PRAGMA integrity_check run කරන්න.

- දෝෂ ලොග්: ලෝකල් ඇප් දෝෂ ලොග් හොයන්න, ෆිල්ටර් කරන්න, අපනයනය කරන්න හෝ හිස් කරන්න. ලොග් හැමවෙලේම තියෙන්නේ ඔයාගේ පරිගණකයේ විතරයි — CB POS ඒවා කොහේටවත් upload කරන්නේ නෑ.

- හාඩ්වෙයාර්: රිසිට් ප්‍රින්ටරය, මුදල් ලාච්චුව සහ බාර්කෝඩ් ස්කෑනරය එකම තැනක ඉඳන් ගැඹුරින් ටෙස්ට් කරන්න.

ව්‍යාපාරික විගණන ඉතිහාසය (අවලංගු කිරීම්, මුදල් ලාච්චු ගනුදෙනු, තොග වෙනස්කම් සහ මුර වෙනස්කම්) බලන්න 12 වන පරිච්ඡේදයේ විගණන වාර්තා හතර සහ 13 වන පරිච්ඡේදයේ ස්ථිර AuditLog එක බලන්න. දිනපතා ස්වයංක්‍රීය ඊමේල් වාර්තා තියෙන්නේ සාප්පුවේ තොරතුරු → ඊමේල් යටතේයි.

මේක සම්බන්ධ වෙන විදිහ: සාප්පුවේ තොරතුරු & විශේෂාංග → විකුණුම් & බදු → ලේඛන (ටර්මිනල් අංකය) → හාඩ්වෙයාර් & රිසිට් පෙරදසුන → සිස්ටම් එක & නෙට්වර්ක් → ගෙවීම් ක්‍රම, දත්ත ආරක්ෂාව & පරිපාලන මෙවලම්.', 'published', '113', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-network-and-backup-si', 'manual-network-and-backup', 'si', (SELECT id FROM docs_categories WHERE slug='backup-restore'), 'network-and-backup', 'කඩේ දියුණු කරගන්න: Multi-Terminal සින්ක් සහ ශක්තිමත් බැකප් ක්‍රමය', 'ශ්‍රී ලාංකික කඩයක් දියුණු වෙනකොට ප්‍රධාන සන්ධිස්ථාන දෙකක් එනවා: පාරිභෝගිකයින්ට පෝලිමේ බලන් ඉන්න වෙන්නේ නැති වෙන්න දෙවෙනි කවුන්ටරයක් අරින එකයි, කරන්ට් ගියත්, තේ හැළුණත්, පරිගණකය නැත', 'ශ්‍රී ලාංකික කඩයක් දියුණු වෙනකොට ප්‍රධාන සන්ධිස්ථාන දෙකක් එනවා: පාරිභෝගිකයින්ට පෝලිමේ බලන් ඉන්න වෙන්නේ නැති වෙන්න දෙවෙනි කවුන්ටරයක් අරින එකයි, කරන්ට් ගියත්, තේ හැළුණත්, පරිගණකය නැති වුණත් කිසිම බයක් නැතුව ඉන්න පුළුවන් බැකප් පුරුද්දක් හදාගන්න එකයි. ඒ දෙකම කරන සරල ක්‍රමය මෙන්න.

## 15.1 ඔයාට ගැළපෙන ක්‍රමය තෝරන්න: තනියම vs LAN සින්ක් vs PostgreSQL

තීරණ සාධකය / තනියම (පරිගණක 1) / LAN සින්ක් (ටර්මිනල් 2–5 ට නිර්දේශිතයි) / PostgreSQL නෙට්වර්ක් ක්‍රමය

වඩාත් ගැළපෙන්නේ / තනි කවුන්ටර කඩයක් හෝ පොඩි ස්ටෝල් එකක් / එකම රවුටර් හෝ ස්විච් එකක කවුන්ටර් 2–5 / IT සහාය තියෙන සුපර්මාර්කට් හෝ කවුන්ටර් 5+

දත්ත තියෙන්නේ කොහෙද / ලෝකල් SQLite ( cbpos.db ) / හැම පරිගණකයේම ලෝකල් SQLite, ඉබේම සින්ක් වෙනවා / එකම ප්‍රධාන PostgreSQL සර්වරයක (port 5432 )

රවුටරය හෝ Wi-Fi නැති වුණොත් / කිසිම බලපෑමක් නෑ (100% ඔෆ්ලයින්) / බිල් දාන එක දිගටම කරන්න පුළුවන්. LAN එක ආපු ගමන් ඉබේම සින්ක් වෙනවා / සර්වර් සම්බන්ධතාවය එනකම් ටර්මිනල් නවතිනවා

භාණ්ඩ සහ විශේෂාංග වෙනස් කිරීම / සම්පූර්ණ අවසර / මේන් පීසී (Hub) එකෙන් විතරයි; ආරක්ෂාවට අනිත් ටර්මිනල් කියවීමට විතරයි / අවසර තියෙන ඕනම Admin හෝ Manager පරිගණකයකින්

සකසන මහන්සිය සහ Port එක / බිංදුවයි — දාපු ගමන් වැඩ / විනාඩි 5ක් වගේ · පෙරනිමි port 5555 + Shared Secret / PostgreSQL දාන්න ඕන · port 5432 + මයිග්‍රේෂන් ටැබ්

## LAN සින්ක් සකසන විදිහ (Port 5555 )

- ප්‍රධාන පරිගණකයේ සැකසුම් → නෙට්වර්ක් → LAN සින්ක් අරින්න. මේන් පීසී (Hub) තෝරන්න, එහි ලෝකල් IP ලිපිනය සහ port එක (පෙරනිමිය 5555 ) ලියාගෙන, ශක්තිමත් ෂෙයාර් කරපු රහසක් (Shared Secret) දාන්න.

- අනිත් හැම ටර්මිනලයකම ටර්මිනල් (මේන් එකට සම්බන්ධ වෙනවා) තෝරන්න, අනන්‍ය ටර්මිනල් අංකයක් දෙන්න (උදා: TILL-2 — කැපිටල් අකුරු, අංක හෝ ඩෑෂ් 2–16), IP:5555 දාන්න, සහ ඒ හරියටම සමාන Shared Secret එකම පේස්ට් කරන්න.

- සින්ක් සම්බන්ධතාවය ටෙස්ට් කරන්න ඔබන්න, හැම වෙනස්කමක්ම සුරකින්න ඔබලා පරිගණක දෙකම රීස්ටාර්ට් කරන්න.

- ඇහුවොත්, ඔයාගේ Private කඩේ නෙට්වර්ක් එකේ Windows Firewall එක හරහා port 5555 වලට ඉඩ දෙන්න.

- ටර්මිනල් පරිගණකයක් මාරු කළාද? මේන් පීසී එකේ ලියාපදිංචි ටර්මිනල්ස් ලැයිස්තුවෙන් ID නිදහස් කරන්න… ඔබන්න. මේන් පීසී එක මාරු කළාද? අලුත් hub එකට සම්බන්ධ වෙන්න ටර්මිනලයේ විශ්වාස කරපු මේන් පීසී එක අමතක කරන්න ඔබන්න.

## PostgreSQL වලට මාරු වෙන විදිහ (Port 5432 )

- ඔයාගේ ප්‍රධාන සර්වර් පරිගණකයේ PostgreSQL install කරලා හිස් දත්ත ගබඩාවක් සහ ලොගින් පරිශීලකයෙක් හදන්න.

- සැකසුම් → නෙට්වර්ක් → සර්වර් අරින්න. සර්වර් IP එක, Port එක ( 5432 ), දත්ත ගබඩාවේ නම, පරිශීලක නම සහ මුරපදය දාලා සම්බන්ධතාවය ටෙස්ට් කරන්න ඔබන්න.

- මයිග්‍රේෂන් ටැබ් එකට ගිහින් එක සැරයක් ලෝකල් දත්ත සර්වරයට අප්ලෝඩ් කරන්න run කරන්න — භාණ්ඩ, පාරිභෝගිකයෝ, තොග සහ විකුණුම් ඉතිහාසය ආරක්ෂිතව මාරු වෙනවා.

- ක්‍රමය ටැබ් එක නෙට්වර්ක් වලට මාරු කරලා, හැම වෙනස්කමක්ම සුරකින්න ඔබලා CB POS රීස්ටාර්ට් කරන්න. අනිත් හැම කවුන්ටරයක්ම ඒ සර්වර් ලිපිනයටම සම්බන්ධ කරන්න.

හැම ටර්මිනලයකටම අනන්‍ය ටර්මිනල් අංකයක් දෙන්න: LAN සින්ක් හෝ PostgreSQL කොයි එක පාවිච්චි කළත්, හැම කවුන්ටරයකටම වෙනම ටර්මිනල් අංකයක් (උදා: MAIN , TILL-2 , TILL-3 ) දෙන්න. ලේඛන සහ නෙට්වර්ක් පිටු දෙක ඉබේම සින්ක් වෙන නිසා, සාමාන්‍ය රිසිට් වලටයි VAT බදු ඉන්වොයිසි වලටයි කවදාවත් එකම අංකය දෙපාරක් වැටෙන්නේ නෑ.

## 15.2 එන්ක්‍රිප්ට් කළ 3-2-1 බැකප් ක්‍රමය

පරණ 3-2-1 නීතිය අනුගමනය කරන්න — දත්තවල කොපි තුනක්, වෙනස් ගබඩා මාධ්‍ය දෙකක, එක කොපියක් කඩෙන් පිටත. CB POS එකෙන් මේක හරිම ලේසියෙන් කරන්න පුළුවන්:

- කඩේට එක බැකප් මුරපදයක් සෙට් කරන්න: සැකසුම් → දත්ත ආරක්ෂාව → බැකප් යටතේ මතක තියාගන්න පුළුවන් ශක්තිමත් මුරපදයක් දාන්න. අතින් හදන බැකප් , CB POS වහද්දී හැදෙන ස්වයංක්‍රීය බැකප් , සහ රිස්ටෝර් කරන්න කලින් හැදෙන ආරක්ෂිත ස්නැප්ෂොට් යන ඔක්කොම එන්ක්‍රිප්ට් වෙන්නේ මේ එක මුරපදයෙනුයි. ඒක ලියලා ආරක්ෂිත තැනක තියාගන්න — ඒක නැතුව CeyByte එකටවත් ඔයාගේ එන්ක්‍රිප්ට් බැකප් එකක් අරින්න බෑ.

- වහද්දී ස්වයංක්‍රීය බැකප් ඔන් කරලා තියන්න: සැකසුම් → සිස්ටම් එක → බැකප් යටතේ වහනකොට ස්වයංක්‍රීයව බැකප් කරන්න ටික් කරලා අලුත් බැකප් 14–30 ක් තියාගන්න. බැකප් ෆෝල්ඩරය Google Drive හෝ OneDrive ෆෝල්ඩරයකට දැම්මොත්, කඩෙන් පිටත කොපිය හැමදාම හවස ඉබේම හැදෙනවා.

- සතියකට සැරයක් පෙන් ඩ්‍රයිව් එකකට ගෙදර ගෙනියන්න: හැම ඉරිදා රෑකම දැන් බැකප් එකක් හදන්න ඔබලා, අලුත්ම එන්ක්‍රිප්ට් ෆයිල් එක USB පෙන් ඩ්‍රයිව් එකකට කොපි කරලා ගෙදර තියන්න — කවුන්ටරේ ළඟම නෙවෙයි.

- රිස්ටෝර් කරන්න කලින් තහවුරු කරන්න: අලුත් පරිගණකයක් දානවද? CB POS install කරලා, සැකසුම් → දත්ත ආරක්ෂාව → රිස්ටෝර් ගිහින් බැකප් ෆයිල් එක තෝරලා, මුලින්ම බැකප් එක තහවුරු කරන්න ඔබලා ෆයිල් එකයි මුරපදයයි හරිද කියලා බලන්න. ඊට පස්සේ බැකප් එක රිස්ටෝර් කරන්න ඔබන්න. ඕනම දෙයක් මකලා දාන්න කලින් දැනට තියෙන දත්තවල ආරක්ෂිත කොපියක් ඉබේම සේව් වෙනවා.

- මාසෙකට සැරයක් නඩත්තු කරන්න: මාසෙකට සැරයක් නඩත්තුව ටැබ් එක ඇරලා, දත්ත ගබඩාවේ ප්‍රමාණය බලන්න, අඛණ්ඩතාවය චෙක් කරන්න (කිසිම හානියක් නෑ කියලා තහවුරු කරන්න), සහ සෙවුම් හැමදාම වේගවත්ව තියාගන්න දත්ත ගබඩාව ඔප්ටිමයිස් කරන්න (VACUUM) ඔබන්න.

කරන්ට් ගියත් කිසිම බයක් නෑ: සැකසුම් → විශේෂාංග යටතේ විදුලි ඇනහිටීම් ස්වයං-සුරැකුම ඔන් කරලා තියන්න (කඩේ පෙරසැකසුම් 8 ම මේක පෙරනිමියෙන් ඔන්). කැෂියර් අයිතම 25ක් බිලට දාලා ඉද්දී කරන්ට් ගියත්, ආපහු පරිගණකය ඔන් කරලා CB POS ඇරියම අවසන් නොකරපු බිල එහෙමම තියෙනවා. මේන් පීසී එකට 650VA–1000VA UPS එකක් දැම්මොත් හාඩ්වෙයාර් ආරක්ෂා වෙලා පොඩි කරන්ට් යාම් වලදීත් වැඩ නවතින්නේ නෑ.

## 15.3 දිනපතා කඩේ වහන පිරික්සුම් ලැයිස්තුව

මේ විනාඩි පහේ පුරුද්ද ප්‍රින්ට් කරලා කවුන්ටරේ ළඟ අලවගන්න — එතකොට හැම කැෂියර් කෙනෙක්ම හවසට නිදහසින් වැඩේ ඉවර කරනවා:

- හෙට ගන්න තියපු බිල් ඇරෙන්න, වෙන තැන්පත් කරපු බිල් අමතක වෙලා නෑ කියලා තහවුරු කරගන්න.

- ඉතුරු පොඩි වියදම් බිල් (තේ, බෑග්, කුරියර්) පැහැදිලි හේතුවක් එක්ක Cash Out විදිහට සටහන් කරන්න.

- ලාච්චුවේ නෝට්ටු සහ කාසි හරියට ගණන් කරලා, ඇත්ත මුදල දාලා, මුරය ඉවර කරලා Z-වාර්තාව ප්‍රින්ට් කරන්න.

- රාත්‍රී දිනපතා විකුණුම් සාරාංශය ඊමේල් එක ආවද බලන්න (නැත්නම් අඩුපාඩු තියෙනවද කියලා මුර වෙනස්කම් වාර්තාව බලන්න).

- පරිගණකය ඕෆ් කරන්න කලින් වහනකොට ස්වයංක්‍රීය බැකප් වැඩ කරන්න සාමාන්‍ය විදිහට CB POS වහන්න. ඉරිදා දවසට අලුත්ම බැකප් ෆයිල් එක කඩෙන් පිට තියෙන USB පෙන් එකට කොපි කරන්න.

මේක සම්බන්ධ වෙන විදිහ: සැකසුම් → නෙට්වර්ක් → ලේඛන (ටර්මිනල් අංකය) → සිස්ටම් එක (ස්වයංක්‍රීය බැකප්) → දත්ත ආරක්ෂාව (එන්ක්‍රිප්ට් රිස්ටෝර් සහ නඩත්තුව).', 'published', '114', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-workflows-si', 'manual-workflows', 'si', (SELECT id FROM docs_categories WHERE slug='cashiering'), 'workflows', 'කඩේ අරින වෙලාවේ ඉඳන් මාසේ අන්තිම දක්වා සම්පූර්ණ වැඩ 4ක්', 'CB POS ඇතුළේ හැම විකුණුමක්ම, මිලදී ගැනීමක්ම, වගකීම් හිමිකමක්ම සහ ණය ගෙවීමක්ම වෙන්නේ එක ආරක්ෂිත දත්ත ගබඩා ගනුදෙනුවක් ඇතුළේ — ඒ නිසා බාගෙට ඉවර වුණ වාර්තා හැදෙන්නේ නෑ, StockMovement ප', 'CB POS ඇතුළේ හැම විකුණුමක්ම, මිලදී ගැනීමක්ම, වගකීම් හිමිකමක්ම සහ ණය ගෙවීමක්ම වෙන්නේ එක ආරක්ෂිත දත්ත ගබඩා ගනුදෙනුවක් ඇතුළේ — ඒ නිසා බාගෙට ඉවර වුණ වාර්තා හැදෙන්නේ නෑ, StockMovement පේළි ඉබේම වැටෙනවා, ලෙජර් වලට බැඳුණු ශේෂ හැදෙනවා, 12 වන පරිච්ඡේදයේ වාර්තා 23 ම එකපාර අප්ඩේට් වෙනවා. මුළු සිස්ටම් එකම එකට වැඩ කරන විදිහ පෙන්නන සම්පූර්ණ කතා 4ක් මෙන්න.

වැඩ ප්‍රවාහය 01 · හැම කඩේකටම · දෛනික පුරුද්ද

## උදේ කඩේ අරින තැන ඉඳන් රෑ Z-වාර්තාව දක්වා

ක්‍රියාවලිය: PIN ලොගින් → මුරය අරින්න (Float) → බිල් දැමීම සහ පොඩි වියදම් → දවල් X-Read → මුදල් ගණන් කිරීම සහ Z-වාර්තාව → ස්වයංක්‍රීය ඊමේල් සහ එන්ක්‍රිප්ට් බැකප්.

- උදේ 8:00 — මුරය අරින්න: කැෂියර් තමන්ගේ අනන්‍ය PIN එකෙන් ලොග් වෙලා, ආරම්භක කාසි සහ නෝට්ටු ටික ගණන් කරලා (උදා: Rs. 10,000.00 ) මුරය අරිනවා.

- දවස පුරා — වේගවත් බිල් දැමීම සහ පොඩි වියදම්: මුදල්, කාඩ්පත්, QR සහ මිශ්‍ර ගෙවීම් ලේසියෙන්ම කරන්න ( F5 / F10 , නැත්නම් F12 වලින් ක්ෂණික මුදල් ගෙවීම). තේ වලට හෝ බෑග් වලට Rs. 450.00 ක් ඕන වුණාම, නිකම්ම සල්ලි අදින්නේ නැතුව පැහැදිලි හේතුවක් එක්ක Cash Out එකක් දාන්න.

- දවල් 2:00 — මැද පරීක්ෂාව: මුර කළමනාකරණය ඇරලා මුරය වහන්නේ නැතුවම ලාච්චුවේ තියෙන්න ඕන මුදල බලන්න X-Read එකක් ප්‍රින්ට් කරන්න.

- රෑ 8:30 — මුරය ඉවර කරලා ගලපන්න: ලාච්චුවේ ඇත්ත මුදල් ගණන් කරලා දාලා මුරය ඉවර කරන්න ඔබන්න. CB POS හරිම වෙනස ගණන් හදලා, Z-වාර්තාව ප්‍රින්ට් කරලා, අඩුපාඩු හෝ වැඩිපුර මුදල් කෙලින්ම මුර වෙනස්කම් වාර්තාවට දානවා.

- රෑ 9:00 — හිත නිදහසින් වහන්න: CB POS එක අයිතිකරුගේ ඊමේල් එකට ස්වයංක්‍රීය දිනපතා විකුණුම් සාරාංශය යවලා, ඇප් එක වහද්දී එන්ක්‍රිප්ට් බැකප් එකකුත් සේව් කරනවා.

වැඩ ප්‍රවාහය 02 · මිලදී ගැනීම් · නිවැරදි ලාභය

## සැපයුම්කරු PO → GRN → AVCO පිරිවැය → තොග සහ ගෙවීම්

ක්‍රියාවලිය: අඩු තොග අනතුරු ඇඟවීම → මිලදී ගැනීමේ ඇණවුම (PO) → ලැබුණු තොග (GRN) → AVCO නැවත ගණනය → StockMovement සහ ගෙවිය යුතු ලෙජරය → සැපයුම්කරුට ගෙවීම.

- රාක්ක හිස් වෙන්න කලින් හඳුනාගන්න: අඩු තොග අනතුරු ඇඟවීම වාර්තාව ඇරලා යළි ඇණවුම් මට්ටමට වඩා අඩු භාණ්ඩ සැපයුම්කරු අනුව බලාගන්න.

- PO එකක් දාන්න: ඔයාගේ බෙදාහරින්නාට PO එකක් හදන්න. ඒකක පරිවර්තනය ඔන් කරලා තියෙනවා නම්, අතින් ගණන් හදන්නේ නැතුව කෙලින්ම පෙට්ටි වලින් ඇණවුම් කරන්න (උදා: පෙට්ටි 5 × 24 = කෑලි 120).

- බඩු ටික භාරගන්න (GRN): ලොරිය ආවම PO එක GRN එකකට හරවන්න. ඇත්තටම ලැබුණු ප්‍රමාණ, සැපයුම්කරුගේ ඉන්වොයිස් අංකය, කාණ්ඩ/කල් ඉකුත් දිනයන් (ඔන් කරලා නම්), සහ මාසික බදු වාර්තාවට ඕන Input VAT ටික දාන්න.

- පසුබිමෙන් ඉබේම හැදෙන ගිණුම්: GRN එක සේව් කළාම තොග ගණන් අප්ඩේට් වෙනවා, StockMovement පේළි වැටෙනවා, ලාභ & අලාභ වාර්තාව නිවැරදිව තියන්න බරිත සාමාන්‍ය පිරිවැය (AVCO) ආයෙත් හැදෙනවා, සහ නොගෙවපු බිල සැපයුම්කරු ගෙවිය යුතු ලෙජරයට එකතු වෙනවා.

- සැපයුම්කරුට ගෙවන්න: මුදල්, බැංකු හුවමාරු හෝ පසු දාතම චෙක්පතකින් ගෙවන්න. සැපයුම්කරුගේ ශේෂය එකපාර අඩු වෙලා, මුදල් ප්‍රවාහ වාර්තාවට වියදම වැටෙනවා.

වැඩ ප්‍රවාහය 03 · ඉලෙක්ට්‍රොනික සහ විදුලි උපකරණ · විකිණීමෙන් පසු විශ්වාසය

## Serial & වගකීම් විකුණුම → හිමිකම → සැපයුම්කරු RMA

ක්‍රියාවලිය: Serial/IMEI එක්ක විකුණුම → ස්වයංක්‍රීය වගකීම් ලියාපදිංචිය → කවුන්ටරේ F9 පරීක්ෂාව → හිමිකම් භාරගැනීම → සැපයුම්කරුට යැවීම (RMA) → විසඳුම සහ භාරදීම.

- චෙක්අවුට් එකේදී සටහන් කරන්න: දුරකථනයක්, බ්ලෙන්ඩරයක් හෝ ඩ්‍රිල් එකක් ස්කෑන් කරන්න. අනුක්‍රමික / IMEI අංක සටහන් කිරීම සහ වගකීම් ඔන් නිසා CB POS serial අංකය ඉල්ලනවා, නිෂ්පාදක වගකීම් ප්‍රතිපත්තිය (සහ ගත්ත දීර්ඝ කළ ප්ලෑන් එකක් තියෙනවා නම් ඒකත්) අමුණලා, කොන්දේසි සේව් කරලා, වගකීම් කාඩ් එක ප්‍රින්ට් කරනවා.

- මාස පහකට පස්සේ — ක්ෂණික පරීක්ෂාව: පාරිභෝගිකයෙක් මැකුණු තර්මල් රිසිට් එකක් අරන් චාජිං පෝට් දෝෂයකට එනවා. F9 ඔබලා, පෙට්ටියේ තියෙන serial අංකය ස්කෑන් කරලා තත්පර දෙකකින් වගකීම තියෙනවද කියලා බලන්න.

- භාරගැනීම සහ සැපයුම්කරුට යැවීම: වගකීම් හිමිකම් පුවරුවේ හිමිකම සටහන් කරලා, පාරිභෝගිකයාට ප්‍රින්ට් කරපු භාරගැනීමේ කුවිතාන්සියක් දීලා, භාණ්ඩය පරීක්ෂා කරලා බෙදාහරින්නාගේ යොමු අංකය එක්ක සැපයුම්කරුට යවන්න කියලා මාක් කරන්න.

- පරක්කු වෙන අයට මතක් කරලා වැඩේ ඉවර කරන්න: අලුත්වැඩියා අමතක නොවෙන්න හැම සතියෙම සැපයුම්කරු ළඟ (දින 14ට වැඩි) ෆිල්ටරය බලන්න. භාණ්ඩය හැදිලා ආවම හෝ බැර ලැබුණම, අලුත්වැඩියා වියදම හෝ සැපයුම්කරු බැර දාලා විසඳුවා කියලා (නැත්නම් තොගයෙන් මාරු කරලා) මාක් කරලා, ගෙනියද්දී භාරදුන්නා දාන්න. දෝෂ වැඩි මාදිලි ආයෙත් ගන්න කලින් මාසෙකට සැරයක් භාණ්ඩ / සැපයුම්කරු අනුව හිමිකම් බලන්න.

වැඩ ප්‍රවාහය 04 · තොග සහ ණය පොත · මුදල් පාලනය

## ණය පාරිභෝගිකයා → මාසික ගිණුම් විවරණය → ගෙවීම් ලබාගැනීම

ක්‍රියාවලිය: ණය සීමාව → ණය විකුණුම (+ VAT බදු ඉන්වොයිසිය) → පැහැර හැරුනු වාර්තාව → මාසික ගිණුම් විවරණය → ගෙවීම් ලබාගැනීම.

- මුලින්ම කොන්දේසි පැහැදිලිව දාන්න: විශ්වාසවන්ත හෝටලයකට, කොන්ත්‍රාත්කරුවෙකුට හෝ නිතර එන පාරිභෝගිකයෙකුට ගැළපෙන ණය සීමාවක් (උදා: Rs. 150,000.00 ) සහ VAT බදු ඉන්වොයිසි ඉල්ලනවා නම් තහවුරු කරපු ඉලක්කම් 9ක TIN අංකයක් දාලා පාරිභෝගික ගිණුමක් හදන්න.

- ආරක්ෂිතව ණයට විකුණන්න: චෙක්අවුට් එකේදී පාරිභෝගිකයා තෝරලා ( F2 ) ණය ක්‍රමයෙන් බිල ඉවර කරන්න. CB POS ඉබේම ලෙජර් සටහනක් දානවා, කළමනාකරු PIN එකෙන් අනුමත කළොත් මිසක් ණය සීමාව පන්නන විකුණුම් නවත්වනවා.

- පැහැදිලිව මතක් කරන්න: මාසේ අන්තිමට පැහැර හැරුනු පාරිභෝගිකයෝ වාර්තාවෙන් පරක්කු දින ගණනයි අන්තිම ගෙවීම් දිනයයි බලලා, පාරිභෝගිකයාගේ පිළිවෙළ ගිණුම් විවරණය ප්‍රින්ට් හෝ අපනයනය කරන්න.

- ගෙවීම් දාලා ණය ඉඩ ආයෙත් හදන්න: ගැනුම්කරු චෙක්පතකින් හෝ බැංකු හුවමාරුවකින් Rs. 80,000.00 ක් ගෙව්වම ගෙවීම් ලබාගැනීම ඔබන්න. එයාගේ හිඟ ශේෂය එකපාර අඩු වෙනවා, ගන්න පුළුවන් ණය ඉඩ ආයෙත් හැදෙනවා, ඒ ගෙවීම මුදල් ප්‍රවාහ සහ ගෙවීම් ක්‍රම සාරාංශය වාර්තා දෙකම අප්ඩේට් කරනවා.

එකම සම්බන්ධිත ලෙජරයක්: උඩ තියෙන හැම වැඩ ප්‍රවාහයකින්ම තොග, මුදල්, ණය, බදු සහ විගණන වාර්තා ඉබේම ලියවෙනවා — ඒ නිසා 12 වන පරිච්ඡේදයේ වාර්තා 23 දෙපාරක් ටයිප් නොකරම හැමවෙලේම නිවැරදිව තියෙනවා.', 'published', '115', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-troubleshooting-si', 'manual-troubleshooting', 'si', (SELECT id FROM docs_categories WHERE slug='troubleshooting'), 'troubleshooting', 'යතුරුපුවරු කෙටිමං, දෝෂ විසඳුම් සහ අපේ පෞද්ගලිකත්ව පොරොන්දුව', 'මේ පරිච්ඡේදය ප්‍රින්ට් කරලා ඔයාගේ මුදල් කවුන්ටරේ ළඟ තියාගන්න. විකුණුම් තිරයේ හැම යතුරුපුවරු කෙටිමඟක්ම, නිතර එන ගැටලු හතකට සරල සිංහල විසඳුම්, CB POS පිළිබඳව කවුළුව, සහ අපේ විවෘත-මූල', 'මේ පරිච්ඡේදය ප්‍රින්ට් කරලා ඔයාගේ මුදල් කවුන්ටරේ ළඟ තියාගන්න. විකුණුම් තිරයේ හැම යතුරුපුවරු කෙටිමඟක්ම, නිතර එන ගැටලු හතකට සරල සිංහල විසඳුම්, CB POS පිළිබඳව කවුළුව, සහ අපේ විවෘත-මූලාශ්‍ර, කිසිම දත්තයක් එකතු නොකරන (zero-telemetry) සහතිකය මේ ඇතුළේ තියෙනවා.

## 17.1 සම්පූර්ණ යතුරුපුවරු කෙටිමං වගුව

CB POS ඇතුළේ මේ ලැයිස්තුවම බලන්න විකුණුම් තිරයේ ඕනම වෙලාවක F1 ඔබන්න.

කෙටිමඟ / විකුණුම් ක්‍රියාව

F1 / යතුරුපුවරු කෙටිමං උදව් තිරය

F2 / පාරිභෝගිකයා තෝරන්න

F3 / දියුණු සෙවීම

F4 / පේළියේ ප්‍රමාණය වෙනස් කරන්න

F5 / ගෙවීම සකසන්න (හැම ක්‍රමයක්ම)

F6 / බිල තියාගන්න / අත් හිටුවන්න

F7 / තියාගත් බිල ආපහු ගන්න

F8 / මුදල් ලාච්චුව අරින්න

F9 / වගකීම් පරීක්ෂාව

F10 / ගෙවීම සකසන්න (අමතර යතුර)

F11 / මිල පුවරුව (දෛනික මිල)*

F12 / ඉක්මන් ගෙවීම (ක්ෂණික මුදල්)

Shift + F1 / CB POS පිළිබඳව කවුළුව (සැකසුම් ශීර්ෂය)

කෙටිමඟ / කාට් සහ සංස්කරණ ක්‍රියාව

Ctrl + B / බිල්පත් වට්ටම දාන්න

Ctrl + L / අයිතම වට්ටම දාන්න

Ctrl + P / අයිතම මිල වෙනස් කරන්න

Ctrl + Backspace / තේරූ අයිතමය අයින් කරන්න

Ctrl + N / අයිතමයට සටහනක් දාන්න

Ctrl + D / මුදල් ලාච්චුව අරින්න

Ctrl + Z / අයින් කළ අයිතමය නැවත ගන්න

Ctrl + Alt + C / ගණක යන්ත්‍රය අරින්න

PgUp / කාට් එකේ පළමු අයිතමයට යන්න

PgDn / කාට් එකේ අන්තිම අයිතමයට යන්න

↑ / ↓ / කාට් එකේ උඩ/පහළ යන්න

Enter / සෙවීමෙන් අයිතමයක් එකතු කරන්න

Delete / වත්මන් බිල අවලංගු කරන්න

Esc / කවුළුව වහන්න / අවලංගු කරන්න

* F1 තිරයේ F11 පේන්නේ මිල පුවරුව විශේෂාංගය ඔන් කරලා, ලියන්න පුළුවන් ටර්මිනලයක (තනියම හෝ මේන් පීසී) වැඩ කරනකොට විතරයි.

## 17.2 ප්‍රායෝගික දෝෂ විසඳුම් මාර්ගෝපදේශය

මොකද වුණේ / බොහෝ විට හේතුව / ඉක්මන් සරල විසඳුම

Windows SmartScreen “Windows protected your PC” කියලා කියනවා / තවම මුදල් ගෙවාපු වාණිජ සහතිකයක් නැති අලුත් විවෘත-මූලාශ්‍ර installer එකක් නිසයි. / ඔයා ඩවුන්ලෝඩ් කළේ නිල github.com/ceybyte/cbpos-releases හෝ ceybyte.com වලින්මද කියලා තහවුරු කරගන්න. එක සැරයක් More info → Run anyway ඔබන්න. අප්ඩේට් කළා කියලා කඩේ දත්ත කවදාවත් මැකෙන්නේ නෑ.

තර්මල් ප්‍රින්ටරය වැඩ නෑ / ලාච්චුව ඇරෙන්නේ නෑ / USB කේබල් බුරුල් වෙලා, කඩදාසි ඉවර වෙලා, Windows queue එක නැවතිලා, නැත්නම් වැරදි ප්‍රින්ටරය/පින් එක තෝරලා. / පවර් ලයිට් එකයි කඩදාසි රෝලයි බලන්න. සැකසුම් → හාඩ්වෙයාර් → ප්‍රින්ටර් ඇරලා, ප්‍රින්ටර් ලිස්ට් එක රිෆ්‍රෙෂ් කරන්න ඔබලා, ඔයාගේ ප්‍රින්ටරය තෝරලා ටෙස්ට් ප්‍රින්ට් ඔබන්න. ලාච්චුව හිර වෙලා නම් කැපීම & ලාච්චුව යටතේ ලාච්චු පින් එක Pin 2 සහ Pin 5 අතර මාරු කරලා බලන්න.

බාර්කෝඩ් ස්කෑනරය අයිතම දාන්නේ නෑ (හෝ අමුතු අකුරු ටයිප් වෙනවා) / ස්කෑනරය USB HID කීබෝඩ් ක්‍රමයට නැත්නම් Enter (CR/LF) අවසානය නැතුව තියෙන්නේ. / මුලින් Notepad එකට භාණ්ඩයක් ස්කෑන් කරලා බලන්න — අංක ටයිප් වෙලා අලුත් පේළියකට යන්න ඕන. එහෙම නැත්නම්, ස්කෑනරයේ පොතේ තියෙන “Add CR/LF (Enter) Suffix” බාර්කෝඩ් එක ස්කෑන් කරන්න. ඊට පස්සේ සැකසුම් → සිස්ටම් එක → POS හැසිරීම යටතේ ක්ෂණික ස්කෑන් ඔන්ද කියලා බලන්න.

කැෂියර්ට හෝ Admin ට PIN එක අමතක වෙලා / PIN එක අමතක වීම, නැත්නම් වැරදි උත්සාහ වැඩි වෙලා තාවකාලිකව ලොක් වීම. / ලොක් ටයිමරය ඉවර වෙනකම් ඉන්න. වෙනත් සක්‍රීය Admin කෙනෙක් කළමනාකරණය → පරිශීලකයින් ඇරලා, සේවක ගිණුම සංස්කරණය කරලා අලුත් අනන්‍ය PIN එකක් සේව් කරන්න. හැමවෙලේම විශ්වාසවන්ත Admin ගිණුම් දෙකක් තියාගන්න.

“Stale Shift” අනතුරු ඇඟවීම (පැය 24ට වඩා ඇරිලා) / ඊයේ කැෂියර් මුරය ඉවර නොකරම පරිගණකය වහලා. / මුර කළමනාකරණයේ බලහත්කාරයෙන් අවසන් කරන්න… ඔබන්න (Manager හෝ Admin අවසර ඕන). ගණන් කරපු ලාච්චු මුදල දාන්න — ෂුවර් නැත්නම් නොදන්නා ලෙස තෝරන්න — ඊට පස්සේ අදට අලුත් මුරයක් අරින්න.

LAN සින්ක් ඔෆ්ලයින් හෝ අවසර නෑ කියලා පෙන්නනවා / මේන් පීසී IP එක වෙනස් වෙලා, Windows Firewall එක port 5555 නවත්තලා, නැත්නම් Shared Secret ගැළපෙන්නේ නෑ. / බිල් දාන එක දිගටම කරන්න — ලෝකල් SQLite ඔෆ්ලයින් වැඩ කරනවා. මේන් පීසී එක ඔන්ද කියලා බලන්න, සැකසුම් → නෙට්වර්ක් → LAN සින්ක් ඇතුළේ IP එක බලන්න, Private නෙට්වර්ක් firewall එකෙන් port 5555 වලට ඉඩ දෙන්න, Shared Secret එක හරියටම සමානද බලලා සින්ක් සම්බන්ධතාවය ටෙස්ට් කරන්න ඔබන්න.

Gmail SMTP ඊමේල් යන්නේ නෑ (“535” / Auth error) / අකුරු 16ක Google App Password එකක් වෙනුවට සාමාන්‍ය Gmail ලොගින් මුරපදය දාලා තියෙන්නේ. / myaccount.google.com → Security ගිහින් 2-Step Verification ඔන් කරලා, “CB POS” නමින් App Password එකක් හදාගන්න. සැකසුම් → සාප්පුවේ තොරතුරු → ඊමේල් ඇතුළේ Gmail පාවිච්චි කරන්න ඔබලා, අකුරු 16 හිස්තැන් නැතුව පේස්ට් කරන්න.

## 17.3 CB POS පිළිබඳව, GNU GPLv3 බලපත්‍රය සහ Zero-Telemetry පොරොන්දුව

## CB POS පිළිබඳව කවුළුව

පැති තීරුවෙන් හෝ සැකසුම් ශීර්ෂයෙන් ( Shift + F1 ) ඕනම වෙලාවක CB POS පිළිබඳව අරින්න. එතනින් ඔයාගේ හරියටම CB POS වර්ෂන් එක බලන්න, මේ පරිශීලක අත්පොත අරින්න, යාවත්කාලීන පරීක්ෂා කරන්න, ගැටලුවක් දන්වන්න, නව අදහසක් යෝජනා කරන්න, නැත්නම් LICENSE , PRIVACY.md සහ THIRD_PARTY_NOTICES.txt ඇප් එක ඇතුළෙම කියවන්න පුළුවන්.

## විවෘත-මූලාශ්‍ර නිදහස (GNU GPLv3)

CB POS කියන්නේ GNU General Public License v3.0 (GPLv3) යටතේ නිකුත් කරපු නොමිලේ මෘදුකාංගයක්. කඩේ හැම කවුන්ටරයකම දාන්න, මූල කේතය බලන්න, සහ මාසික ගාස්තු හෝ රහස්‍ය ෆයිල් ආකෘති වලට හිර නොවී ඔයාගේ විකුණුම්, තොග සහ බදු ඉතිහාසයෙන් 100% ක්ම ඔයා ළඟම තියාගන්න ඔයාට පූර්ණ නිදහස තියෙනවා.

## Zero-Telemetry පෞද්ගලිකත්ව සහතිකය

CB POS ඇතුළේ කිසිම telemetry එකක් නෑ — Google Analytics නෑ, Mixpanel හෝ PostHog නෑ, Sentry හෝ Crashlytics නෑ, දැන්වීම් ID නෑ. අන්තර්ජාලය පාවිච්චි වෙන්නේ ඔයාම පාලනය කරන මේ ක්‍රම පහෙන් විතරයි :

- යාවත්කාලීන පරීක්ෂාව: GitHub Releases වෙත විකල්ප HTTPS පරීක්ෂාව ( සැකසුම් → සිස්ටම් එක → යාවත්කාලීන වලින් ඕෆ් කරන්න පුළුවන්). කඩේ දත්ත කිසිවක් යවන්නේ නෑ.

- SMTP ඊමේල්: ඔයාගේ පරිගණකයෙන් කෙලින්ම ඔයාගේ මේල් සර්වරයට — CeyByte හරහා යන්නේ නෑ.

- LAN සින්ක්: ඔයාගේ කඩේ පෞද්ගලික දේශීය නෙට්වර්ක් එක ඇතුළෙම තියෙනවා (පෙරනිමි port 5555 ).

- විකල්ප PostgreSQL: සම්බන්ධ වෙන්නේ ඔයාම සකසපු දත්ත ගබඩා සර්වරයට විතරයි.

- බාහිර සබැඳි: කිසිම කඩේ දත්තයක් නැතුව ඔයාගේ වෙබ් බ්‍රව්සරයෙන් ඇරෙනවා.

ඔයාගේ ලෝකල් කඩේ දත්ත තියෙන තැන: Windows: %LOCALAPPDATA%\CB POS · macOS: ~/Library/Application Support/CB POS · Linux: ~/.local/share/cbpos

## කර්තෘ සටහන

CB POS v1.5.0 — සාප්පු හිමියාගේ අත්පොත · සන්සුන්, විශ්වාසවන්ත මෙවලම් ලැබිය යුතු ශ්‍රී ලාංකික සාප්පු හිමියන්, කැෂියර්වරුන්, ගබඩාකරුවන් සහ ගණකාධිකාරීන් වෙනුවෙන් ලියන ලදී.

ප්‍රකාශක සහ නඩත්තුකරු

Ceylon Byte (Pvt) Ltd (CeyByte) · වෙබ් අඩවිය: ceybyte.com

නිකුතු සහ මූල කේතය: github.com/ceybyte/cbpos-releases

පෞද්ගලිකත්ව විමසීම්: privacy@ceybyte.com

සංස්කරණය සහ භාෂාව

සංස්කරණය: v1.5.0 (සිංහල සංස්කරණය)

English, සිංහල සහ தமிழ் භාෂා වලින් සකසා ඇත

බලපත්‍රය: GNU GPLv3 · Offline-First · Zero Telemetry', 'published', '116', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-setup-wizard-ta', 'manual-setup-wizard', 'ta', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'setup-wizard', 'முதல் திறப்பு, அமைப்பு வழிகாட்டி & உள்நுழைவு', 'CB POS செட் பண்ண இன்டர்நெட் கனெக்‌ஷனோ, கிளவுட் சந்தாவோ, டெக்னீஷியனோ தேவையில்லை. முதல் முறை திறக்கும்போதே ஒரு சின்ன நாலு-படி அமைப்பு வழிகாட்டி உங்க கடை விவரங்களை வாங்கிக்கிட்டு, கடை', 'CB POS செட் பண்ண இன்டர்நெட் கனெக்‌ஷனோ, கிளவுட் சந்தாவோ, டெக்னீஷியனோ தேவையில்லை. முதல் முறை திறக்கும்போதே ஒரு சின்ன நாலு-படி அமைப்பு வழிகாட்டி உங்க கடை விவரங்களை வாங்கிக்கிட்டு, கடை வகைக்கு ஏத்த அம்சங்களைத் தானா செட் பண்ணி, பிரிண்டரை இணைச்சு, உங்க நிர்வாகி கணக்கிற்குத் தனிப்பட்ட PIN வச்சி பாதுகாக்கும்.

முதல் இன்ஸ்டால்ல Windows SmartScreen செய்தி: CB POS என்பது Ceylon Byte இலவசமா கொடுக்குற சமூகப் பதிப்பு. அதனால முதல் முறை இன்ஸ்டாலரை ரன் பண்ணும்போது Windows Defender SmartScreen “Windows protected your PC” ன்னு காட்டலாம். இன்ஸ்டாலரை அதிகாரப்பூர்வ CeyByte பக்கத்துல இருந்துதான் டவுன்லோட் பண்ணினீங்கன்னு உறுதிப்படுத்திட்டு, More info கிளிக் பண்ணி Run anyway அழுத்துங்க.

## 4-படி அமைப்பு வழிகாட்டி

## படிப்படியான வழிகாட்டல்

- படி 1/4 — கடை விவரங்கள்: உங்க கடை பெயர் * (கட்டாயம்), முகவரி , தொலைபேசி , மற்றும் விருப்பமிருந்தால் VAT எண் ஆகியவற்றை போடுங்க. இந்த வரிகள்தான் எல்லா ரசீது மற்றும் விலைப்பட்டியலின் மேல பிரிண்ட் ஆகும். அடுத்து கிளிக் பண்ணுங்க.

- படி 2/4 — கடை வகை: உங்க கடைக்கு பொருத்தமானதைத் தேர்ந்தெடுங்க: மளிகைக் கடை , மருந்தகம் , வன்பொருள் , ஆடைகள் , தொலைபேசி மற்றும் மின்னணுவியல் , புத்தகக் கடை , பேக்கரி , அல்லது பிற . மருந்தகத்துக்கு தொகுதி காலாவதி, மின்னணுவியல் கடைக்கு உத்தரவாதம் மாதிரி தேவையான அம்சங்களை CB POS தானாவே ஆன் பண்ணிடும். இதை அமைப்புகளில் எப்ப வேணாலும் மாத்திக்கலாம்.

- படி 3/4 — வன்பொருள் அமைப்பு: ரசீது அச்சுப்பொறி (Windows பிரிண்டர், IP வழியா நெட்வொர்க் பிரிண்டர், அல்லது VID:PID மூலமா USB நேரடி), தேவைன்னா A4 அச்சுப்பொறி , அப்புறம் காகித அகலம் ( 80mm அல்லது 58mm ) தேர்ந்தெடுங்க. பிரிண்டர் இன்னும் பெட்டியில இருந்தா இல்லை — பின்னர் அமை ன்னு விட்டுட்டு அமைப்பை முடிங்க.

- படி 4/4 — பாதுகாப்பு: உங்க நிர்வாகி PIN -ஐ (4 முதல் 6 எண்கள் மட்டுமே) உருவாக்கி, PIN உறுதிப்படுத்து கட்டத்துல மறுபடி போடுங்க. முடி கிளிக் பண்ணுங்க.

## முதல் நாள் விரைவு சரிபார்ப்பு

- பில் புத்தகம் அல்லது பதிவில இருக்கிற சரியான கடைப் பெயரைச் சரிபார்த்துப் போட்டிருக்கீங்களா.

- வாடிக்கையாளர்கள் ரசீதைப் பார்த்து கால் பண்ண ஏரியா கோடோடு தொலைபேசி எண் போட்டிருக்கீங்களா.

- கடை VAT பதிவு செஞ்சிருந்தா மட்டும் VAT எண் சேர்த்திருக்கீங்களா.

- ரசீது ரோல் அகலம் உறுதியா: 80mm (வழக்கமான அகலம்) அல்லது 58mm (சின்னது).

- நிர்வாகி PIN மனசுல பதிச்சு பாதுகாப்பான இடத்துல எழுதி வைங்க — மானிட்டர்ல ஒட்டி வைக்காதீங்க.

இயல்புநிலை PIN பாதுகாப்பு எச்சரிக்கை: வழிகாட்டிக்கு வெளியில புது டேட்டாபேஸ் உருவாக்கப்பட்டா, CB POS ஒரு தற்காலிக நிர்வாகி கணக்கை (பயனர் பெயர் admin , PIN 1234 ) உருவாக்கும். உண்மையான கடையில எப்பவும் 1234 வச்சி ஓட்டாதீங்க. உடனே நிர்வாகி PIN-ஐ மாத்திட்டு, அத்தியாயம் 13-ல ஒவ்வொரு காஷியருக்கும் தனி PIN கொடுங்க.

## தினமும் காலை உள்நுழைவது

- மும்மொழி வரவேற்பு: Welcome / ආයුබෝවන් / வணக்கம் ன்னு காட்டும்; அதனால எல்லா ஊழியர்களுக்கும் முதல் வினாடியிலிருந்தே பழக்கமா இருக்கும்.

- PIN உள்ளீட்டுக் கட்டம்: கீபோர்டுல உங்க 4–6 இலக்க PIN-ஐ டைப் பண்ணி Enter அழுத்துங்க. ஒவ்வொரு PIN-உம் ஒரே ஒரு ஆளுக்கு மட்டும் — பட்டியல்ல இருந்து பயனர் பேரைத் தேட வேண்டியதில்லை.

- திரை நம்பர் பேட்: டச்ஸ்கிரீனுக்கு ரொம்ப வசதி. 0–9 எண்களைத் தட்டி, C கொண்டு அழிச்சு, Enter அழுத்தி உள்ளே போங்க.

- லாக்அவுட் & நிறுத்திய பில் பாதுகாப்பு: பலமுறை தப்பான PIN போட்டா எத்தனை வாய்ப்பு பாக்கி இருக்குன்னு காட்டி, கொஞ்ச நேரம் டில்லை லாக் பண்ணிடும். வண்டியில பொருட்கள் இருக்கும்போது லாக் அவுட் பண்ணினா, அந்த பில்லை CB POS தானாவே நிறுத்தி வச்சிடும்; F7 மூலம் திரும்ப எடுக்க அதோட பில் எண்ணையும் காட்டும்.

மஹரகம கடைல ஒரு சாதாரண திங்கட்கிழமை காலை: நீங்க காலை 7:45-க்கு கடைக்கு வந்து PC-ஐ ஆன் பண்ணி, உங்க 4-இலக்க நிர்வாகி PIN-ஐ போட்டு நேத்தைய க்ளோசிங் கணக்கைப் பாக்குறீங்க. 8:00 மணிக்கு காஷியர் அவங்க சொந்த PIN-ல உள்நுழையுறாங்க. மதியம் 1:00 மணிக்கு சாப்பாட்டு நேர மாற்றத்துல ஒரு வாடிக்கையாளர் இன்னும் சாமான் எடுத்துக்கிட்டு இருக்கும்போது லாக் அவுட் பண்ணினா கூட, அந்த வண்டி தானாவே நிலுவை பில்லா சேவ் ஆகிடும் — ஒண்ணும் காணாம போகாது.

தனித்தனி PIN ஏன் முக்கியம்: முதல் வாரம் ஒரே நிர்வாகி PIN-ஐ எல்லாரும் பகிர்ந்துக்குறது ஈசியா தோணும்; ஆனா பணப்பெட்டியில காசு குறைஞ்சாலோ, வித்தியாசமான தள்ளுபடி நடந்தாலோ அப்பதான் பிரச்சினை தெரியும். அத்தியாயம் 13-ல தனி PIN உருவாக்க ரெண்டே நிமிஷம் தான்; அது இருந்தா ஒவ்வொரு பில், ரத்து, காசு எடுப்பு எல்லாத்துலயும் உண்மையான ஆள் பேர் பதிவாகும்.

இணைப்பு: கடை விவரங்கள் ரசீது & VAT விலைப்பட்டியல் (அத். 11) -ல பிரிண்ட் ஆகும் · பிரிண்டர்கள் POS பில்லிங் (அத். 3) மற்றும் லேபிள் பிரிண்ட் (அத். 5) -க்கு உதவும் · தனி PIN-கள் பயனர்கள் & பதவிகள் (அத். 13) -ல நிர்வகிக்கப்படும்.', 'published', '100', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-dashboard-ta', 'manual-dashboard', 'ta', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'dashboard', 'பயன்படுத்தும் வழி & தினசரி முகப்பு பலகை', '“காலையில அஞ்சு நிமிஷம் முகப்பு பலகையைப் பார்த்தா, ராத்திரி முழுதும் கால்குலேட்டர் தட்டுறதைவிட தெளிவா கடை நிலவரம் புரியும்.”', '“காலையில அஞ்சு நிமிஷம் முகப்பு பலகையைப் பார்த்தா, ராத்திரி முழுதும் கால்குலேட்டர் தட்டுறதைவிட தெளிவா கடை நிலவரம் புரியும்.”

CB POS-ல இருக்கிற எல்லா கருவிகளும் ஒரே அமைதியான இடது பக்கப் பட்டையில இருக்கு — மறைஞ்சிருக்கிற மெனுக்களோ, நெரிசலான டூல்பார்களோ இல்ல. மேல எப்பவும் தெரியுற மெல்லிய பட்டையில நேரடி கடிகாரம், POS / விற்பனை பட்டன், உதவி & விபரம் ( Shift+F1 ), அப்புறம் லாக் அவுட் இருக்கும். உங்க முகப்புத் திரையான முகப்பு பலகை முடிஞ்ச ரசீதுகளை தெளிவான விற்பனைப் போக்கா, வரி கணக்கா, முன்கூட்டிய எச்சரிக்கை அட்டைகளா தானாவே மாத்திக் காட்டும்.

- இடது பக்கப் பட்டை: முகப்பு பலகை, சரக்கு மேலாண்மை, கொள்முதல், வாடிக்கையாளர்கள், அறிக்கைகள், ஆவணங்கள், பயனர்கள், விலைப் பட்டியல்கள், சலுகைகள், சரக்கு கட்டுப்பாடு, உத்தரவாதம் & பழுதுபார்ப்பு ஆகியவற்றிற்கு இடையே சுலபமா மாறலாம். லேப்டாப் திரையில பெரிய டேபிள் பார்க்கணும்னா பக்கப் பட்டையைச் சுருக்கு கிளிக் பண்ணுங்க.

- மேல்பட்டை & உடனடி உதவி: தேதி, நேரடி கடிகாரத்தோட நேரா கவுண்டருக்குப் போக POS / விற்பனை பட்டன் இருக்கும். எந்த திரையில இருந்தும் Shift+F1 அழுத்தி வெர்ஷன் எண், உரிம விபரம், வழிகாட்டி இணைப்புகளோட உதவி & விபரம் திறக்கலாம் (POS-க்குள்ள வெறும் F1 அழுத்தினா கீபோர்ட் ஷார்ட்கட் திறக்கும்).

- மாதாந்திர விற்பனை வரைபடம்: ஆண்டு தலைப்புக்கு பக்கத்துல உள்ள இடது/வலது அம்புகளை வச்சி இந்த வருஷத்தையும் போன வருஷத்தையும் ஒப்பிடலாம். பக்கத்துல மொத்த விற்பனை யும் அதிக விற்பனை ஆன மாதம் விவரமும் தெரியும்.

- காலமுறை அறிக்கைகள் தேதி வரம்பு: உங்களுக்கு வேண்டிய ஆரம்ப/முடிவு தேதியைப் போட்டு, மத்த டில்கள்ல முடிஞ்ச புது பில்களைப் பார்க்க புதுப்பி அழுத்துங்க.

- முக்கிய எண்கள் & மணிக்கு மணி விற்பனை: சராசரி ஆர்டர் மதிப்பு , விற்ற பொருட்கள் , தனித்த வாடிக்கையாளர்கள் , பரிவர்த்தனைகள் , நிகர வருமானம் , வசூலான VAT , SSCL கடப்பாடு எல்லாம் ஒரே வரிசையில தெரியும். மணிக்கு மணி விற்பனை வரைபடம் கடையில உண்மையா எப்ப கூட்டம் அதிகம்னு காட்டும்.

- முக்கிய பட்டியல்கள் & எச்சரிக்கை அட்டைகள்: தேர்ந்தெடுத்த காலத்துல முக்கிய பொருட்கள் , அதிக விற்பனை பிரிவுகள் , அதிகம் வாங்கின வாடிக்கையாளர்கள் காட்டும். அதோட ரெண்டு முக்கிய அட்டைகள்: விரைவில் காலாவதியாகிறது (அத். 6-க்கு நேரா போக தொகுதிகளைப் பார்க்கவும் கிளிக் பண்ணுங்க) மற்றும் உத்தரவாத கோரிக்கைகள் ( திறந்த கோரிக்கைகள் , பெற தயாராக உள்ளது , சப்ளையரிடம் (14 நாட்களுக்கு மேல்) ).

## காலை 60-விநாடி பார்வை பழக்கம்

- விரைவில் காலாவதியாகிறது அட்டையைப் பாருங்க; மருந்து, தின்பண்டம், பால் பாக்கெட் ஏதாவது காலாவதி நெருங்கினா தொகுதிகளைப் பார்க்கவும் கிளிக் பண்ணுங்க.

- உத்தரவாத கோரிக்கைகள் பாருங்க; பெற தயாராக உள்ளது அல்லது 14 நாட்களுக்கு மேல சப்ளையர் கிட்ட இருக்கிற பொருட்களுக்கு ஒரு போன் போட்டுடுங்க.

- காலமுறை அறிக்கைகள் தேதியை நேத்தைய நாளுக்கு மாத்தி, பரிவர்த்தனைகள் மற்றும் நிகர வருமானம் நேத்தைய Z-அறிக்கையோட பொருந்துதான்னு உறுதிப்படுத்துங்க.

- கவுண்டரைத் திறக்க மேல்பட்டையில POS / விற்பனை தட்டுங்க.

## யாருக்கு எந்த பக்கப் பட்டை தெரியும்?

பக்கப் பட்டை பிரிவு / காஷியர் / உரிமையாளர் / மேலாளர்

POS / விற்பனை / எப்பவும் தெரியும் / எப்பவும் தெரியும்

சரக்கு மேலாண்மை / அனுமதி தந்தா மட்டும் / முழு அணுகல்

அறிக்கைகள் & ஆவணங்கள் / குறைவான / மறைந்தது / முழு அணுகல் + லாப வரம்பு

பயனர்கள் & அமைப்புகள் / மறைந்திருக்கும் / நிர்வாகி (அல்லது மேலாளர் அனுமதி)

திரை ஏன் ஸ்லோ ஆகாம இருக்கு: முகப்பு பலகை கணக்குகள் பின்னணியில லோட் ஆகும், அதனால ஜன்னல் உறைஞ்சு நிக்காது. வருஷக்கணக்கான ரசீதுகள் இருந்தாலும், வரைபடம் அப்டேட் ஆகும்போதே நீங்க உடனே வேற பக்கத்துக்கோ POS கவுண்டருக்கோ மாறிக்கலாம்.

இணைப்பு: நேரடி எண்கள் POS பில்லிங் (அத். 3) , காலாவதி தொகுதிகள் (அத். 6) , மற்றும் உத்தரவாத கோரிக்கைகள் (அத். 10) -ல இருந்து வருது · அச்சிடும் முழு அறிக்கைகள் அறிக்கை மையம் (அத். 12) -ல இருக்கு.', 'published', '101', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-checkout-ta', 'manual-checkout', 'ta', (SELECT id FROM docs_categories WHERE slug='cashiering'), 'checkout', 'கவுண்டர் விற்பனை — POS பில்லிங்', 'விற்பனைத் திரை கீபோர்டு மற்றும் பார்கோட் வேகத்துக்கு ஏத்த மாதிரி செஞ்சிருக்கோம் — மவுஸை தொடாமலே ஒரு முழு கூடையையும் பில் போடலாம். எடை போடுற பொருட்கள், தொகுதி காலாவதி தேர்வு, தொடர் ', 'விற்பனைத் திரை கீபோர்டு மற்றும் பார்கோட் வேகத்துக்கு ஏத்த மாதிரி செஞ்சிருக்கோம் — மவுஸை தொடாமலே ஒரு முழு கூடையையும் பில் போடலாம். எடை போடுற பொருட்கள், தொகுதி காலாவதி தேர்வு, தொடர் எண்கள், பிரித்துக் கட்டணம் செலுத்தல், விசுவாச புள்ளிகள், அதிகாரப்பூர்வ VAT வரி விலைப்பட்டியல்கள் எல்லாத்தையும் இது கையாளும். திடீர்னு கரண்ட் போனா கூட திறந்த வண்டியைப் பின்னணியில அமைதியா சேவ் பண்ணி வச்சிக்கும்.

- ஒருங்கிணைந்த தேடல் & ஸ்கேன் பட்டை: எந்த USB பார்கோட் ஸ்கேனரோடயும் கீபோர்டோடயும் வேலை செய்யும். தேடல் முறையை எல்லாம் , பார்கோட் , கோட் , அல்லது பேர் ன்னு மாத்தலாம். மேம்பட்ட தேடலைத் திறக்க எப்ப வேணாலும் F3 அழுத்துங்க.

- நேரடி வண்டி & வரிசை கட்டுப்பாடுகள்: அம்பு விசைகள் (அல்லது PgUp / PgDn ) வச்சி வரிசைகளுக்கு இடையே நகரலாம். அளவு, அலகு விலை, தள்ளுபடி, வரி, மொத்தம் எல்லாம் தெளிவா தெரியும். விரைவு செயல்களுக்கு எந்த வரிசையிலயும் வலது கிளிக் பண்ணுங்க.

- வாடிக்கையாளர் & புள்ளிகள் பிரிவு: முதல்ல சாதாரண வாடிக்கையாளர் ன்னு இருக்கும். வழக்கமான வாடிக்கையாளரை இணைக்க, அவங்க மொத்த விலைப் பட்டியலைத் தானா போட, புள்ளிகளைப் பார்க்க, அல்லது கடன் விற்பனை பண்ண + தேர்வு கிளிக் பண்ணுங்க (அல்லது F2 அழுத்துங்க).

- ஆர்டர்கள் & பரிவர்த்தனை பிரிவு: வாடிக்கையாளர் , தேடு , அளவு , நிறுத்து ( F6 ), மீட்டெடு ( F7 ), பணப்பெட்டி ( F8 ), ரத்து , திருப்பி , மற்றும் பணம் செலுத்து ( F5 / F10 ) எல்லாமே ஒரே கிளிக்ல.

## ஸ்கேன் முதல் ரசீது வரை பில் போடுறது

- ஸ்கேன் அல்லது தேடுங்க: பொருளை ஸ்கேன் பண்ணுங்க இல்லேன்னா பேர்ல சில எழுத்துக்களை டைப் பண்ணி Enter அழுத்துங்க. பருப்பு, சீனி, காய்கறி மாதிரி எடை பொருட்களுக்கு கேட்கும்போது சரியான எடையைப் போடுங்க.

- சிறப்புப் பொருள் கேள்விகள்: மருந்தக தொகுதிப் பொருளுக்கு காலாவதி & MRP காட்டி சரியான தொகுதியைக் கேட்கும். தொடர் எண் கொண்ட பொருளுக்கு IMEI / தொடர் எண் கேட்கும். வயது கட்டுப்பாட்டு பொருளுக்கு விரைவு உறுதிப்படுத்தல் கேட்கும்.

- வரிசைகளை வேகமா மாத்துங்க: அளவு மாற்ற F4 , வரிசை தள்ளுபடிக்கு Ctrl+L , பில் தள்ளுபடிக்கு Ctrl+B , விலை மாற்ற Ctrl+P (நிலையான MRP பொருட்களுக்குத் தானா தடுக்கப்படும்), குறிப்பு சேர்க்க Ctrl+N , வரிசையை நீக்க Ctrl+Backspace , தப்பித்தவறி நீக்கினதைத் திரும்ப எடுக்க Ctrl+Z .

- கட்டணம் வாங்குங்க: கட்டணத் திரையைத் திறக்க F5 அல்லது F10 அழுத்துங்க — அமைப்புகள்ல ஆன் பண்ணியிருந்தா விரைவு பண முடிப்புக்கு F12 அழுத்துங்க.

## முக்கிய கவுண்டர் ஷார்ட்கட்கள் (எல்லாம் பார்க்க F1 )

விசை / செயல்

F1 / கவுண்டர் கீபோர்ட் ஷார்ட்கட் பட்டியல்

F2 / வாடிக்கையாளர் தேர்வு / மாற்றம்

F3 / மேம்பட்ட பொருள் தேடல்

F4 / தேர்ந்தெடுத்த வரிசை அளவு மாற்றம்

F5 / F10 / கட்டணத் திரையைத் திற

F6 / இப்ப இருக்கிற பில்லை நிறுத்தி வை (Hold)

F7 / நிறுத்திய பில்லை மீட்டெடு (Recall)

F8 / பணப்பெட்டியைத் திற

F9 / உத்தரவாத சரிபார்ப்பு தேடல்

F11 / தினசரி விலைப் பலகை (ஆன் இருந்தா)

F12 / விரைவு பண முடிப்பு (கட்டணத் திரையில்: விற்பனை முடி)

Ctrl+Alt+C / உள்ளமைந்த கணிப்பான் (Calculator)

## நிறுத்திய பில் vs. புரோஃபார்மா vs. கடன் விற்பனை — எதை எப்ப போடணும்?

கவுண்டர் சூழ்நிலை / இதைப் பயன்படுத்துங்க / ஸ்டாக் குறையுமா? / பணம் வாங்குறோமா? / அப்புறம் எங்க பார்க்கலாம்

மத்தவங்க காத்திருக்கும்போது வாடிக்கையாளர் சீனி எடுக்கப் போயிருக்காரு / நிறுத்து ( F6 ) / இல்லை — வண்டி நிறுத்தி மட்டும் வச்சிருக்கு / இல்லை / கவுண்டர்லயே மீட்டெடு ( F7 ) அழுத்துங்க

பள்ளிக்கூடம், ஆஃபீஸ், கான்ட்ராக்டர் எழுத்துப்பூர்வ விலை மதிப்பீடு கேட்குறாங்க / புரோஃபார்மா இன்வாய்ஸ் / இல்லை — விலை மதிப்பீடு மட்டும் / இல்லை / ஆவணங்கள் → நேரா விற்பனையா மாத்தலாம் (அத். 11)

நம்பிக்கையான வழக்கமான வாடிக்கையாளர் மாசக் கடைசியில கொடுக்கிறதா சாமான் எடுத்துட்டு போறாரு / கடன் விற்பனை / ஆம் — விற்பனை முடிஞ்சது / வாடிக்கையாளர் பாக்கியில பதியும் / வாடிக்கையாளர்கள் கடன் லெட்ஜர் & ஸ்டேட்மெண்ட் (அத். 8)

## பிரித்துக் கட்டணம், புள்ளிகள் & VAT வரி விலைப்பட்டியல்

- கட்டண முறை & பிரித்துப் போடுதல்: முறையைத் தேர்ந்தெடுத்து, தொகையைப் போட்டு கட்டணம் சேர் (↵) கிளிக் பண்ணுங்க. உதாரணமா Rs. 4,500 பில்லுக்கு கார்டும் பணமுமா பிரிச்சுக் கட்டுறாங்களா? முதல்ல Rs. 2,000 கார்டு சேருங்க — CB POS உடனே மீதம்: Rs. 2,500.00 ன்னு காட்டும். பணம் இல்லாத முறைகள் பில் தொகைக்கு மேல போகாம தானா தடுக்கப்படுறதால, கார்டுக்கோ கடன் கணக்குக்கோ தப்பா அதிகமா வசூலிக்க முடியாது.

- விசுவாச புள்ளிகள் கழிவு: வாடிக்கையாளர் தேர்ந்தெடுக்கப்பட்டு, விசுவாச புள்ளிகள் ஆன்ல இருந்தா, புள்ளிகளைப் பயன்படுத்து கிளிக் பண்ணி அவங்க புள்ளி மதிப்பை பில்லுல இருந்து நேரா கழிக்கலாம்.

- VAT வரி விலைப்பட்டியல் விருப்பம்: VAT பதிவு செஞ்ச வணிக வாங்குபவர்களுக்கு, அதிகாரப்பூர்வ VAT வரி விலைப்பட்டியல் வெளியிட டிக் பண்ணி அவங்க பெயர், முகவரி, 9-இலக்க TIN போடுங்க (அத்தியாயம் 11-ல முழு விவரம் இருக்கு).

- முடி & பிரிண்ட்: மீதம் 0.00 ஆனதும் விற்பனை முடி (F12) கிளிக் பண்ணுங்க. மீதித் தொகை தெளிவா தெரியும், ரசீது பிரிண்ட் ஆகும், பணப்பெட்டி திறக்கும். பிரிண்டர்ல சின்ன கோளாறு வந்தாலும் சேவ் ஆன விற்பனை எப்பவும் போகாது.

## ரத்து (Void) vs. திருப்பிச்செலுத்தல் (Refund) — தப்புகளை சுத்தமா சரிசெய்றது

கட்டணம் வாங்குறதுக்கு முன்னாடி திறந்த வண்டியை நீக்க மட்டும்தான் ரத்து பயன்படுத்துங்க (அல்லது மேலாளர் அனுமதியோட, காரணம் பதிஞ்சு, வரி விலைப்பட்டியல் போடாத தப்பான பில்லுக்கு). வாடிக்கையாளர் பணம் கட்டி ரசீதோட வெளிய போன அப்புறம், ஸ்டாக் கணக்கு, பணக் கணக்கு, வரிப் பதிவு எல்லாம் சுத்தமா இருக்க திருப்பிச்செலுத்தல் பயன்படுத்துங்க. அதிகாரப்பூர்வ VAT வரி விலைப்பட்டியல் வெளியிட்டிருந்தா, சட்டப்பூர்வ வரித் தடயத்தைப் பாதுகாக்க நேரடி ரத்தை CB POS தடுக்கும்.

- POS பட்டியல்ல திருப்பி கிளிக் பண்ணி, ரசீது நம்பரைப் போட்டு அசல் விற்பனையைத் தேடுங்க (அல்லது கீழ இருக்கிற விற்பனை வரலாறு -ல சமீபத்திய பில்களைப் பாருங்க).

- திருப்பி வர்ற அளவைப் போட்டு, தெளிவான காரணத்தைத் தேர்ந்தெடுங்க: சேதமடைந்தது , தவறான பொருள் , வாடிக்கையாளர் முடிவை மாற்றிக்கொண்டார் , காலாவதியானது , அல்லது மற்றவை . தொடர் எண் கொண்ட பொருள்னா, திரும்ப வர்ற சரியான IMEI / தொடர் எண்ணைத் தேர்ந்தெடுக்கக் கேட்கும்.

- பணத்தை எப்படி திருப்பிக் கொடுக்குறீங்கன்னு உறுதிப்படுத்துங்க — பணம், கடன் புத்தகம், அல்லது கார்டு/QR திருப்பம். அனுமதி உள்ள மேலாளர்கள் காரணம் பதிஞ்சு வேற முறையிலயும் திருப்பிக் கொடுக்கலாம்.

- திருப்பிச்செலுத்தலை முடிங்க. ஸ்டாக் தானா சரக்குல திரும்பிச் சேரும், அசல் ரசீது நிலை பகுதி திருப்பி அல்லது திருப்பிச்செலுத்தப்பட்டது ன்னு மாறும்.

மின்தடை ஆட்டோசேவ் செயல்பாட்டுல: மழையில 30 பொருள் கொண்ட மளிகை கூடை பில் போட்டுக்கிட்டு இருக்கும்போது டில்லில UPS இல்லாமயே கரண்ட் போச்சுன்னு வச்சுக்கங்க. CB POS பின்னணியில உங்க வண்டியை அமைதியா மின்தடை ஆட்டோசேவ் ல சேமிச்சிருக்கும். PC திரும்ப ஆன் ஆகி உள்நுழையும்போது, ஒவ்வொரு பாக்கெட்டையும் மறுபடி ஸ்கேன் பண்ணாமலே உங்க வண்டியைத் திரும்ப எடுத்துக்கலாம்.

பாதுகாப்பான தடுப்பு விதி: அரிய பிழை ஏதாவதுல விற்பனை டேட்டாபேஸ்ல சேவ் ஆகலன்னா, விற்பனை சேமிக்கப்படவில்லை ன்னு CB POS தெளிவா எச்சரிக்கும்; பொருட்களைக் கொடுக்க வேண்டாம்னும் சொல்லும். F6 அழுத்தி வண்டியைப் பாதுகாப்பா நிறுத்தி வச்சுட்டு, பிரச்சினை சரியானதும் மறுபடி முயற்சி பண்ணுங்க.

இணைப்பு: கட்டணங்கள் ஷிப்ட் (அத். 4) -ல சேரும் · ஸ்டாக் சரக்கு மேலாண்மை (அத். 5) -ல அப்டேட் ஆகும் · கடன் விற்பனை வாடிக்கையாளர்கள் (அத். 8) -ல பதியும் · வரி விலைப்பட்டியல் ஆவணங்கள் (அத். 11) -ல சேமிக்கப்படும்.', 'published', '102', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-shifts-ta', 'manual-shifts', 'ta', (SELECT id FROM docs_categories WHERE slug='cashiering'), 'shifts', 'ஷிப்ட், பணப்பெட்டி & நாள் இறுதி மூடல்', 'தினமும் காலை சில்லறையோடதான் பணப்பெட்டி திறக்கும்; பெரும்பாலான நாட்கள்ல பாண் வண்டிக்கோ பால் சப்ளையருக்கோ குறைஞ்சது ஒரு சின்ன ரொக்கப் பணம் கொடுக்க வேண்டி வரும். CB POS ஒவ்வொரு காஷியர', 'தினமும் காலை சில்லறையோடதான் பணப்பெட்டி திறக்கும்; பெரும்பாலான நாட்கள்ல பாண் வண்டிக்கோ பால் சப்ளையருக்கோ குறைஞ்சது ஒரு சின்ன ரொக்கப் பணம் கொடுக்க வேண்டி வரும். CB POS ஒவ்வொரு காஷியரையும் தனித்தனி ஷிப்ட் ல கண்மூடி எண்ணிக்கை (blind count), தெளிவான காசு போடு / காசு எடு பதிவு, மதிய X-அறிக்கை, ராத்திரி தணிக்கை செஞ்ச Z-அறிக்கையோட கண்காணிக்குது.

## ஷிப்ட் ஆரம்பிப்பது (ஆரம்ப காசு)

- அன்னைக்கு முதல் முறை உள்நுழைஞ்ச உடனே ஷிப்ட் ஆரம்பி திரை தானா திறக்கும் — ஒவ்வொரு விற்பனையும் ஒரு உண்மையான ஆரம்ப காசுக்குச் சொந்தமா இருக்க இதைத் தவிர்க்க முடியாது.

- பணப்பெட்டியில இருக்கிற நோட்டு, சில்லறை காசுகளை எண்ணி (நோட்டு எண்ணிக்கை பெட்டியில அல்லது மொத்தக் கட்டத்துல) ஆரம்பத் தொகையை உறுதிப்படுத்துங்க.

- கவுண்டரைத் திறக்க ஷிப்ட் ஆரம்பி கிளிக் பண்ணுங்க.

## X-அறிக்கை vs. Z-அறிக்கை சுருக்கமா

சீட்டு / எப்ப பிரிண்ட் பண்ணணும் / ஷிப்ட் மூடுமா?

X-அறிக்கை / மதிய சரிபார்ப்பு அல்லது மதிய நேர மாற்றத்தின்போது / இல்லை — விற்பனை வழக்கம்போல தொடரும்

Z-அறிக்கை / காஷியர் ஷிப்ட் முடிவு அல்லது கடை மூடும்போது / ஆம் — கணக்கு பூட்டப்பட்டு வித்தியாசம் பதிவாகும்

## பகல்ல பணத்தை நிர்வகிப்பது

- இந்த ஷிப்ட்டில் இதுவரை: பணம், கார்டு, கடன், QR/மொபைல், காசோலை, வங்கி பரிமாற்றம் வாரியான நேரடி விற்பனை, கூடவே பரிவர்த்தனை மற்றும் ரத்து எண்ணிக்கை.

- காசு போடுங்க: விற்பனை இல்லாத பணம் பெட்டிக்குள்ள வச்சா பதிஞ்சுக்கங்க — உதாரணமா சில்லறைக்கு Rs. 100 நோட்டுகள்ல Rs. 5,000 உள்ள வச்சா.

- காசு எடுங்க: சின்னச் சின்ன செலவுக்குப் பணம் எடுத்த உடனே பதிஞ்சுக்கங்க — உதாரணமா பேக்கரி வண்டிக்கு Rs. 1,200 கொடுத்தா. எப்பவும் சின்ன, தெளிவான காரணத்தைச் சேர்த்துடுங்க.

- X-அறிக்கையை பிரிண்ட் பண்ணுங்க: ஷிப்டை நிறுத்தாமலே நிதானமா மதிய சுருக்கச் சீட்டைப் பிரிண்ட் பண்ணும்.

- பழைய ஷிப்ட் எச்சரிக்கை: நேத்தைய ஷிப்ட் 24 மணி நேரத்துக்கு மேல திறந்திருந்தா (அல்லது வேற டில்லில திறந்திருந்தா), CB POS அதை பழைய ஷிப்ட் ன்னு காட்டும். மேலாளர்கள் பழைய ஷிப்ட்களைப் பார்க்க வழியா சரிபார்க்கலாம் அல்லது கட்டாய காரணத்தோட கட்டாயமாக முடிக்க… மூலமா சுத்தமா மூடலாம்.

## ரெண்டு அமைதியான படிகள்ல நாளை முடிப்பது

- ஷிப்ட் திரையைத் திறந்து ஷிப்ட்டை முடிங்க கிளிக் பண்ணுங்க.

- படி 1: பணத்தை எண்ணுங்க (கண்மூடி எண்ணிக்கை): சிஸ்டம் எதிர்பார்க்கிற தொகையை முதல்ல பார்க்காமலே — ஆரம்ப காசோட சேர்த்து — பெட்டியில இருக்கிற ஒவ்வொரு உண்மையான நோட்டையும் சில்லறை காசையும் எண்ணுங்க. இந்த கண்மூடி எண்ணிக்கை குருட்டாம்போக்கான அனுமானத்தைத் தடுத்து, நேர்மையான பொறுப்புணர்வை வளர்க்கும். அடுத்து கிளிக் பண்ணுங்க.

- படி 2: பரிசீலனை & மூடு: CB POS பக்கத்துல பக்கத்துல எதிர்பார்த்தது , உண்மையானது , வித்தியாசம் ஆகியவற்றைக் காட்டும். வித்தியாசம் 0.00 இல்லாம வேற எதுவா இருந்தாலும், காரண வகையைத் தேர்ந்தெடுத்து ( காசு பெட்டி பிழை , தவறாக எண்ணப்பட்டது , விளக்க முடியாத பற்றாக்குறை , அல்லது மற்றவை ), வித்தியாசத்துக்கான காரணம் கட்டத்துல தெளிவான குறிப்பை டைப் பண்ணுங்க.

- Z-அறிக்கை பிரிண்ட் & பேக்அப்: ஷிப்ட்டை மூடு & பிரிண்ட் செய் கிளிக் பண்ணுங்க. பிரிண்டர் ஆஃப்ல இருந்தாலோ பேப்பர் தீர்ந்திருந்தாலோ, ஷிப்ட் பாதுகாப்பா மூடியாச்சுன்னு CB POS சொல்லிட்டு மறுபடி முயற்சி அல்லது பிரிண்ட் பண்ணாம தொடருங்க ன்னு வாய்ப்பு தரும். உடனே USB டிரைவ் அல்லது வேற ஃபோல்டர்ல பாதுகாப்பான பேக்அப் எடுக்கச் சொல்லும் அறிவிப்பை ஏற்றுக்கங்க.

Rs. 200 பற்றாக்குறையை அமைதியா கையாளுறது: திருட்டுன்னு உடனே கவலைப்படுறதுக்கு முன்னாடி மூணு சாதாரண காரணங்களைப் பாருங்க: டெலிவரி பையனுக்கு கொடுத்து பதிய மறந்த காசு எடுங்க , சில்லறை தட்டுக்கு அடியில நழுவின நோட்டு, இல்லேன்னா வாடிக்கையாளருக்குத் தப்பா கொடுத்த மீதி. உண்மையான எண்ணிக்கையை நேர்மையா பதிஞ்சு குறிப்பு எழுதுங்க — ஒரு வாரத்துல, ஷிப்ட் வித்தியாச அறிக்கை (அத். 12) அது ஒருமுறை நடந்த தப்பா இல்ல தொடர் பழக்கமான்னு காட்டிடும்.

கண்டி மளிகைக் கடையோட அருமையான பழக்கம்: ஒரு சின்ன Rs. 5,000 சில்லறை பெட்டியைத் தனியா வச்சுக்கங்க. கடை மூடும்போது நாளைக்கான ஆரம்ப Rs. 5,000-ஐ முதல்ல அந்த பெட்டியில எடுத்து வச்சிட்டு, மீதி பணத்தை Z-அறிக்கை நிகர தொகையோட ஒப்பிட்டு கவர்ல வைங்க. அடுத்த நாள் காலை திறக்குறது ஒரு நிமிஷத்துக்குக் கூட ஆகாது.

இணைப்பு: கட்டண மொத்தங்களை POS பில்லிங் (அத். 3) -ல இருந்து எடுக்கும் · பாதுகாப்பான பேக்அப் (அத். 15) -ஐ தூண்டும் · வித்தியாசம் & பண நகர்வு வரலாறு அறிக்கைகள் (அத். 12) மற்றும் தணிக்கை பதிவுகள் (அத். 13) -க்குப் போகும்.', 'published', '103', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-product-catalog-ta', 'manual-product-catalog', 'ta', (SELECT id FROM docs_categories WHERE slug='products-inventory'), 'product-catalog', 'சரக்கு மேலாண்மை, பொருட்கள், வகைகள், அலகுகள், CSV & லேபிள்', 'உங்க சரக்கு மேலாண்மை மையம் கடை வாங்குற, விக்கிற எல்லா பொருட்களையும் ஒரே ஒழுங்கான பட்டியல்ல வைக்கும். பொருட்களை ஒண்ணு ஒண்ணா சேர்க்கலாம், Excel அல்லது CSV-ல இருந்து ஆயிரக்கணக்கான பொர', 'உங்க சரக்கு மேலாண்மை மையம் கடை வாங்குற, விக்கிற எல்லா பொருட்களையும் ஒரே ஒழுங்கான பட்டியல்ல வைக்கும். பொருட்களை ஒண்ணு ஒண்ணா சேர்க்கலாம், Excel அல்லது CSV-ல இருந்து ஆயிரக்கணக்கான பொருட்களை இம்போர்ட் பண்ணலாம், 50 kg மூட்டையா வாங்குன அரிசியை 500 g பாக்கெட்டா விக்கலாம், காம்போ மற்றும் சேவைகளை கண்காணிக்கலாம், ஆங்கிலத்தோட சிங்களம் & தமிழ் பெயர்களை சேர்க்கலாம், கவுண்டர்லயே தெளிவான பார்கோட் ஸ்டிக்கர்களை பிரிண்ட் பண்ணலாம்.

- பட்டியல் தேடல் & அட்டவணை: உடனே வடிகட்ட பார்கோட் அல்லது பொருள் பேர்ல சில எழுத்தை டைப் பண்ணுங்க. விவரத்தைத் திருத்த அல்லது சரக்கு வரலாற்றைப் பார்க்க எந்த வரிசையிலயும் கிளிக் பண்ணுங்க.

- சேர் & சரிசெய் கட்டுப்பாடுகள்: புதிய பொருட்களை உருவாக்கலாம், விரைவு இருப்பு சரிசெய்தலுக்குப் ( Ctrl+J , அத். 6-ல விளக்கிருக்கு) போகலாம், அல்லது சரியான அனுமதியோட அடக்கவிலையை கைமுறையா மாத்தலாம்.

- அமைப்பு & மொத்த கருவிகள்: இந்தத் திரையை விட்டு வெளிய போகாமலே வகை மேலாண்மை , அலகு மேலாண்மை , பொருள் இம்போர்ட் (Excel / CSV) , லேபிள் பிரிண்ட் ஆகியவற்றைத் திறக்கலாம்.

## நீங்க விக்கக்கூடிய பொருள் வகைகள்

பொருள் வகை / அன்றாட உதாரணம் / CB POS எப்படி கையாளும்

சாதாரண பொருள் / பிஸ்கட் பாக்கெட், சோப்பு, பூட்டு / சாதாரண பார்கோட் ஸ்கேன்; விற்கும்போது எண்ணிக்கை குறையும்.

எடையில் விக்கிற பொருள் / மைசூர் பருப்பு, வெங்காயம், கிலோவுக்கு விக்கிற ஆணி / எடை கேட்கும் (3 தசமம் வரை) அல்லது எடை-மெஷின் பார்கோடைப் படிக்கும்.

சேவை பொருள் / ஃபோட்டோகாப்பி, போன் பழுதுபார்ப்பு கூலி, டெலிவரி கட்டணம் / எந்த ஸ்டாக் கணக்கும் இல்லாம கவுண்டர்ல விக்கலாம்.

கலவை (பண்டில்) / புத்தாண்டு பரிசுத் தொகுப்பு, கிஃப்ட் பேக், காம்போ / விற்கும்போது பட்டியல்ல இருக்கிற ஒவ்வொரு உள் பொருளும் ஸ்டாக்ல இருந்து தானா குறையும்.

தொகுதி கண்காணிப்பு பொருள் / மருந்து அட்டை, பால் மா, தயிர் / தொகுதி எண், காலாவதி தேதி, MRP-ஐ கண்காணிக்கும்; காஷியர் கிட்ட தொகுதி கேட்கும்.

தொடர் எண் / IMEI பொருள் / ஸ்மார்ட்போன், மிக்ஸி, பவர் ட்ரில் / உத்தரவாத தேடலுக்கும் திருப்பலுக்கும் விற்பனை நேரத்துல தனி IMEI / தொடர் எண்ணைப் பதியும்.

## 5-தாவல் பொருள் திருத்திக்குள்ள

- பொது தாவல்: பெயர் (ஆங்கிலம்)* (கட்டாயம்), அதோட வாடிக்கையாளர்கள் படிக்குற மொழியில ரசீதும் ஷெல்ஃப் லேபிளும் தெளிவா வர பெயர் (சிங்களம்) மற்றும் பெயர் (தமிழ்) போடுங்க. பார்கோடு* காலியா விட்டா தானாவே உருவாகும். வகை , விற்பனை விலை* செட் பண்ணிட்டு, புத்திசாலி செக்அவுட் விதிகளை மாத்துங்க: செக்அவுட்டில் விலை மாற்ற அனுமதி (நிலையான MRP பொருட்களுக்கு ஆஃப் பண்ணிடுங்க), அடிக்கடி விலை மாறும் (விலைப் பலகை) (முட்டை, காய்கறி மாதிரி பொருட்களை F11 விலைப் பலகையில சேர்க்கும்), தொகுதி மற்றும் காலாவதியை கண்காணிக்கவும் , மற்றும் வயது கட்டுப்பாட்டு பொருள் .

- சரக்கு தாவல்: இருப்பு அளவு , மறு ஆர்டர் நிலை , விரும்பும் அளவு , இயல்பு சப்ளையர் , மற்றும் அலகு ஆகியவற்றை அமைங்க. பெட்டியா வாங்கி ஒண்ணு ஒண்ணா விக்குறீங்களா? கொள்முதல் அலகு தேர்ந்தெடுத்து மாற்ற எண்ணைப் போடுங்க (உதாரணமா, 1 பெட்டி = 24 pcs ). இங்கதான் பொருளை எடையில் விக்கிற பொருள் அல்லது சேவை பொருள் ன்னும் குறிக்கலாம்.

- கலவை தாவல்: உள் பொருட்களின் பார்கோடு மற்றும் அளவுகளைச் சேர்த்து பரிசுப் பொதி அல்லது காம்போ உருவாக்கலாம்.

- படம் தாவல்: விரைவா அடையாளம் காண பொருளின் போட்டோவை அப்லோட் பண்ணலாம் (எப்ப வேணாலும் நீக்கலாம்).

- உத்தரவாதம் தாவல்: உங்க கடை வகைக்கு உத்தரவாதம் ஆன்ல இருந்தா காட்டும் (கீழ படம் இருக்கு).

## வகைகள் & அலகுகளை ஒழுங்குபடுத்துறது

## மொத்த Excel / CSV இம்போர்ட்

## சுத்தமான 4-படி இம்போர்ட் முறை

- Excel டெம்ப்ளேட் (.xlsx) (அல்லது விருப்பம்னா CSV) டவுன்லோட் பண்ணி, Excel-ல பொருட்களை ஒழுங்கா நிரப்புங்க.

- ஃபைலைத் தேர்ந்தெடு கிளிக் பண்ணி சேவ் பண்ணின ஃபைலை எடுங்க.

- ஏற்கனவே இருக்கிற பார்கோடுகளை எப்படி கையாளணும்னு தேர்ந்தெடுங்க: தவிர் (பாதுகாப்பானது) அல்லது விவரங்களை அப்டேட் பண்ணு (ஸ்டாக் & விலை மாறாது) . புது பிரிவுகள் தானா உருவாக இல்லாத வகைகளை தானா உருவாக்கு டிக் பண்ணுங்க.

- இம்போர்ட் கிளிக் பண்ணுங்க. புதியது, அப்டேட், தவிர்த்தது, தோல்வி எண்ணிக்கைகளைப் பாருங்க — ஏதாவது வரிசையில டைப்பிங் தப்பு இருந்தா பிழை வரிசைகளை டவுன்லோட் (.csv) கிளிக் பண்ணி, அந்த வரிசைகளை மட்டும் சரிபண்ணி மறுபடி இம்போர்ட் பண்ணுங்க.

பாதுகாப்பான மறு-இம்போர்ட் தந்திரம்: கடை ஏற்கனவே ஓடிக்கிட்டு இருக்கும்போது 500 பொருட்களுக்கு விடுபட்ட சிங்களம் அல்லது தமிழ் பெயர்களை மட்டும் சேர்க்கணுமா? பொருட்களை எக்ஸ்போர்ட் பண்ணி, Excel-ல பெயர் நெடுவரிசைகளை நிரப்பி, விவரங்களை அப்டேட் பண்ணு (ஸ்டாக் & விலை மாறாது) தேர்வு செஞ்சு இம்போர்ட் பண்ணுங்க. உங்க நேரடி ஷெல்ஃப் எண்ணிக்கையும் AVCO அடக்கவிலையும் கொஞ்சம் கூட மாறாது.

பல முனைய குறிப்பு: மெயின் PC-ல இணைஞ்சிருக்கிற இரண்டாம் டில்லில, ரெண்டு டில்கள் ஒண்ணை ஒண்ணு மாத்தி எழுதாம இருக்க பொருள் பட்டியல் படிக்குறதுக்கு மட்டும் (read-only) இருக்கும். பொருட்களை மெயின் PC-ல சேருங்க/திருத்துங்க; எல்லா டில்லிலயும் தானா ஒத்திசைஞ்சுடும்.

## பார்கோட் & ஷெல்ஃப் லேபிள் பிரிண்ட்

- லேபிள் பிரிண்ட் ல ஒவ்வொரு பொருளையும் ஸ்கேன் பண்ணியோ தேடியோ சேர்த்து, அளவு கீழ எத்தனை ஸ்டிக்கர் வேணும்னு போடுங்க.

- லேபிள் அளவைத் தேர்ந்தெடுங்க (உதாரணமா 50 × 30 mm , 40 × 25 mm , 58 mm (Receipt) , அல்லது 25 × 15 mm வரை தனிப்பயன் அளவு) அப்புறம் பிடிச்ச மொழி அமைப்பை எடுங்க.

- ஸ்டிக்கர் ரோலை வீணடிக்கிறதுக்கு முன்னாடி, அமைப்பும் சிங்களம்/தமிழ் எழுத்து தெளிவும் சரியா இருக்கான்னு பார்க்க லேபிள் முன்னோட்டம் கிளிக் பண்ணுங்க.

- லேபிள் பிரிண்ட் ( Ctrl+P ) கிளிக் பண்ணுங்க. பிரிண்ட் ஆகலன்னா, அமைப்புகள் → வன்பொருள் கீழ பிரிண்டர் தேர்வைச் சரிபாருங்க.

இணைப்பு: அடக்கவிலைகள் GRN (அத். 7) வழியா தானா அப்டேட் ஆகும் · இருப்பு சரிசெய்தல் & எண்ணிக்கை சரக்கு கட்டுப்பாடு (அத். 6) -ல இருக்கும் · செக்அவுட் கேள்விகள் இந்த விதிகளைப் பின்பற்றி POS பில்லிங் (அத். 3) -ல இயங்கும்.', 'published', '104', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-stock-control-ta', 'manual-stock-control', 'ta', (SELECT id FROM docs_categories WHERE slug='products-inventory'), 'stock-control', 'சரக்கு கட்டுப்பாடு, சரக்கு எண்ணிக்கை, மறு ஆர்டர் & தொகுதி காலாவதி', 'உங்க ஸ்கிரீன்ல 18 சமையல் எண்ணெய் பாட்டில் இருக்குன்னு காட்டுது, ஆனா ஷெல்ஃப்ல 11 பாட்டில்தான் இருக்குனா — யூகம் பண்ணி எப்பவுமே இந்த கசிவை சரிசெய்ய முடியாது. சரக்கு கட்டுப்பாடு மூணு ', 'உங்க ஸ்கிரீன்ல 18 சமையல் எண்ணெய் பாட்டில் இருக்குன்னு காட்டுது, ஆனா ஷெல்ஃப்ல 11 பாட்டில்தான் இருக்குனா — யூகம் பண்ணி எப்பவுமே இந்த கசிவை சரிசெய்ய முடியாது. சரக்கு கட்டுப்பாடு மூணு தெளிவான கருவிகளை ஒரே இடத்துல தருது — மறு ஆர்டர் , சரக்கு எண்ணிக்கை , மற்றும் இருப்பு சரிசெய்தல் — அதுகூடவே காலாவதியாகும் மற்றும் காலாவதியான தொகுதிகள் பாதுகாப்பு சாளரமும் இருக்கு. நீங்க செய்யுற ஒவ்வொரு மாற்றமும் யார் செஞ்சாங்க, என்ன காரணம், எந்த நேரம் என்ற விவரத்தோட நிரந்தர சரக்கு நகர்வுப் பதிவாக சேமிக்கப்படும். அதனால ஒரு பொருளும் சொல்லாம கொள்ளாம காணாம போகாது.

## 6.1 சரக்கு கட்டுப்பாடு திரையில் சுலபமா வழியறிவது

இடது பக்க மெனுவிலிருந்து சரக்கு கட்டுப்பாடு திறந்து இந்த மூணு தாவல்களிலும் உங்க கடை சரக்கு துல்லியத்தை சுலபமா நிர்வகிக்கலாம். பொருட்களைப் பார்த்துக்கிட்டு இருக்கும்போது ஒரு சேதமான பாக்கெட் கண்ணுல பட்டா, சரக்கு மேலாண்மை திரையிலிருந்தே Ctrl+J அழுத்தி நேரடியா இருப்பு சரிசெய்தலுக்குப் போலாம்.

1 மூணு வேலைத் தாவல்கள் இந்த இடத்தை விட்டு வெளியே போகாமலேயே மறு ஆர்டர் , சரக்கு எண்ணிக்கை , மற்றும் இருப்பு சரிசெய்தல் இடையில சுலபமா மாறலாம்.

2 வரலாற்றைத் தேடு & வடிகட்டு எந்த பொருளின் பெயர், பார்கோடு, அல்லது எழுதின காரணத்தைப் போட்டு யார் இருப்பு மாத்தினாங்க, புது அளவு என்ன ஆச்சுன்னு உடனே பார்க்கலாம்.

3 இருப்பு சரிசெய் செயல் உடைதல், காலாவதி, திருட்டு, கிடைச்ச சரக்கு, அல்லது ஆரம்ப இருப்பு திருத்தங்களைக் கட்டாயக் காரணத்தோட பதிவு செய்ய இருப்பு சரிசெய் பட்டனை கிளிக் பண்ணுங்க.

தாவல் / என்ன வேலை பாக்குது / எப்போ திறக்கணும் / இணைந்த பகுதி

மறு ஆர்டர் / மறு ஆர்டர் நிலைக்கு சமமா அல்லது கீழே போன பொருட்களை வழங்குநர் வாரியா பிரிச்சுக் காட்டும். / தினமும் அல்லது விநியோகஸ்தர்களுக்கு போன் போடும் முன்னாடி. / கொள்முதல் (ஒவ்வொரு வழங்குநருக்கும் தனி PO உருவாகும்).

சரக்கு எண்ணிக்கை / வரைவு தானாக சேமிக்கும் வசதி, நேரடி விற்பனைக் கணக்கு, வித்தியாச சரிபார்ப்புடன் கூடிய நேரடி எண்ணிக்கை. / வாரம் ஒரு வரிசை எண்ணிக்கை அல்லது மாசம் முழு எண்ணிக்கை. / இருப்பு மதிப்பீடு & சரக்கு நகர்வு தணிக்கை .

இருப்பு சரிசெய்தல் / சேதம், காலாவதி, திருட்டு, கிடைச்ச பொருள் அல்லது வேற காரணங்களுக்கு உடனடி தனிப்பட்ட திருத்தங்கள். / குறைஞ்ச அல்லது கெட்டுப்போன ஒரு பொருளைப் பார்த்த உடனே. / தணிக்கைப் பதிவு & லாப/நஷ்ட அறிக்கைகள்.

## 6.2 கடையை மூடாமலேயே சரக்கு எண்ணிக்கை எடுப்பது

பல சின்ன கடைக்காரர்கள் கடையை மூடணுமோன்ற பயத்தாலேயே சரக்கு எண்ணிக்கையை தள்ளிப் போடுறாங்க. CB POS-ல நீங்க ஒரு அமைதியான செவ்வாய் காலையில ஒரு வரிசையை மட்டும் எண்ணலாம் — அப்போ முன்னாடி கவுண்டர்ல வழக்கம்போல பில் போட்டுக்கிட்டே இருக்கலாம்.

1 ஒரு வகை அல்லது முழு கடை பானங்கள் மாதிரி ஒரு ஷெல்ஃப் குழுவையோ இல்ல எல்லா வகைகளும் தேர்ந்தெடுத்து ஒரே கிளிக்ல பொருட்களை ஏத்தலாம், இல்லனா நேரா ஸ்கேன் பண்ணிக்கிட்டே எண்ணலாம்.

2 தானாக சேமிக்கும் வரைவுகள் கூட்டம் வந்தா பாதியிலேயே நிறுத்திட்டு போய் கஸ்டமர்களை கவனிக்கலாம். உங்க வரைவு வரலாறு கீழ பத்திரமா காத்திருக்கும்.

3 நேரடி கடைப் பாதுகாப்பு நீங்க எண்ணின பிறகு ஒரு பொருள் வித்தாலோ இல்ல GRN மூலமா உள்ள வந்தாலோ, CB POS அந்த வித்தியாசத்தையும் கவனிச்சு இறுதி கணக்குல தானாவே சேர்த்துக்கும்.

- சரக்கு கட்டுப்பாடு → சரக்கு எண்ணிக்கை → புதிய எண்ணிக்கை திறங்க. “மே மாச அரிசி மற்றும் உலர் சரக்கு எண்ணிக்கை” மாதிரி ஒரு சின்ன குறிப்பு எழுதுங்க.

- ஒரு வகை (அல்லது எல்லா வகைகளும் ) தேர்ந்தெடுத்து பொருட்களை ஏத்து கிளிக் பண்ணுங்க. ஷெல்ஃப்ல போய் கண்ணுல பாக்குற உண்மையான எண்ணிக்கையை டைப் பண்ணுங்க.

- நீங்க போடுற ஒவ்வொரு எண்ணும் தானாவே வரைவு நிலையா சேமிப்பாகும். இடையில் வாடிக்கையாளர் வந்தாலும் பரவாயில்ல, அப்புறமா விட்ட இடத்திலிருந்து தொடரலாம்.

- எண்ணிக்கையை முடி கிளிக் பண்ணி நிகர வித்தியாசம் (அடக்க விலையில கூடுதல் கழிச்ச குறைவு) மற்றும் மொத்த கூடுதல்-குறைவு (ஒன்னுக்கு ஒன்னு சமனானாலும் ஒவ்வொரு வித்தியாசமும் கணக்கிடப்பட்டது) ரெண்டையும் பாருங்க.

- கணக்கு சரியா இருக்குன்னு உறுதி செஞ்சதும் அங்கீகரி & பயன்படுத்து கிளிக் பண்ணுங்க. CB POS எல்லா மாற்றங்களையும் ஒரே பாதுகாப்பான பரிவர்த்தனையில சேர்த்து பதிவு பண்ணிடும்.

## அங்கீகரி & பயன்படுத்து கிளிக் பண்ணும் முன்னாடி

- அதிக விலையுள்ள பொருட்கள்ல குறைவு தெரிஞ்சா, ஒத்துக்குற முன்னாடி ஸ்டோர் ரூம்ல ரெண்டு தடவை சரி பாருங்க.

- நீங்க எண்ணிக்கிட்டு இருக்கும்போது பொருட்கள் வித்ததோ வந்ததோ பத்தின எச்சரிக்கை வந்தா கவனிங்க — CB POS அதை தானாவே சேர்த்துக்கும்.

- மொத்த கூடுதல்-குறைவு ஏன் முக்கியம்ன்னு நினைவு வச்சுக்குங்க: ஒரு எண்ணெய் பிராண்டுல +5, இன்னொரு பிராண்டுல −5 இருந்தா நிகர வித்தியாசம் Rs. 0-ன்னு மறைஞ்சிரும், ஆனா ஸ்கேனிங் குழப்பத்தை இது காட்டிக்கொடுத்துரும்.

- ஞாயிற்றுக்கிழமை முழுக்க 2,000 பொருட்களை எண்ணிக் களைச்சுப் போறதை விட, வாரம் ஒரு வேகமா விக்குற வகையை எண்ணுங்க.

## 6.3 வேகமா விக்குற பொருட்கள் தீரும் முன்னாடி ஸ்மார்ட் மறு ஆர்டர்

உங்க கடையில வேகமா விக்குற பால் மாவு அல்லது சோப்பு தீர்ந்துபோனா, வழக்கமான வாடிக்கையாளர்கள் பக்கத்து கடைக்குப் போயிடுவாங்க. மறு ஆர்டர் தாவல், மறு ஆர்டர் நிலைக்கு சமமா அல்லது கீழே போன எல்லா பொருட்களையும் சேகரிச்சு, அதோட வழக்கமான வழங்குநர் வாரியா அழகா பிரிச்சுக் காட்டும்.

1 வழங்குநர் வாரியாகத் தொகுப்பு இருப்பு குறைஞ்ச பொருட்கள் அதோட வழக்கமான விநியோகஸ்தர் கீழ இருக்குறதால, ஒரு சின்ன போன் கால்லயே ஆர்டர் லிஸ்ட் சொல்லிரலாம்.

2 தனித்தனி PO-க்களா பிரிப்பு மூணு வேற வேற வழங்குநர்களின் பொருட்களை டிக் பண்ணி கொள்முதல் ஆர்டர்கள் உருவாக்கு கிளிக் பண்ணுங்க — CB POS ஒவ்வொரு வழங்குநருக்கும் தனித்தனியா நேர்த்தியான PO உருவாக்கும்.

3 உடனடி அளவு மாற்றம் பள்ளி விடுமுறை அல்லது புதுவருட சீசன்ல தேவை அதிகரிக்கும்போது, அந்த வரிசையிலயே மறு ஆர்டர் அளவு மாற்று பயன்படுத்தலாம்.

## 6.4 தொகுதி கண்காணிப்பு, FEFO தேர்வு & காலாவதி பாதுகாப்பு

மருந்தகங்கள், பலசரக்கு கடைகள், அழகுசாதனங்கள் மற்றும் பாக்கெட் உணவுகளுக்கு CB POS ஒவ்வொரு ஸ்டாக் தொகுதியையும் தொகுதி எண் , காலாவதி தேதி ( MM/YY எனப் போடுவீங்க, அந்த மாச கடைசி நாளா சேமிப்பாகும்), மற்றும் தேவையானால் அந்த தொகுதிக்கான MRP விவரத்தோட கண்காணிக்குது. விற்பனையின்போது CB POS FEFO (First-Expiry-First-Out) வரிசையைப் பயன்படுத்துது: சீக்கிரம் காலாவதியாகுற தொகுதி முதல்ல வரும், அப்புறம் பழைய சரக்கு வரும். அதனால புதுசா வந்த பொருட்கள் பழைய பாக்கெட்களுக்கு முன்னாடி தங்கிப் போகாது.

## நாலு தெளிவான கால இடைவெளிகள்

ஆபத்தை சீக்கிரமே கண்டுபிடிக்க < 30 நாட்கள் , < 60 நாட்கள் , < 90 நாட்கள் , மற்றும் காலாவதியானது தாவல்களுக்கு இடையில மாறிப் பாருங்க. ஒவ்வொரு வரிசையிலயும் பொருள், தொகுதி எண் , காலாவதி தேதி , MRP , கையிருப்பு அளவு , மற்றும் தற்போதைய நிலை தெரியும்.

## இன்னைக்கே செய்யக்கூடிய ரெண்டு செயல்கள்

- தள்ளுபடி / கிளியரன்ஸ்: பயன்படுத்தப் பாதுகாப்பா இருக்குறப்பவே காலாவதி நெருங்குற பொருட்களை வேகமா தள்ளிவிட்டு காசை மீட்டுக்குங்க.

- நீக்கு / காலாவதியானதாகக் குறி: ஏற்கனவே காலாவதியான தொகுதிகளை விற்பனை இருப்பிலிருந்து காரணத்தோட நீக்குங்க. அப்போதான் காசியர்கள் தெரியாம ஸ்கேன் பண்ணி வித்துட மாட்டாங்க.

காலாவதியான தொகுதி திருப்புதல் பத்தின உண்மைக் குறிப்பு (v1.5.0): காலாவதியாகும் மற்றும் காலாவதியான தொகுதிகள் சாளரத்துக்குள்ள இருக்குற வழங்குநருக்குத் திருப்புதல் பட்டன் v1.5.0-ல வேண்டுமென்றே முடக்கப்பட்டு இருக்கு ( “இந்த பதிப்பில் வழங்குநர் திருப்புதல்கள் கிடைக்காது.” ). விநியோகஸ்தர் காலாவதியான பொருளைத் திரும்ப எடுத்துக்கிட்டு மாற்றுப் பொருள் அல்லது கிரெடிட் கொடுத்தா, நீக்கு / காலாவதியானதாகக் குறி மூலம் அந்த தொகுதியை நீக்குங்க, கொள்முதல் → செலுத்த வேண்டியவை கீழ இருப்பை சரிசெய்யுங்க மூலமா அந்த வழங்குநர் கிரெடிட்டைப் பதிவு பண்ணி, கிரெடிட் சீட்டு நம்பரைக் குறிப்புல வச்சுக்குங்க.

கம்பஹா மருந்தக வழக்கம்: ஒவ்வொரு மாசமும் முதல் திங்கட்கிழமை < 90 நாட்கள் தாவலை செக் பண்ணுங்க. தொண்ணூறு நாள் அவகாசம் இருந்தா, மெதுவா விக்குற கிரீம்கள் காலாவதியானது தாவலுக்குப் போய் நஷ்டமாகும் முன்னாடியே உங்க ரெப்பிடம் பேசவோ தள்ளுபடி போடவோ போதுமான நேரம் கிடைக்கும்.

இந்த அத்தியாயம் மத்த பகுதிகளோட இணைப்பு: மறு ஆர்டர் ல இருக்குற குறைஞ்ச இருப்பு பொருட்கள் நேரா கொள்முதல் (அத்தி. 7) பகுதிக்குப் போகும். தொகுதி மற்றும் காலாவதி தேதிகள் GRN பெறுதலின்போது (அத்தி. 7) சேர்க்கப்பட்டு, POS விற்பனை யில (அத்தி. 3) FEFO தேர்வை இயக்கும். எல்லா வித்தியாசமும் நீக்கல்களும் சரக்கு நகர்வு தணிக்கை யில (அத்தி. 12) காட்டப்படும்.', 'published', '105', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-purchase-orders-ta', 'manual-purchase-orders', 'ta', (SELECT id FROM docs_categories WHERE slug='purchasing'), 'purchase-orders', 'கொள்முதல் — வழங்குநர்கள், கொள்முதல் ஆர்டர்கள், GRN & செலுத்த வேண்டியவை', 'டெலிவரி லாரி 40 அட்டைப்பெட்டியையும் கையால எழுதின பில்லையும் இறக்கிட்டுப் போன பிறகு, அந்தத் துண்டுக் காகிதங்களை காஷ் டிராயர்ல திணிச்சு வச்சா மூணு வாரத்துல நிச்சயம் குழப்பம் வரும். க', 'டெலிவரி லாரி 40 அட்டைப்பெட்டியையும் கையால எழுதின பில்லையும் இறக்கிட்டுப் போன பிறகு, அந்தத் துண்டுக் காகிதங்களை காஷ் டிராயர்ல திணிச்சு வச்சா மூணு வாரத்துல நிச்சயம் குழப்பம் வரும். கொள்முதல் பிரிவு ஆர்டர் போடுறதிலிருந்து வழங்குநர் காசோலையை முடிக்குறது வரைக்கும் எல்லா வேலையையும் நாலு நேர்த்தியான தாவல்கள்ல ஒழுங்குபடுத்துது: வழங்குநர்கள் , கொள்முதல் ஆர்டர்கள் , பெற்ற பொருட்கள் , மற்றும் செலுத்த வேண்டியவை .

## 7.1 படி 1 — வழங்குநர்கள் & கொள்முதல் ஆர்டர்கள்

முதல்ல உங்க விநியோகஸ்தர்களை ஒரு தடவை வழங்குநர்கள் கீழ அவங்க தொடர்பாளர் பேர், போன் நம்பர், வரி/TIN எண், மற்றும் கடன் கட்டண காலம் (நாட்கள்) விவரத்தோட சேமிச்சுக்குங்க. அப்புறம் சரக்கு ஏத்தும்போது முறையான கொள்முதல் ஆர்டர்கள் போடுங்க — + புது ஆர்டர் கிளிக் பண்ணி கையாலயும் போடலாம், இல்லனா அத்தியாயம் 6-ல இருக்குற மறு ஆர்டர் திரையிலிருந்து நேரடியாவும் அனுப்பலாம்.

1 வழங்குநர் பட்டியல் நிறுவனப் பேர் அல்லது தொடர்பு பேரால தேடுங்க; பழைய GRN மற்றும் கணக்குப் பதிவுகளை இழக்காமலேயே பழைய விநியோகஸ்தர்களைப் பாதுகாப்பா செயலிழக்க வைக்கலாம்.

2 கட்டண காலம் (நாட்கள்) ஒவ்வொரு வழங்குநரின் கடன் அவகாசத்தையும் (உதாரணம்: 14 அல்லது 30 நாட்கள்) சேமிச்சா, காலம் தாண்டிய பில்களை CB POS சரியா காட்டிக் கொடுக்கும்.

3 வரி / TIN பதிவு மாதாந்திர வரி கணக்கைச் சுத்தமா சரிபார்க்க VAT பதிவு பெற்ற வழங்குநர்களின் TIN எண்களை ஒவ்வொரு பில்லுடனும் கைவசம் வச்சுக்குங்க.

1 தெளிவான ஆர்டர் நிலைகள் வரைவு , ஆர்டர் போட்டாச்சு , பகுதி வந்தது , முழுவதும் வந்தது , மற்றும் ரத்து செய்யப்பட்டது நிலைகள் மூலமா ஒரே பொருளை ரெண்டு தடவை ஆர்டர் போடுறதைத் தவிர்க்கலாம்.

2 பிரிண்ட் அல்லது PDF பகிர்வு விநியோகஸ்தர் ரெப்புக்கு WhatsApp அல்லது மின்னஞ்சல்ல அனுப்ப அழகான கொள்முதல் ஆர்டர் PDF எடுங்க.

3 ஒரே கிளிக்ல பெறுதல் திறந்த எந்த PO-வையும் தேர்ந்தெடுத்து பொருட்களைப் பெறு கிளிக் பண்ணா, மீண்டும் டைப் பண்ணாமலே அதோட வரிகள் நேரா புது GRN-ல ஏறிடும்.

## 7.2 படி 2 — வந்த சரக்குப் பதிவு (GRN), அலகு மாற்றம் & வித்தியாச சரிபார்ப்பு

ஒரு Goods Received Note (GRN) தான் வெளியிலிருந்து வந்த சரக்கு CB POS-க்குள்ள அதிகாரப்பூர்வமா சேருற முக்கிய தருணம். இது கையிருப்பை உயர்த்தும், சராசரி கொள்முதல் விலையை (AVCO) மறுகணக்கு போடும், தொகுதி மற்றும் காலாவதி விவரங்களைச் சேர்க்கும், கழிக்கக்கூடிய உள்ளீட்டு VAT-ஐப் பதிவு பண்ணும், வழங்குநருக்கு எவ்வளவு கொடுக்கணும்ன்றதையும் அப்டேட் பண்ணும் — எல்லாம் ஒரே பரிவர்த்தனையில!

1 ஆர்டருக்கு எதிராக பெறவும் உங்க வழங்குநரைத் தேர்ந்தெடுத்து ஆர்டருக்கு எதிராக பெறவும் பக்கத்துல லோட் செய் கிளிக் பண்ணுங்க, அப்புறம் வழங்குநரின் காகித பில் நம்பரை ரெஃப் # -ல போடுங்க.

2 கொள்முதல் அலகு & தொகுதிகள் பெட்டிகள் அல்லது சாக்குகள் எண்ணிக்கையோட தொகுதி எண், காலாவதி ( MM/YY ), MRP-ஐ டைப் பண்ணுங்க. CB POS அதையெல்லாம் தானாவே தனித்தனி விற்பனை அலகுகளா மாத்திக்கும்.

3 உள்ளீட்டு VAT & ஸ்டாக்கை கமிட் செல்லுபடியான வழங்குநர் வரி பில்லிலிருந்து இன்வாய்ஸில் VAT போட்டு உள்ளீட்டு VAT-ஐக் கணக்கிடுங்க, அப்புறம் ஸ்டாக்கை கமிட் பண்ணுங்க கிளிக் பண்ணுங்க.

## அலகு மாற்றம்: பெட்டியா வாங்கி, துண்டா விற்கலாம்

பொருள் திருத்தப் பக்கத்துல (அத்தி. 5) ஒரு தடவை கொள்முதல் அலகு மற்றும் மாற்றுக் காரணி அமைத்து வச்சுக்குங்க. உதாரணமா, 24 சோப்பு அடங்கின பெட்டியா வாங்குறீங்கன்னா ( 1 பெட்டி = 24 துண்டுகள் ), GRN-ல 5 பெட்டி, ஒரு பெட்டிக்கு Rs. 3,840.00 எனப் போடுங்க. CB POS தானாவே அதை 120 துண்டுகளா மாத்தி, ஒரு சோப்பு Rs. 160.00 என்ற விலையில இருப்புல சேர்த்துக்கும். 50 kg அரிசி மூட்டையை கிலோ அல்லது கிராம்ல விக்குறதுக்கும் இதே வசதி அருமையா வேலை செய்யும்.

## PO-விலிருந்து GRN வித்தியாச சரிபார்ப்பு

வழங்குநர்கள் எப்பவுமே ஆர்டர் போட்ட மாதிரியே அச்சு அசலா அனுப்ப மாட்டாங்க — ரெண்டு பெட்டி குறையலாம், இல்ல விலை ஏறிருக்கலாம். ஒரு PO-வுக்கு எதிரா நீங்க ஸ்டாக்கை கமிட் பண்ணுங்க கிளிக் பண்ணும்போது, ஆர்டர் போட்டதற்கும் வந்ததற்கும் இடையிலான வித்தியாசத்தை சேமிக்கும் முன்னாடி CB POS தெளிவா காட்டும். லாரி பில்லை ஒருதடவை சரி பார்த்து உறுதி செஞ்சுக்கிட்டா, மீதி வர வேண்டிய சரக்கு அடுத்த வார டெலிவரிக்காக பகுதி வந்தது நிலையில அழகா திறந்து இருக்கும்.

## செயல்முறை உதாரணம் — AVCO சராசரி கொள்முதல் விலை

உங்க பலசரக்கு கடையில ஏற்கனவே ஒரு டின் Rs. 900.00 விலையில வாங்கின 10 பால் மாவு டின் இருக்கு (இருப்பு மதிப்பு = Rs. 9,000.00 ).

இன்னைக்கு லாரில மொத்த விலையேற்றத்தால ஒரு டின் Rs. 1,000.00 -க்கு 10 புது டின் வருது (புது வரவு மதிப்பு = Rs. 10,000.00 ).

CB POS ரெண்டையும் கூட்டிப் பிரிக்குது: (Rs. 9,000 + Rs. 10,000) ÷ 20 டின் = ஒரு டின் Rs. 950.00 .

இனி உங்க லாப அறிக்கைகள் Rs. 950.00 -ஐத்தான் உண்மையான அடக்கவிலையா பயன்படுத்தும் — புது விலையை வச்சு லாபத்தைக் குறைச்சும் காட்டாது, பழைய விலையை வச்சு அதிகப்படுத்தியும் காட்டாது.

## 7.3 படி 3 — வழங்குநருக்குச் செலுத்த வேண்டியவை, கொடுப்பனவுகள் & தொடர் லெட்ஜர்

கடனில் கமிட் பண்ணின ஒவ்வொரு GRN-உம் அந்த வழங்குநரின் லெட்ஜர்ல தானாவே சேர்ந்துரும். எந்த காசோலை பாஸ் ஆச்சு, எந்த பில் 10 நாள் தாண்டிடுச்சுன்னு நினைவு வச்சிக்க இரண்டாவது குறிப்பேடு எழுத வேண்டிய அவசியமே இல்ல.

1 நிலுவை & காலதாமத தெளிவு யாருக்கு எவ்வளவு கொடுக்கணும், கட்டண காலம் தாண்டி எத்தனை நாள் ஆச்சு, கடைசியா எப்போ செட்டில் பண்ணோம்ன்னு வரிசையா பார்த்துக்கலாம்.

2 பகுதி அல்லது முழு கட்டணம் பணம் செலுத்துங்க கிளிக் பண்ணி முழு நிலுவையைச் செலுத்துங்க டிக் பண்ணுங்க அல்லது பகுதி தொகை போடுங்க; பணம், காசோலை அல்லது வங்கி பரிமாற்றம் தேர்ந்தெடுத்து ரெஃபரன்ஸ் நம்பரையும் சேமிச்சுக்குங்க.

3 கிரெடிட் எப்பவுமே கண்ணுல தெரியும் ஒரு விநியோகஸ்தருக்கு அதிகம் கொடுத்திருந்தாலோ, ரிட்டர்ன் கிரெடிட் போட்டிருந்தாலோ, “வழங்குநர் உங்களுக்கு Rs. X செலுத்த வேண்டும்” என CB POS தெளிவா காட்டும் — ஒரு கிரெடிட்டும் மறந்து போகாது.

தணிக்கைக்குத் தயாரான ஆரம்ப நிலுவைகள்: காகித வழங்குநர் புத்தகத்திலிருந்து மாறி வர்றீங்களா? வழங்குநரின் லெட்ஜருக்குள்ள போய் இருப்பை சரிசெய்யுங்க மூலமா தற்போதைய நிலுவையை ஒருதடவை போட்டு, “காகித லெட்ஜர் ப.18 ஆரம்ப நிலுவை” மாதிரி தெளிவான குறிப்பு எழுதுங்க. ஒவ்வொரு மாற்றமும் உங்க பேர், தேதியோட நிரந்தரமா பதிவுல இருக்கும்.

இந்த அத்தியாயம் மத்த பகுதிகளோட இணைப்பு: மறு ஆர்டர் (அத்தி. 6) தானாவே வரைவு PO-க்களை உருவாக்கும். ஒரு GRN -ஐ கமிட் பண்ணும்போது சரக்கு மேலாண்மை யில (அத்தி. 5 & 6) இருப்பும் தொகுதியும் அப்டேட் ஆகும், AVCO லாப-நஷ்ட கணக்குக்குப் போகும், கழிக்கக்கூடிய உள்ளீட்டு VAT நேரா வரி பொறுப்பு அறிக்கை மற்றும் வரி தாக்கல் சுருக்கம் (அத்தி. 12) பகுதிக்குப் போகும்.', 'published', '106', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-credit-and-loyalty-ta', 'manual-credit-and-loyalty', 'ta', (SELECT id FROM docs_categories WHERE slug='customers'), 'credit-and-loyalty', 'வாடிக்கையாளர்கள், கடன் புத்தகம், ஸ்டேட்மென்ட் & லாயல்டி புள்ளிகள்', 'ஒரு பழைய வாடிக்கையாளர், “போன வெள்ளிக்கிழமை நான் Rs. 3,000 கொடுத்துட்டேனே?” ன்னு கேக்கும்போது வரும் சங்கடமான அமைதி ஒவ்வொரு இலங்கைக் கடைக்காரருக்கும் தெரியும். வாடிக்கையாளர்கள் பகுதி', 'ஒரு பழைய வாடிக்கையாளர், “போன வெள்ளிக்கிழமை நான் Rs. 3,000 கொடுத்துட்டேனே?” ன்னு கேக்கும்போது வரும் சங்கடமான அமைதி ஒவ்வொரு இலங்கைக் கடைக்காரருக்கும் தெரியும். வாடிக்கையாளர்கள் பகுதி அந்த கசங்கின கணக்கு நோட்டை மாத்திட்டு, லெட்ஜர் அடிப்படையிலான கடன் புத்தகம், தெளிவான கடன் வரம்புகள், காலதாமத கண்காணிப்பு, பிரிண்ட் செய்யக்கூடிய ஸ்டேட்மென்ட்கள் மற்றும் தானியங்கி லாயல்டி புள்ளிகளைத் தருது.

## 8.1 கடன் புத்தகம் & லெட்ஜர் மட்டுமே அடிப்படையான நிலுவை

ஒரு வாடிக்கையாளர் தர வேண்டிய ஒவ்வொரு ரூபாயும் நேரடியா அவரோட லெட்ஜர் பதிவுகளிலிருந்துதான் கணக்கிடப்படுது — கடன் விற்பனை, திரும்பி வரவு வச்ச தொகை, வாங்கின பணம், மற்றும் காரணத்தோட செஞ்ச கையால் திருத்தங்கள். தப்பு தப்பா மாறிப்போகக்கூடிய ஒரு தனிப்பட்ட எடிட் கட்டத்தை CB POS எப்பவுமே நம்புறதில்ல. எப்போவாது ஒரு மொத்த தொகையில சந்தேகம் வந்தா, தேதி வரிசை லெட்ஜர் ஒவ்வொரு ரூபாயையும் சரியான ரசீது நம்பரோட விளக்கிக் காட்டும்.

1 வாடிக்கையாளர் சுருக்க KPI-கள் தற்போது எவ்வளவு கடன் வெளியில இருக்கு, வரம்புக்குள் இன்னும் எவ்வளவு கிடைக்கும், வாடிக்கையாளரிடம் எத்தனை புள்ளிகள் இருக்குன்னு ஒரே பார்வையில தெரியும்.

2 தேதி வடிகட்டலுடன் லெட்ஜர் லெட்ஜரைத் திற உள்ள கடந்த 30 நாட்கள் , இந்த மாதம் , தனிப்பயன் இருந்து / வரை தேதிகள், அல்லது அனைத்தையும் பார் பயன்படுத்தி நொடியில எந்தக் கேள்விக்கும் பதில் சொல்லலாம்.

3 தெளிவான ஸ்டேட்மென்ட்கள் மாத கடைசி கணக்கு கேட்கும் முன்னாடி பில் மற்றும் கட்டண விவரங்களுடன் நேர்த்தியான PDF அல்லது பிரிண்ட் எடுக்குறதுக்கு ஸ்டேட்மென்ட் பிரிண்ட் பண்ணுங்க கிளிக் பண்ணுங்க.

## 8.2 கடன் வரம்பு vs. காலதாமத எச்சரிக்கைகள்

வழக்கமான வாடிக்கையாளர்களைத் தேவையில்லாம சங்கடப்படுத்தாம உங்க பணப் புழக்கத்தை அமைதியா நிர்வகிக்க, CB POS ரெண்டு வெவ்வேறு விஷயங்களைத் தனித்தனியா பிரிச்சுப் பாக்குது.

பாதுகாப்பு / எதை சரிபாக்குது / எப்படி அமைக்குறது / எங்க பார்க்கலாம்

கடன் வரம்பு / நீங்க இந்த வாடிக்கையாளருக்கு அனுமதிக்கிற அதிகபட்ச கடனோடு மொத்த நிலுவைக் கடனை ஒப்பிடுது. / வாடிக்கையாளர் வாரியா (கடைக்கான பொது அமைப்பு அமைப்புகள் → விற்பனை & வரி -ல; 0 என்றால் கடன் இல்லை). / POS விற்பனை நேரத்துல மற்றும் வாடிக்கையாளர் கடன் அறிக்கை யில.

காலதாமத கண்காணிப்பு / கட்டப்படாம இருக்குற பழைய கடன் பில் போட்டு அவரோட கட்டண காலத்தை விட எத்தனை நாள் ஆச்சுன்னு பாக்குது. / ஒவ்வொரு வாடிக்கையாளரின் கட்டண காலம் (நாட்கள்) கட்டம். / தாமதமான வாடிக்கையாளர்கள் அறிக்கையில (தாமத நாட்கள் வரிசையில).

## செயல்முறை உதாரணம் — ரெண்டு வெவ்வேறு ஆபத்துகள்

திரு. பெரேரா (உள்ளூர் ஒப்பந்ததாரர்) கடன் வரம்பு Rs. 50,000.00 மற்றும் 30 நாள் அவகாசம். போன வார சிமென்ட் ஆர்டர் நிலுவை Rs. 48,000.00 — அவர் இன்னும் காலம் தாண்டல , ஆனா Rs. 5,000.00 புது கடன் பில் போட்டா வரம்பைத் தாண்டிடுவார்.

சில்வா டீ ரூம் கடன் வரம்பு Rs. 20,000.00 மற்றும் 14 நாள் அவகாசம். அவங்க பாக்கி Rs. 4,500.00 தான், வரம்புக்குள்ளதான் இருக்கு — ஆனா பில் போட்டு 38 நாள் ஆச்சு, அதனால அவங்க 24 நாள் தாமதம் னு தாமதமான வாடிக்கையாளர்கள் பட்டியல்ல முதல்ல வருவாங்க.

## 8.3 கடன் பணத்தை பாதுகாப்பா பெறுவது

ஒரு வழக்கமான வாடிக்கையாளர் பணம், காசோலை, அல்லது வங்கி பரிமாற்ற ரசீதோட வந்தா, வாடிக்கையாளர்கள் பட்டியலிலிருந்தோ அவரோட லெட்ஜரிலிருந்தோ பணம் பெறு கிளிக் பண்ணுங்க.

- வாடிக்கையாளரைத் தேர்ந்தெடுத்து, சாளரத்துக்குள்ள காட்டுற தற்போதைய மொத்த நிலுவை தொகையை உறுதிப்படுத்துங்க.

- பகுதி தொகை டைப் பண்ணுங்க, இல்ல முழு நிலுவையையும் தீர்க்க முழுசா செலுத்துங்க தட்டுங்க.

- பணம், அட்டை, வங்கி பரிமாற்றம், அல்லது காசோலை தேர்ந்தெடுங்க (கடனை புது கடனால அடைக்க முடியாதபடி CB POS கடனைத் தடுத்துடும்). காசோலை எண் அல்லது பரிமாற்ற ரெஃபரன்ஸ் மற்றும் தேவையான குறிப்பைப் போடுங்க.

- பணம் பதிவு செய்யுங்க கிளிக் பண்ணுங்க. CB POS லெட்ஜர் பதிவை எழுதி கிடைக்கும் கடனை உடனே அப்டேட் பண்ணிடும்.

## 8.4 லாயல்டி புள்ளிகள்: வாங்குறதுக்கு சம்பாதிக்கலாம், தள்ளுபடியா பயன்படுத்தலாம்

அமைப்புகள் → சிஸ்டம் -ல லாயல்டி ஆன் பண்ணி இருந்தா, பில்லுல இணைக்கப்பட்ட வாடிக்கையாளர்கள் எல்லா தள்ளுபடி மற்றும் மீட்பு கழிஞ்ச இறுதி பில் தொகை அடிப்படையில (அமைப்புகள் → விற்பனை & வரி-ல வச்ச விகிதப்படி) முழு புள்ளிகளைத் தானாவே சம்பாதிப்பாங்க. பில் போடும்போது புள்ளி மீட்பு ஒரு உண்மையான ரூபாய் தள்ளுபடியா மட்டுமே செயல்படும் — போலி பண முறையாக ஒருபோதும் செயல்படாது.

- குறைந்தபட்ச வரம்பு & உச்சவரம்பு: மீட்பதற்குத் தேவையான குறைந்தபட்ச புள்ளிகளை CB POS சரிபாக்கும், அந்த ரூபாய் தள்ளுபடி ஒருபோதும் பில் மொத்தத்தைத் தாண்டாமலும் பாதுகாக்கும்.

- சுத்தமான திரும்பப் பெறுதல்: ஒரு விற்பனை ரீஃபண்ட் அல்லது ரத்து செஞ்சா, சம்பாதிச்ச புள்ளிகள் திரும்பக் கழியும், பயன்படுத்தின புள்ளிகள் வாடிக்கையாளர் கணக்குக்குத் தானாவே திரும்ப வரும் (முதல்ல மீட்ட அளவுக்குள்ள பாதுகாப்புடன்).

- நல்லெண்ணத் திருத்தங்கள்: மேலாளர்கள் வாடிக்கையாளர் லெட்ஜருக்குள்ள புள்ளிகளை சரிசெய்க கிளிக் பண்ணி போனஸ் புள்ளிகள் கொடுக்கவோ, முந்தைய தப்பை காரணத்தோட திருத்தவோ செய்யலாம்.

நீர்கொழும்பு ஹார்டுவேர் டிப்ஸ்: ஒரு ஒப்பந்ததாரர் கணக்கை மொத்த விலை விலைப் பட்டியல் (அத்தி. 9) மற்றும் உறுதியான கடன் வரம்போட இணைச்சு வைங்க. காசியர் F2 அழுத்தி அவரோட பேரைத் தேர்ந்தெடுக்கும்போது, அவரோட சிறப்பு விலையும் தானா வரும், வரம்பும் பாதுகாப்பா இருக்கும் — கவுண்டர்ல எந்தக் குழப்பமும் இல்ல.

இந்த அத்தியாயம் மத்த பகுதிகளோட இணைப்பு: கடன் விற்பனை, சிறப்பு விலைப் பட்டியல் மற்றும் லாயல்டி புள்ளிகளுக்கு POS விற்பனை நேரத்துல ( F2 , அத்தி. 3) வாடிக்கையாளரை இணையுங்க. ஸ்டேட்மென்ட்டை இங்கேயே பிரிண்ட் எடுங்க, வாரந்தோறும் கடை மொத்த கடன் வசூலை வாடிக்கையாளர் கடன் அறிக்கை மற்றும் தாமதமான வாடிக்கையாளர்கள் (அத்தி. 12) அறிக்கைகளில் பாருங்க.', 'published', '107', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-pricing-ta', 'manual-pricing', 'ta', (SELECT id FROM docs_categories WHERE slug='products-inventory'), 'pricing', 'விலை நிர்வாகம் — விலைப் பட்டியல்கள், மொத்த மாற்றம், விலைப் பலகை & சலுகைகள்', 'காய்கறி, முட்டை, மீன், தேங்காய் எண்ணெய் விலை தினமும் காலையில மாறுது. ஹோட்டல் மொத்த வாடிக்கையாளர்கள் தனி விலை எதிர்பார்க்குறாங்க. மந்தமான மாலை நேரத்துல பேக்கரி தள்ளுபடி போட்டா நல்ல ', 'காய்கறி, முட்டை, மீன், தேங்காய் எண்ணெய் விலை தினமும் காலையில மாறுது. ஹோட்டல் மொத்த வாடிக்கையாளர்கள் தனி விலை எதிர்பார்க்குறாங்க. மந்தமான மாலை நேரத்துல பேக்கரி தள்ளுபடி போட்டா நல்ல விற்பனை நடக்கும். CB POS இந்த மூணு கருவிகளையும் ஒரே இடத்துல தருது — விலைப் பட்டியல்கள் , F11 தினசரி விலைப் பலகை , மற்றும் திட்டமிட்ட சலுகைகள் — தெளிவான விதிகளோட எல்லா காசியரும் சரியான விலையையே பில் போடுற மாதிரி!

## 9.1 விலைப் பட்டியல்கள் & பாதுகாப்பான மொத்த சரிசெய்தல்

மொத்த விற்பனை, ஹோட்டல் வாடிக்கையாளர்கள், ஊழியர்கள் அல்லது VIP உறுப்பினர்கள் மாதிரி திரும்பத் திரும்ப வாங்குற குழுக்களுக்குத் தனி விலைகள் கொடுக்க விலைப் பட்டியல்கள் பயன்படுத்துங்க — பில்லுல அந்த வாடிக்கையாளரை இணைச்ச உடனே அந்த விலை செயல்படும். சீசன் கால சலுகை விலைகளுக்கு தொடக்க தேதி மற்றும் முடிவு தேதி அமைக்கலாம்.

1 செயலில் & தேதியிட்ட பட்டியல்கள் பக்கப் பட்டியல்ல பெயரிட்ட பட்டியல்களை உருவாக்கி, நடப்பில் சுவிட்சை ஆன்/ஆஃப் பண்ணி, தற்காலிக சலுகைகள் தானா முடிய தொடக்க/முடிவு தேதிகளை அமைங்க.

2 பொருள் வாரியாகத் தனி விலை எந்த பொருளையும் டபுள்-கிளிக் பண்ணுங்க (அல்லது விலை போடு கிளிக் பண்ணுங்க) சிறப்பு விலை போடலாம். வழக்கமான விலைக்குத் திரும்ப தனி விலையை நீக்குங்க கிளிக் பண்ணுங்க.

3 முன்னோட்டத்துடன் மொத்த சரிசெய்தல் நேரடி விலையைத் தொடும் முன்னாடியே சதவீத தள்ளுபடி (-%) , நிலையான தள்ளுபடி (- Rs.) , நிலையான கூடுதல் விலை (+ Rs.) , அல்லது விலை மீதான லாபம் (செலவு + %) வச்சு தேர்ந்தெடுத்த பொருட்கள், ஒரு வகை அல்லது எல்லா பொருட்களையும் அப்டேட் பண்ணுங்க.

## ஸ்மார்ட் முழுமையாக்கும் விருப்பங்கள்

மொத்தமாக சரிசெய்... உள்ள, நாலு வகை முழுமையாக்கல்கள் மூலமா ஷெல்ஃப் லேபிள்களை நேர்த்தியா வச்சுக்குங்க:

- சரியான 2 தசமங்கள் (துல்லியமான வர்த்தக பில்களுக்கு).

- அருகிலுள்ள முழு ரூபாய் (Rs. 1.00) (தினசரி சுத்தமான ரொக்க விலை).

- அருகிலுள்ள Rs. 5.00 (கூட்டமான மார்க்கெட்ல சீக்கிரம் சில்லறை கொடுக்க).

- வசீகர விலை (.99) (பாரம்பரிய ஷெல்ஃப் விலை காட்சி).

செலவுக்கு குறைவான பாதுகாப்பு வலை: சரிசெய்தல்களைப் பயன்படுத்து கிளிக் பண்ணும் முன்னாடி முன்னோட்டம் அட்டவணையைப் பாருங்க. எந்தப் பொருளின் புது விலையும் கொள்முதல் அடக்கவிலைக்குக் கீழ போனா செலவுக்கு குறைவு (−Rs. X) எச்சரிக்கை பளிச்சுனு காட்டும் — தெரியாம நஷ்டத்துக்கு விக்கத் தேவையில்ல.

## 9.2 30 நொடியில காலை விலை மாற்றம் — தினசரி விலைப் பலகை ( F11 )

காய்கறி, முட்டை, மீன், கேஸ், சிமென்ட் மாதிரி தினமும் மாறுற பொருட்களை பொருள் திருத்தப் பக்கத்துல (அத்தி. 5) அடிக்கடி விலை மாறும் (விலைப் பலகை) டிக் பண்ணி வைங்க. தினமும் காலையில POS கவுண்டரிலிருந்து F11 அழுத்தினா ஒரே நிம்மதியான விலை-மாற்ற அட்டவணை திறக்கும் ( அமைப்புகள் → அம்சங்கள் -ல ஆன் பண்ணி, திருத்த அனுமதியுள்ள டெர்மினல்கள்ல கிடைக்கும்).

## 9.3 திட்டமிட்ட சலுகைகள் & சிறந்த-விலை (Best-Of) விதி

திருவிழா வார இறுதிகள், கிளியரன்ஸ் விற்பனை, அல்லது அமைதியான மதிய நேரங்களுக்கு சலுகை மேலாண்மை கீழ குறிப்பிட்ட நேரத்துக்கான சலுகைகளை உருவாக்குங்க. ஒவ்வொரு சலுகையும் எல்லா பொருட்களுக்கும் அல்லது ஒரு குறிப்பிட்ட வகைக்கும் பொருந்தும், குறிப்பிட்ட வார நாட்களைத் தேர்ந்தெடுக்கலாம் ( அனைத்து நாட்களும் , வார நாட்கள் , வார இறுதி விரைவு பட்டன்கள்), தினசரி நேர வரம்பும் வைக்கலாம் (இரவு நேர 22:00 to 04:00 உட்பட).

1 விரைவு ஆன்/ஆஃப் கட்டுப்பாடு தேதிகள் அல்லது வகை அமைப்பை அழிக்காமலேயே ஒரே சுவிட்சால எந்த சலுகையையும் நிறுத்தி வைக்கவோ திரும்ப ஆன் பண்ணவோ செய்யலாம்.

2 நேரம் & நோக்கத் தெளிவு தினசரி நேரம் (அல்லது நாள் முழுவதும் ), தொடக்க/முடிவு நேரம், மற்றும் முழு கடைக்கா அல்லது ஒரு வகைக்கா என்பதைத் தெளிவா படிச்சுக்கலாம்.

3 நிலை பேட்ஜ்கள் வர இருக்கு , காலாவதியாச்சு , மற்றும் ஆதரிக்கப்படாத பழைய சலுகை வகைகளை உடனடியா காட்டிக்கொடுக்கும்.

## விலைப் பட்டியலும் சலுகையும் எப்படிச் சேருது — சிறந்த-விலை விதி (இயல்புநிலை)

இயல்புநிலையா CB POS சிறந்த-விலை முறையை (best-of mode) பயன்படுத்துது ( அமைப்புகள் → விற்பனை & வரி -ல விலைப் பட்டியல்களுடன் விளம்பரங்களை இணைக்கவும் (Stack) ஆஃப் -ல இருக்கும்). வாடிக்கையாளருக்கு எந்த ஒரு விலை குறைவோ அது தானா கிடைக்கும் — எதிர்பாராம இரட்டை தள்ளுபடி ஆகாது:

ஒரு மாவு பாக்கெட்டின் வழக்கமான விலை Rs. 1,000.00 என வச்சுக்குவோம். ஹோட்டல் வாடிக்கையாளரின் மொத்த விலைப் பட்டியல் விலை Rs. 920.00 . வெள்ளிக்கிழமை மாலை 10% ஹேப்பி அவர் சலுகை சில்லறை விலையை Rs. 900.00 -ஆக் குறைக்குது.

சிறந்த-விலை முறையில , வாடிக்கையாளர் Rs. 900.00 செலுத்துவார் (Rs. 1,000, Rs. 920, Rs. 900-ல மிகக் குறைந்தது). நீங்க அமைப்புகள்ல Stack வேண்டுமென்றே ஆன் பண்ணினா மட்டும், அந்த 10% சலுகை Rs. 920 பட்டியல் விலையிலிருந்து கழிச்சு Rs. 828.00 ஆகும்.

பழைய BOGO சலுகைகள் பத்தின உண்மைக் குறிப்பு (v1.5.0): v1.5.0-ல புது சலுகைகள் சதவீதம் மற்றும் நிலையான தொகை தள்ளுபடிகளை மட்டுமே ஆதரிக்குது. பழைய ஒன்று வாங்கினால் ஒன்று இலவசம் (BOGO) பதிவுகள் வரலாறு அழியாம இருக்கக் காட்டப்படும், ஆனா பொருந்தாது (இந்த வகை இன்னும் வேலை செய்யாது) பேட்ஜோட தெரியும் — பில் போடும்போது தானா வேலை செய்யாது. ரெண்டு செல்லுபடியான சலுகைகள் ஒரே நேரத்துல வந்தா, CB POS எப்பவுமே வாடிக்கையாளருக்கு குறைவான விலையைத் தேர்ந்தெடுக்கும்; சேமிக்கும்போதும் உங்களுக்கு எச்சரிக்கும்.

கொழும்பு பேக்கரி யோசனை: பிரட் & பேஸ்ட்ரீஸ் வகைக்கு மட்டும் அனைத்து நாட்களும் 18:30 முதல் 20:30 வரை பேக்கரி மாலை 20% தள்ளுபடி சலுகை போட்டு வைங்க. கடையை மூடும் முன்னாடி மீதி பன்கள் சுலபமா வித்துத் தீர்ந்துடும், காசியர் மனக் கணக்கு போடத் தேவையே இல்ல.

இந்த அத்தியாயம் மத்த பகுதிகளோட இணைப்பு: வாடிக்கையாளர் விலைப் பட்டியலும் சலுகைகளும் POS விற்பனை யில (அத்தி. 3) அமைதியா தானாவே கணக்கிடப்படுது. அப்டேட் செஞ்ச விலைப் பலகை பொருட்கள் நேரா லேபிள் பிரிண்ட் (அத்தி. 5) பகுதிக்குப் போகும். தள்ளுபடி போன ஒவ்வொரு ரூபாயும் தள்ளுபடிகள் மற்றும் விலை மாற்றங்கள் (அத்தி. 12) அறிக்கையில வரும்.', 'published', '108', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-warranty-claims-ta', 'manual-warranty-claims', 'ta', (SELECT id FROM docs_categories WHERE slug='warranty'), 'warranty-claims', 'உத்தரவாதம், வரிசை எண்கள், கோரிக்கைகள் பலகை & நீட்டிக்கப்பட்ட திட்டங்கள்', 'மிக்சி அல்லது ஸ்மார்ட்போன் வாங்கி எட்டு மாசம் கழிச்சு வாடிக்கையாளர் திரும்ப வந்தா, மங்கிப்போன காகித ரசீதுகளைத் தேடுறது நேரத்தையும் நல்லெண்ணத்தையும் வீணாக்கும். அமைப்புகள் → அம்சங்க', 'மிக்சி அல்லது ஸ்மார்ட்போன் வாங்கி எட்டு மாசம் கழிச்சு வாடிக்கையாளர் திரும்ப வந்தா, மங்கிப்போன காகித ரசீதுகளைத் தேடுறது நேரத்தையும் நல்லெண்ணத்தையும் வீணாக்கும். அமைப்புகள் → அம்சங்கள் -ல உத்தரவாதம் & பழுதுபார்ப்பு (மற்றும் வரிசை எண் / IMEI கண்காணிப்பு ) ஆன் பண்ணுங்க; விற்பனை நேரத்திலேயே வாக்குறுதியை நிரந்தரமா சேமிச்சுக்கலாம், F9 அழுத்தி ரெண்டு நொடியில தேடலாம், ஒவ்வொரு பழுதுபார்ப்பு அல்லது வழங்குநர் RMA-வையும் வாடிக்கையாளர் திரும்ப வாங்கிப் போற வரைக்கும் கண்காணிக்கலாம்.

## 10.1 மீண்டும் பயன்படுத்தக்கூடிய உத்தரவாதக் கொள்கைகள் & ஸ்னாப்ஷாட் வாக்குறுதி

உங்க வழக்கமான உத்தரவாத மாதிரிகளை ஒரு தடவை உத்தரவாதக் கொள்கைகள் கீழ உருவாக்கி வச்சுக்குங்க. ஒவ்வொரு கொள்கையிலயும் ஆங்கிலம், சிங்களம் மற்றும் தமிழ் பெயர்கள், கால அளவு (நாட்கள், மாசங்கள், வருடங்கள்), தீர்வு ( பழுதுபார்த்தல் அல்லது மாற்றுதல் , பழுதுபார்த்தல் மட்டும் , மாற்றுதல் மட்டும் , அல்லது பணம் திரும்பப் பெறுதல் ), வழங்குநர் விவரம், மற்றும் நீர் அல்லது அடிபட்ட சேதம் போன்ற விலக்குகள் இருக்கும். விற்பனை முடிஞ்ச உடனே, CB POS அந்த விதிமுறைகளை வாடிக்கையாளரின் உத்தரவாதப் பதிவுல நிரந்தரமா ஸ்னாப்ஷாட் (Snapshot) எடுத்து சேமிக்கும் — அடுத்த வருஷம் நீங்க கொள்கையை மாற்றினாலும் போன வருஷம் வாடிக்கையாளருக்குக் கொடுத்த வாக்குறுதி ஒருபோதும் மாறாது.

1 மூணு கொள்கை வகைகள் கடைக்குள்ள பழுதுபார்க்க கடை உத்தரவாதம் , ஏஜென்ட்/பிராண்ட் காப்பீட்டுக்கு உற்பத்தியாளர் உத்தரவாதம் , பணம் செலுத்தி சேர்க்கும் திட்டங்களுக்கு நீட்டிக்கப்பட்ட உத்தரவாதம் பயன்படுத்துங்க.

2 AFTER_BASE நீட்டிப்பு விதி கட்டண நீட்டிக்கப்பட்ட திட்டங்கள் இயல்புநிலையா AFTER_BASE விதியைப் பயன்படுத்துது; அதாவது கூடுதல் காப்பீடு அடிப்படை உத்தரவாதத்தோட ஒன்றாம, அது முடிஞ்ச பிறகுதான் தொடங்கும்.

3 ஸ்னாப்ஷாட் விலக்குகள் ஒரு தடவை டைப் பண்ணின விதிமுறைகள் பிரிண்ட் எடுத்த உத்தரவாத அட்டைகள், தேடல்கள், மற்றும் தேவைப்படும்போது சட்டப்பூர்வ வரி விலைப்பட்டியல்களில் தானாவே காட்டப்படும்.

## செயல்முறை உதாரணம் — AFTER_BASE உங்க வாக்குறுதியை எப்படிப் பாதுகாக்குது

ஒரு வாடிக்கையாளர் 1 மார்ச் 2026 அன்று 12 மாச உற்பத்தியாளர் உத்தரவாதத்துடன் ( 28 பிப்ரவரி 2027 வரை) ரைஸ் குக்கர் வாங்குறார்; கூடவே கட்டண 12 மாச நீட்டிக்கப்பட்ட உத்தரவாத திட்டமும் சேர்த்துக்குறார்.

நீட்டிக்கப்பட்ட கொள்கை AFTER_BASE பயன்படுத்துறதால, முதல் வருஷத்தோட ஓடி ஒரு நாளையும் வீணாக்காது. இது 1 மார்ச் 2027 தொடங்கி சுத்தமா 29 பிப்ரவரி 2028 வரைக்கும் செல்லும் — முழுசா ரெண்டு வருஷம் பாதுகாப்பு!

## 10.2 கோரிக்கைகள் பலகையில பழுதுபார்ப்பு & வழங்குநர் RMA கண்காணிப்பு

ஒரு வாடிக்கையாளரின் பொருளும் பின்னால ஷெல்ஃப்லயோ விநியோகஸ்தர் WhatsApp சாட்லயோ தொலைஞ்சு போகக் கூடாது. உத்தரவாதக் கோரிக்கைகள் பலகை நிம்மதியான மாஸ்டர்-டீடெய்ல் அமைப்பைப் பயன்படுத்துது — காப்பீடு பேட்ஜ்கள் ( காப்பீடு உள்ளது vs. காப்பீடு இல்லை / கட்டணம் உண்டு ) மற்றும் பொருளை வாங்கினதிலிருந்து வாடிக்கையாளர் திரும்ப எடுக்குறது வரைக்குமான கறாரான நிலை வரிசையோட!

1 வரிசை வடிகட்டிகள் தாமதமான விநியோகஸ்தர்களை உடனே ஃபாலோ-அப் பண்ண திறந்த கோரிக்கைகள் , வழங்குநரிடம் அனுப்பப்பட்டது , அல்லது சப்ளையரிடம் (14 நாட்களுக்கு மேல்) வடிகட்டிக்கு நேரடியா தாவலாம்.

2 முழு விவரப் பலகம் வாடிக்கையாளர் போன் நம்பர், சரியான வரிசை/IMEI எண், சொன்ன கோளாறு, வழங்குநர் அனுப்புதல் ரெஃபரன்ஸ், மற்றும் ஒவ்வொரு படியின் முழு வரலாற்றையும் ஒரே இடத்துல பாருங்க.

3 இருப்பு-பாதுகாப்பான தீர்வு இருப்பிலிருந்து மாற்று தேர்ந்தெடுத்தா, மாற்றுப் பொருள் தானாவே கையிருப்பிலிருந்து கழிஞ்சு சரியான StockMovement பதிவும் விழும்.

கோரிக்கை நிலை / உங்க கடையில இதோட அர்த்தம் / அடுத்த வழக்கமான செயல்

INTAKE / வாடிக்கையாளர் பொருளைக் கொடுத்துட்டார்; கோளாறு குறிப்பும் பெறுதல் சீட்டும் தயார். / பரிசோதனைக்கு நகர்த்துங்க, வழங்குநருக்கு அனுப்புங்க, அல்லது விலக்கு இருந்தா நிராகரிங்க.

IN_INSPECTION / உண்மையான கோளாறா இல்ல அடிபட்ட/நீர் சேதமான்னு உங்க டெக்னீசியன் சரிபாக்குறார். / விநியோகஸ்தருக்கு அனுப்புங்க, கடையிலேயே சரிசெய்யுங்க, அல்லது காரணத்தோட நிராகரிங்க.

SUPPLIER_DISPATCHED / பழுதுபார்க்க அல்லது மாற்றி வர பிராண்ட் ஏஜென்ட் அல்லது விநியோகஸ்தருக்கு அனுப்பப்பட்டிருக்கு. / திரும்பி வர்ற வரைக்கும் சப்ளையரிடம் (14 நாட்களுக்கு மேல்) வடிகட்டியில கவனிச்சுக்குங்க.

SUPPLIER_RETURNED / பொருள் கடைக்குத் திரும்பிடுச்சு; வழங்குநர் கிரெடிட் அல்லது பழுது செலவு பதிவு செய்யப்பட்டிருக்கு. / இறுதி முடிவைப் பதிவு பண்ணி RESOLVED நிலைக்கு நகர்த்துங்க.

RESOLVED / பழுதுபார்க்கப்பட்டாச்சு, இருப்பிலிருந்து மாற்றப்பட்டாச்சு, அல்லது பணம் திரும்பக் கொடுத்தாச்சு. காப்பீடு இல்லாட்டி வாடிக்கையாளர் கட்டணம் பதிவு செய்யப்பட்டிருக்கும். / பொருளை எடுக்க வாடிக்கையாளருக்குக் கால் பண்ணுங்க.

COLLECTED / வாடிக்கையாளர் பொருளைப் பெற்றுக்கொண்டார்; கோரிக்கை சுத்தமா முடிவடைஞ்சது. / முடிஞ்சது (கோரிக்கை பதிவு & செலவு அறிக்கைகளில் பாதுகாக்கப்படும்).

## 10.3 ரெண்டு நொடி கவுண்டர் தேடல் ( F9 ) & வரிசை எண் திருத்தங்கள்

மாலை கூட்டமான நேரத்துல, POS விற்பனையில எங்கிருந்தும் F9 அழுத்தி உத்தரவாத தேடல் மற்றும் நிலை திறங்க. ஃபோக்கஸ் நேரடியா தேடல் பெட்டியில நிக்கும்; அதனால பெட்டியில இருக்குற வரிசை/IMEI பார்கோடை நேரா ஸ்கேன் பண்ணலாம் — இல்லனா ரசீது எண், உத்தரவாத குறியீடு, வாடிக்கையாளர் பேர், அல்லது போன் நம்பரை டைப் பண்ணலாம்.

தணிக்கைக்கு உட்பட்ட வரிசை எண் திருத்தம்: அவசர பில் போடும்போது ஒரு IMEI இலக்கத்தைத் தப்பா அடிச்சுட்டீங்களா? அனுமதியுள்ள மேலாளர்கள் உத்தரவாத தேடல் உள்ளேயே வரிசை எண்ணைச் சரிசெய்யலாம். CB POS ஒரு தெளிவான எழுத்துப்பூர்வ காரணத்தைக் (உதாரணம்: “பில் போடும்போது தப்பா அடிச்ச வரிசை எண் திருத்தப்பட்டது” ) கட்டாயமா கேக்கும், பழைய மற்றும் புது எண்கள் ரெண்டையும் தணிக்கைப் பதிவு ல சேமிக்கும்.

எளிய வாடிக்கையாளர் தக்கவைப்பு பழக்கம்: அமைப்புகள் → ரசீது → காட்சி -ல இருக்குற உத்தரவாத அட்டைகளை அச்சிடுக அமைப்பை பணம் செலுத்திய பின் கேளுங்கள் அல்லது எப்பொழுதும் அச்சிடுக என வச்சுக்குங்க. அப்புறம் மாசந்தோறும் காலாவதியாகும் உத்தரவாதங்கள் அறிக்கையைப் பார்த்து காப்பீடு முடியும் முன்னாடியே வாடிக்கையாளர்களுக்கு நினைவூட்டுங்க.

இந்த அத்தியாயம் மத்த பகுதிகளோட இணைப்பு: கொள்கைகள் சரக்கு மேலாண்மை யில (அத்தி. 5) பொருட்கள் அல்லது வகைகளோட இணையுது. வரிசை/IMEI பதிவு POS விற்பனை நேரத்துல (அத்தி. 3) நடக்குது. உத்தரவாத காப்பீடு மற்றும் பழுதுபார்ப்பு செலவுகள் கோரிக்கை பதிவு மற்றும் கோரிக்கை செலவு பகுப்பாய்வு உட்பட 5 உத்தரவாத அறிக்கைகளுக்கு (அத்தி. 12) போகுது.', 'published', '109', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-invoices-ta', 'manual-invoices', 'ta', (SELECT id FROM docs_categories WHERE slug='receipts'), 'invoices', 'ஆவணங்கள் உலாவி, மேற்கோள்கள் & 2026 சட்டப்பூர்வ VAT வரி விலைப்பட்டியல்கள்', 'உங்க கடையில உருவாகுற ஒவ்வொரு ரசீது, மேற்கோள், கொள்முதல் பதிவு மற்றும் ரத்தான பில்லும் ஒரே தேடக்கூடிய ஆவணங்கள் உலாவியில சேருது. VAT பதிவு பெற்ற வணிகங்களுக்கு, CB POS இலங்கையின் VAT ', 'உங்க கடையில உருவாகுற ஒவ்வொரு ரசீது, மேற்கோள், கொள்முதல் பதிவு மற்றும் ரத்தான பில்லும் ஒரே தேடக்கூடிய ஆவணங்கள் உலாவியில சேருது. VAT பதிவு பெற்ற வணிகங்களுக்கு, CB POS இலங்கையின் VAT Act No. 14 of 2002 (Section 20) மற்றும் 2026 Gazette விதிகளின்படி சட்டப்பூர்வ A4 PDF வரி விலைப்பட்டியல்களையும் உருவாக்குது — இடைவெளியே இல்லாத தொடர் எண்கள், கறாரான [ ORIGINAL ] / [ COPY ONLY ] முத்திரை, மற்றும் தெளிவான சிங்களம் மற்றும் தமிழ் வெக்டர் எழுத்துக்களோட!

## 11.1 ஒருங்கிணைந்த ஆவணங்கள் உலாவியைப் பயன்படுத்துவது

இடது மெனுவிலிருந்து ஆவணங்கள் திறந்து நிம்மதியான மாஸ்டர்-டீடெய்ல் அமைப்பில உங்க முழு ஆவண வரலாற்றையும் பாருங்க. அம்பு விசைகளை (arrow keys) வச்சு இடது பட்டியல்ல நகரும்போதே, வலது பக்கத்துல வரி பொருட்கள், வரி தொகை, கொடுப்பனவு, குறிப்பு மற்றும் நபர் விவரங்கள் உடனடியா அப்டேட் ஆகும்.

1 வகை, நிலை & தேதி வடிகட்டிகள் வகை ( எல்லாம் , விற்பனைகள் , கொள்முதல்கள் , மேற்கோள் ), நிலை ( முடிந்தது , ரத்து , வரைவு , மேற்கோள் , காலாவதி , மாற்றப்பட்டது ), மற்றும் தொடக்கம் / முடிவு தேதிகள் வச்சு சீக்கிரம் வடிகட்டலாம்.

2 நேரடி விவரப் பலகம் பாப்-அப் திறக்காமலேயே ஒவ்வொரு பொருள் வரி, அலகு விலை, தள்ளுபடி, VAT (18%), SSCL (2.5%), நிகர வருவாய், காலாவதி தேதி மற்றும் பணம் செலுத்தின முறையைப் பாருங்க.

3 நேரடி செயல்கள் மறுபிரிண்ட் , விற்பனையா மாற்று (மேற்கோள்களுக்கு), திருப்பிச் செலுத்து , ரத்து செய் , அல்லது மாற்று (ஒரு ஆர்டரை வேற செயல்பாட்டு பயனருக்கு மாத்த) கிளிக் பண்ணுங்க.

ஆவண வகை / எதுக்குப் பயன்படுத்துவீங்க / வழக்கமான நிலைகள் / முக்கிய செயல்கள்

விற்பனைகள் (ரசீது & பில்கள்) / முடிஞ்ச கவுண்டர் பில்கள், அசல் விற்பனையோட இணைந்த ரீஃபண்டுகள் மற்றும் ரத்தான பில்கள். / முடிந்தது , ரத்து / மறுபிரிண்ட், திருப்பிச் செலுத்து, ரத்து செய், மாற்று.

கொள்முதல்கள் (GRN பதிவுகள்) / வழங்குநர் பில் ரெஃபரன்ஸ் மற்றும் மொத்த தொகையோடு வந்த சரக்கு குறிப்புகள். / முடிந்தது , வரைவு / பொருள் வரிகள், மொத்த செலவு & வழங்குநர் இணைப்பைப் பாருங்க.

மேற்கோள் / Proforma / பள்ளிகள், அலுவலகங்கள், கட்டிடக்கலைஞர்கள் அல்லது மொத்த வாடிக்கையாளர்களுக்கான முறையான விலை மதிப்பீடுகள். / மேற்கோள் , மாற்றப்பட்டது , காலாவதி / + புதிய மேற்கோள் , மறுபிரிண்ட், POS கார்ட்டில் விற்பனையா மாற்று .

## 11.2 2026 சட்டப்பூர்வ VAT வரி விலைப்பட்டியல்கள்

அமைப்புகள் → விற்பனை & வரி -ல VAT ஆன் பண்ணி, உங்க கடையின் 9-இலக்க TIN எண்ணையும் அமைத்திருந்தா, பில் போடும்போது அதிகாரப்பூர்வ VAT வரி விலைப்பட்டியலை வழங்குக டிக் பண்ணின உடனே இலங்கையின் கறாரான IRD விதிகளுக்கு உட்பட்ட A4 வரி விலைப்பட்டியல் உருவாகும்.

## அணு-பாதுகாப்பான தொடர் வடிவம்: YYMMM_QQQQ_XXXXX

ஒவ்வொரு வரி விலைப்பட்டியலும் மாதாந்திர முன்னொட்டுக்கு டேட்டாபேஸ்-லாக் செஞ்ச இடைவெளியே இல்லாத தொடர் எண்ணைப் பெறுது:

- YYMMM — 2-இலக்க ஆண்டு மற்றும் மாறாத 3-எழுத்து மாதம் (உதாரணம்: 26DEC ).

- QQQQ — உங்க கவுண்டரின் தனித்துவமான டெர்மினல் ஐடி ( அமைப்புகள் → ஆவணங்கள் -ல வச்சது, உதாரணம்: MAIN அல்லது TERM01 ).

- XXXXX — ஒவ்வொரு மாசமும் புதுசா தொடங்கும் 5-இலக்க வரிசை எண் (உதாரணம்: 00042 ).

- Credit Notes: ஒரு வரி விலைப்பட்டியலுக்கு ரீஃபண்ட் போட்டா தானாவே CN_ முன்னொட்டு சேரும் (உதாரணம்: CN_26DEC_TERM01_00001 ).

## [ ORIGINAL ] vs. [ COPY ONLY ] பாதுகாப்பு

உங்க தணிக்கைப் பதிவு கச்சிதமா இருக்க ஒற்றை-அசல் முத்திரையை CB POS தானாவே அமல்படுத்துது:

- முதல் வெற்றிகரமான பிரிண்ட் அல்லது PDF ஏற்றுமதி க்கு மட்டும்தான் [ ORIGINAL ] முத்திரை விழும், original_printed_at நேரமும் சேமிப்பாகும்.

- டிஸ்க்ல PDF சேமிக்க முடியாம போனா, ORIGINAL முத்திரை வீணாகாது — போல்டர் அல்லது பிரிண்டரைச் சரிசெய்துட்டு சுத்தமா மறுபடி முயற்சிக்கலாம்.

- அப்புறம் எடுக்குற ஒவ்வொரு மறுபிரிண்ட்லயும் தானாவே [ COPY ONLY ] முத்திரை விழும், அதிகரிச்ச பிரிண்ட் எண்ணிக்கையும் பதிவாகும்.

## கட்டாய வாங்குபவர் சரிபார்ப்பு & 28-நாள் அவகாசம்

சட்டப்பூர்வ வரி விலைப்பட்டியல் வழங்கும் முன்னாடி, வாங்குபவரின் மூணு விவரங்களை CB POS சரிபாக்கும்: பெயர் , முகவரி , மற்றும் சரியான 9-இலக்க TIN (இலக்கங்கள் மட்டும்). மூல விற்பனை தேதியிலிருந்து 28-நாள் சட்டப்பூர்வ கால அவகாசத்துக்குள்ள வரி விலைப்பட்டியலை வழங்கணும். உருவாகுற ஒவ்வொரு A4 PDF-லயும் வழங்கிய தேதி, விநியோக தேதி, பொருள் வாரியான மதிப்பு, VAT/SSCL பிரிவு, பணம் செலுத்தின முறை, உத்தரவாத ஸ்னாப்ஷாட் (பொருந்தும்போது), கையொப்பக் கட்டங்கள் மற்றும் குறைந்தது 5 வருடங்களுக்குப் பதிவுகளைப் பாதுகாக்குற நினைவூட்டல் இருக்கும்.

துல்லியமான சிங்களம் & தமிழ் வெக்டர் PDF-கள்: மங்கலான ஸ்கிரீன்ஷாட்களுக்குப் பதிலா HarfBuzz + Noto Sans வெக்டர் எழுத்துக்கள் மூலமா சிங்களம் (සිංහල) மற்றும் தமிழ் (தமிழ்) வடிவமைக்குது. எந்த ஜூம் அளவிலும் பெயர், முகவரி, பொருட்கள் கத்தி மாதிரி தெளிவா இருக்கும், PDF வியூவர்கள்ல தேட முடியும், சின்ன கோப்பு அளவுல மின்னஞ்சல்ல சீக்கிரம் அனுப்பவும் முடியும்.

பல-கவுண்டர் பாதுகாப்பு விதி: LAN Sync அல்லது PostgreSQL-ல ரெண்டு அல்லது அதிக கம்ப்யூட்டர்கள் பயன்படுத்துறீங்களா? அமைப்புகள் → ஆவணங்கள் -ல ஒவ்வொரு கவுண்டருக்கும் தனித்துவமான டெர்மினல் ஐடி (உதாரணம்: TERM01 , TERM02 ) கொடுங்க. அப்போதான் கவுண்டர்களுக்கு இடையில வரிசை எண் மோதாது, ஒவ்வொரு வரி விலைப்பட்டியல் தொடரும் சுத்தமா தடமறிய முடியும்.

இந்த அத்தியாயம் மத்த பகுதிகளோட இணைப்பு: விலைப்பட்டியல்களும் மேற்கோள்களும் POS விற்பனை யிலிருந்தோ (அத்தி. 3) அல்லது இங்க + புதிய மேற்கோள் மூலமாவோ தொடங்கும். வரி விலைப்பட்டியல் மொத்த தொகை, Credit Notes, மற்றும் கொள்முதல் (அத்தி. 7) பகுதியிலிருந்து வர்ற உள்ளீட்டு VAT எல்லாம் வரி பொறுப்பு அறிக்கை மற்றும் வரி தாக்கல் சுருக்கம் (அத்தி. 12) அறிக்கைகளில் ஒண்ணா சேர்ந்து சரியாகும்.', 'published', '110', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-reports-ta', 'manual-reports', 'ta', (SELECT id FROM docs_categories WHERE slug='reports'), 'reports', 'உங்க கணக்குகளைத் தெளிவா தெரிஞ்சுக்கோங்க: அறிக்கைகள் மையமும் 23 அறிக்கைகளும்', 'மாதக் கடைசியில காகிதப் பில்களை Excel-ல டைப் பண்ணியே பல கடைக்காரங்களுக்கு முழு ஞாயிற்றுக்கிழமையும் போயிடும். CB POS அந்தச் சிரமத்தை முழுசா இல்லாம ஆக்குது. மேலாண்மை → அறிக்கைகள் உள்ள', 'மாதக் கடைசியில காகிதப் பில்களை Excel-ல டைப் பண்ணியே பல கடைக்காரங்களுக்கு முழு ஞாயிற்றுக்கிழமையும் போயிடும். CB POS அந்தச் சிரமத்தை முழுசா இல்லாம ஆக்குது. மேலாண்மை → அறிக்கைகள் உள்ளே, 23 ரெடிமேட் அறிக்கைகள் இருக்கு. உங்க தினசரி விற்பனை, சரக்கு, வரி, கடன், தணிக்கை, உத்தரவாதக் கேள்விகள் எல்லாத்துக்கும் நொடிகள்ல பதில் கிடைக்கும் — உடனடி ஃபில்டர், பிரிண்ட், Excel, PDF, நேரடி மின்னஞ்சல் வசதிகளோடவே.

## 12.1 அறிக்கைகள் மையம் (Reports Catalog Hub)

அறிக்கைகள் பக்கத்தைத் திறக்கும்போது, ஆங்கிலம், சிங்களம், தமிழ் எதுக்கு மாறினாலும் இடம் மாறாத நிலையான வரிசையில கார்டுகளா அறிக்கைகள் காட்டப்படும்: விற்பனை → சரக்கு → நிதி → தணிக்கை → உத்தரவாதம் .

மேல இருக்கிற தேடல் பெட்டியில பேர் டைப் பண்ணி எந்த அறிக்கையையும் உடனே திறக்கலாம். தினமும் பார்க்கிற அறிக்கை கார்டோட மூலையில இருக்கிற சின்ன நட்சத்திரத்தை கிளிக் பண்ணா, அது மேல இருக்கிற விருப்பமானவை குழுவுல பின் ஆகிடும். நீங்க ஆஃப் பண்ணி வச்சிருக்கிற அம்சங்களுக்கான அறிக்கைகள் — உதாரணத்துக்கு கடன் புத்தகம், உத்தரவாதம், அல்லது VAT — ஆன் பண்ற வரைக்கும் நீட்டா மறைஞ்சிருக்கும். அதனால உங்க கடைக்குத் தேவையானது மட்டும் தெளிவா தெரியும்.

## 12.2 தானாக ஓடும் ஃபில்டர்கள், மொத்தக் கணக்கு & பின்னணி வேகம்

நீளமான அட்டவணைகளைக் கண் வலிக்காம படிக்கிற மாதிரி ஒவ்வொரு அறிக்கையும் முழுத் திரை அகலத்துல திறக்கும். தனி “Generate” பட்டனைத் தேட வேண்டியதில்லை. தேதி, கேஷியர், வகை, அல்லது வழங்குநர் ஃபில்டரை மாத்தின உடனே அறிக்கை பின்னணியில தானாகவே புதுப்பிக்கப்படும் — ஒரு வருஷப் பில்கள் இருந்தாலும் திரை மெதுவாகாம ஸ்மூத்தா வேலை செய்யும்.

அட்டவணைக்கு மேல இருக்கிற KPI கார்டுகள் இப்போ திரையில தெரியிற பக்கத்துக்கு மட்டும் இல்லாம, ஃபில்டருக்குப் பொருந்தற எல்லா பதிவுகளுக்கும் சேர்த்து மொத்தக் கணக்கைக் காட்டும். கீழே இருக்கிற மொத்த வரிசை (Totals row) நீங்க ஸ்க்ரோல் பண்ணும்போது நகராம அங்கேயே நிற்கும். சின்ன லேப்டாப் திரையிலயும் பக்கவாட்டுல நீட்டா ஸ்க்ரோல் பண்ணி ரூபாய், அளவு, சதவீதம் எல்லாத்தையும் ஒரே பார்வையில படிக்கலாம்.

1 தானாக ஓடும் ஃபில்டர்கள்: தேதி, கேஷியர், வகை, வழங்குநர் எதை மாத்தினாலும் அட்டவணை உடனே புதுப்பிக்கப்படும்.

2 KPI சுருக்க கார்டுகள்: திரையில தெரியிற பக்கத்துக்கு மட்டும் இல்லாம, மொத்த ஃபில்டர் முடிவுக்கும் கணக்கிடப்பட்ட தொகை.

3 நிலையான அடி வரிசை: நூறு வரிசைகளுக்குக் கீழ ஸ்க்ரோல் பண்ணாலும் மொத்தத் தொகை எப்பவும் கீழேயே தெரியும்.

4 ஒரே கிளிக் ஏற்றுமதி: ஃபில்டர் செய்த அதே அறிக்கையை பிரிண்டர், Corporate Navy PDF, Excel ( .xlsx ), அல்லது மின்னஞ்சலுக்கு அனுப்பலாம்.

## 12.3 எல்லா 23 அறிக்கைகளோட முழுப் பட்டியல்

ஒவ்வொரு அறிக்கையும் லாக் இன் பண்ணியிருக்கிற பயனரோட அனுமதியைச் சரிபார்த்த பின்னாடிதான் திறக்கும். நீங்க அனுமதி கொடுத்தா மட்டும் கேஷியர்கள் தினசரி செயல்பாட்டு அறிக்கைகளைப் பார்க்க முடியும்; முக்கியமான லாப அறிக்கைகளும் வரித் தாக்கல் விவரங்களும் உரிமையாளர்களுக்கும் மேனேஜர்களுக்கும் மட்டுமே தெரியும்.

# / அறிக்கையின் பேர் / இது என்ன கேள்விக்குப் பதில் சொல்லும்? / எப்போது பார்க்கணும்? / நிபந்தனை / அனுமதி

விற்பனை அறிக்கைகள் (6)

1 / தினசரி விற்பனை சுருக்கம்

daily_sales_summary / ஒவ்வொரு நாளும் கடையில எவ்வளவு வருமானம் வந்தது, எத்தனை பில்கள் முடிஞ்சது? / தினமும் மாலை / எப்பவும் ஆன் · view_sales

2 / வகை வாரியான விற்பனை

sales_by_category / எந்தப் பிரிவு அதிக விற்றுமுதல் தருது, எந்தப் பிரிவு மெதுவா போகுது? / வாராந்திரம் / மாதாந்திரம் / எப்பவும் ஆன் · view_sales

3 / பொருள் வாரியான விற்பனை

sales_by_product / வேகமா விக்கிற முக்கியப் பொருட்கள் எது, ஒவ்வொண்ணும் மொத்த வருமானத்துல எத்தனை பங்கு தருது? / வாராந்திரம் / ரீ-ஆர்டர் முன்னாடி / எப்பவும் ஆன் · view_sales

4 / கேஷியர் செயல்பாடு

cashier_performance / ஒவ்வொரு பணியாளரும் எத்தனை பில் போட்டாங்க, எவ்வளவு விற்பனை பண்ணாங்க? / வாராந்திரம் / சம்பள நேரம் / எப்பவும் ஆன் · view_sales

5 / தள்ளுபடிகள் மற்றும் விலை மாற்றங்கள்

discounts_overrides / பொருள் தள்ளுபடி, பில் தள்ளுபடி, லாயல்டி கழிவு, அல்லது கைமுறை விலை குறைப்பால லாபம் எங்கே குறையுது? / வாராந்திரத் தணிக்கை / எப்பவும் ஆன் · view_sales

6 / பணம் செலுத்தும் முறை சுருக்கம்

payment_method_summary / காசு, கார்டு, கடன், காசோலை, வங்கிப் பரிமாற்றம், QR வழியா தனித்தனியா எவ்வளவு பணம் வந்தது? / தினசரி / வங்கிச் சரிபார்ப்பு / எப்பவும் ஆன் · view_sales

சரக்கு அறிக்கைகள் (2)

7 / இருப்பு மதிப்பீடு

inventory_valuation / சராசரி அடக்கவிலை (AVCO) படி அலமாரில எவ்வளவு பணம் சரக்கா இருக்கு, சில்லறை விலை மதிப்பு என்ன? / மாதாந்திரம் / தணிக்கை / எப்பவும் ஆன் · inventory.view

8 / குறைந்த சரக்கு எச்சரிக்கை

low_stock / மறு ஆர்டர் நிலைக்குக் கீழ போன பொருட்கள் எது, முதல்ல எந்த வழங்குநருக்கு போன் பண்ணணும்? / தினசரி / PO போடும் முன்னாடி / எப்பவும் ஆன் · inventory.view

நிதி அறிக்கைகள் (6)

9 / லாபம் & நஷ்ட அறிக்கை

profit_loss / பொருளின் அடக்கவிலை (COGS) மற்றும் SSCL செலவைக் கழிச்சதுக்குப் பிறகு நிஜமான மொத்த லாபமும் மார்ஜின் சதவீதமும் என்ன? / வாராந்திரம் / மாதாந்திரம் / உரிமையாளர்/மேலாளர் · view_profit

10 / வரி பொறுப்பு அறிக்கை

tax_liability / ஒவ்வொரு இன்வாய்ஸுக்கும் Output VAT, SSCL செலவு, GRN Input VAT கணக்குப்படி நிகர VAT பொறுப்பு எவ்வளவு? / மாதாந்திரம் / வரி ஆய்வு / VAT ஆன் இருக்கணும் · view_sales

11 / வரி தாக்கல் சுருக்கம்

tax_filing_summary / உள்நாட்டு வருவாய்த் துறைத் தாக்கலுக்குக் கணக்காளர்கிட்ட கொடுக்க வேண்டிய பிரிவு வாரியான மொத்தக் கணக்குகள் என்ன? / மாதாந்திரம் / காலாண்டு / VAT ஆன் இருக்கணும் · view_sales

12 / பண ஓட்ட அறிக்கை

cash_flow / விற்பனை, கடன் வசூல், செலவுகள், வழங்குநர் கட்டணங்கள் எல்லாத்தையும் சேர்த்துப் பார்த்தா கடையில பணம் அதிகமா உள்ளே வந்ததா, வெளியே போச்சா? / வாராந்திரம் / மாதாந்திரம் / எப்பவும் ஆன் · view_sales

13 / வாடிக்கையாளர் கடன் அறிக்கை

customer_credit / கடன் வாடிக்கையாளர்களுக்கு மொத்தம் எவ்வளவு கடன் கொடுத்திருக்கு, ஒவ்வொருத்தரோட கடன் வரம்புல இன்னும் எவ்வளவு மீதி இருக்கு? / வாராந்திரம் / அம்சம்: credit_book · view_sales

14 / தாமதமான வாடிக்கையாளர்கள்

overdue_customers / எந்தக் கடன் வாடிக்கையாளர்கள் கெடு தாண்டியும் கட்டலை, எத்தனை நாள் தாமதம், கடைசியா எப்ப பணம் கட்டினாங்க? / தினசரி / வாராந்திரம் / அம்சம்: credit_book · view_sales

தணிக்கை மற்றும் இழப்புத் தடுப்பு அறிக்கைகள் (4)

15 / சரக்கு நகர்வு தணிக்கை

stock_movement / ஒரு பொருளோட சரக்கு எண்ணிக்கை ஏன் மாறுச்சு — விற்பனை, GRN, சேதம், திருப்பி அனுப்புதல், சரிசெய்தல் — அதை யாரு பண்ணாங்க? / கணக்கு வித்தியாசம் வரும்போது / எப்பவும் ஆன் · view_sales

16 / பண நகர்வு தணிக்கை

cash_movement_audit / பணப்பெட்டியில உள்ளே போட்ட தொடக்கக் காசும், சின்னச் செலவுக்கு எடுத்த பணமும் யாரு, என்ன காரணத்துக்காகப் பண்ணாங்க? / தினசரி / ஷிப்ட் முடிவு / எப்பவும் ஆன் · view_sales

17 / ஷிப்ட் வித்தியாச அறிக்கை

shift_variance / இருக்க வேண்டிய காசை விட எந்த ஷிப்ட் குறைவாவோ அதிகமாவோ முடிஞ்சது, கேஷியர் எழுதின குறிப்பு என்ன? / தினசரி / வாராந்திரம் / எப்பவும் ஆன் · view_sales

18 / ரத்து & ரீஃபண்ட் அறிக்கை

void_refund / பில்களை ரத்து அல்லது ரீஃபண்ட் பண்ணது யாரு, எந்த அசல் ரசீது, காரணம் என்ன, அனுமதி கொடுத்த மேனேஜர் யாரு? / தினசரி / வாராந்திரம் / எப்பவும் ஆன் · view_sales

உத்தரவாதம் மற்றும் RMA அறிக்கைகள் (5)

19 / செயலில் உள்ள உத்தரவாதங்கள்

warranty_active / எந்த விற்பனைப் பொருட்களுக்கும் சீரியல் எண்களுக்கும் இப்போ உத்தரவாதம் நடக்குது, எப்ப வரைக்கும், நீட்டிக்கப்பட்ட திட்ட வருமானம் எவ்வளவு? / வாராந்திரம் / சரிபார்ப்பு / அம்சம்: warranty · warranty.view

20 / காலாவதியாகும் உத்தரவாதங்கள்

warranty_expiring / அடுத்த 30, 60, அல்லது 90 நாட்கள்ல எந்த வாடிக்கையாளர் உத்தரவாதங்கள் முடியுது? புதுப்பிப்பு அல்லது ஃபாலோ-அப்க்கு உதவும். / மாதாந்திரம் / அம்சம்: warranty · warranty.view

21 / கோரிக்கை பதிவு

warranty_claims_register / திறந்திருக்கிற, சப்ளையருக்கு அனுப்பிய, முடிஞ்ச ஒவ்வொரு பழுதுபார்ப்புக் கோரிக்கையோட நிலை, தீர்வு, எத்தனை நாள் ஆச்சு? / தினசரி / வாராந்திரம் / அம்சம்: warranty · warranty.view

22 / பொருள் / சப்ளையர் வாரியாக கோரிக்கைகள்

warranty_claims_by_product_supplier / எந்த மாடல் அல்லது விநியோகஸ்தர்கிட்ட அதிக பழுது, மாற்றீடு, தாமதமான திரும்பல் வருது? / மாதாந்திரம் / கொள்முதல் ஆய்வு / அம்சம்: warranty · warranty.view

23 / கோரிக்கை செலவு பகுப்பாய்வு

warranty_claim_cost / வாடிக்கையாளர் கட்டணம் மற்றும் சப்ளையர் கடனைக் கழிச்சதுக்குப் பிறகு மாற்றீடும் பழுதுபார்ப்பும் கடைக்கு நிஜமா எவ்வளவு செலவாச்சு? / மாதாந்திரம் / நிதி ஆய்வு / அம்சம்: warranty · view_profit + warranty.view

இலங்கையில் லாபமும் SSCL வரியும்: வாடிக்கையாளர் பில்லின் மேல தனிக் கட்டணமா சேர்க்காம, உங்க வியாபார வகைக்குரிய விற்றுமுதல் அடிப்படையில கணக்கிடற வணிகச் செலவா தான் CB POS இந்த SSCL-ஐக் கருதுது. அதனால லாபம் & நஷ்ட அறிக்கை வருமானத்துல இருந்தும் அடக்கவிலையில இருந்தும் SSCL செலவை நேரடியா கழிச்சு, உங்க கையில நிஜமா நிக்கும் மொத்த லாபத்தையே காட்டும்.

## 12.4 நேர்த்தியான ஏற்றுமதி & மின்னஞ்சல் அறிக்கை உரையாடல்

கணக்காளர், பங்குதாரர், அல்லது வங்கி மேனேஜர்கிட்ட கணக்குகளைப் பகிர பத்து நிமிஷம் தேவையில்ல, பத்து நொடி போதும். ஒவ்வொரு அறிக்கையில இருந்தும் மூன்று சுத்தமான வழிகள் இருக்கு:

## ஒரே மாதிரியான Corporate Navy PDF

கடைப் பேர், தேதி ஃபில்டர், KPI சுருக்கம், அடர் நீல அட்டவணைத் தலைப்பு, வலது பக்கம் சீராக்கிய ரூபாய் எண்கள், தெளிவான HarfBuzz Noto Sans எழுத்துருக்கள் கொண்ட A4 PDF-ஐ பிரிண்ட்/சேவ் பண்ணும். சிங்களம், தமிழ் பொருள் பேர்கள் எவ்வளவு ஜூம் பண்ணாலும் கூர்மையா இருக்கும் — மங்கலான ஸ்கிரீன்ஷாட் மாதிரி இருக்காது.

## கணக்காளர் Excel ( .xlsx ) & நேரடி பிரிண்ட்

Excel கோப்புல எண்கள் உரையா இல்லாம நிஜமான எண்களாவே சேமிக்கப்படும். அதனால உங்க கணக்காளர் எதையும் சுத்தம் பண்ணாம உடனே கூட்டு, pivot, filter போடலாம். சிங்களம், தமிழ் எழுத்துகளுக்கு ஏற்ப நெடுவரிசை அகலம் தானா மாறும்; மின்வெட்டு வந்தாலும் பாதி எழுதிய கோப்பு கெட்டுப் போகாத மாதிரி பாதுகாப்பா சேமிக்கப்படும்.

## மின்னஞ்சல்ல அறிக்கை அனுப்புறது

எந்த அறிக்கையிலயும் மின்னஞ்சல் பட்டனை அழுத்தினா புது வடிவமைப்பான அறிக்கையை ஈமெயில் அனுப்பு திரை திறக்கும். மேல இருக்கிற பட்டை உங்க SMTP மெயில் சர்வர் தயாரா இருக்கானு உடனே காட்டும். ஒன்று அல்லது கமா போட்டுப் பிரிச்ச பல மின்னஞ்சல் முகவரிகளைப் போட்டு, PDF , Excel , அல்லது ரெண்டும் தேர்வு பண்ணுங்க. தானா தயாரான தலைப்பு மற்றும் KPI சுருக்கத்தைப் பார்த்துட்டு Ctrl + Enter அழுத்துங்க (இல்லன்னா ஈமெயில் அனுப்பு கிளிக் பண்ணுங்க). இது பின்னணியில நடக்குறதால கவுன்டர் வேலை நிற்காது. நெட் கட் ஆனாலோ பாஸ்வேர்ட் தப்பா இருந்தாலோ உரையாடல் மூடாது; டைப் பண்ணதை மறுபடி டைப் பண்ணாம சரி பண்ணி ஒரே கிளிக்ல திரும்ப அனுப்பலாம்.

தினசரி ஆட்டோ-அறிக்கை வசதி: அமைப்புகள் → கடை தகவல் → மின்னஞ்சல் ல Gmail SMTP-ஐ ஒருமுறை அமைச்சு தினசரி ஆட்டோ-அறிக்கையை ஆன் பண்ணுங்க (உதாரணம்: இரவு 21:00 மணிக்கு). நீங்க கடையில இல்லாத நேரத்திலயும் தினசரி விற்பனை சுருக்கம் ஒவ்வொரு நாளும் தானா உங்க மின்னஞ்சலுக்கு வந்துடும்.

இதோட தொடர்பு: விற்பனை & ஷிப்ட்கள் → GRN & AVCO அடக்கவிலை → எல்லா 23 அறிக்கைகளும் → PDF / Excel / பிரிண்ட் → மின்னஞ்சல் & தினசரி ஆட்டோ-அறிக்கை.', 'published', '111', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-users-and-roles-ta', 'manual-users-and-roles', 'ta', (SELECT id FROM docs_categories WHERE slug='administration'), 'users-and-roles', 'பயனர்கள், ரோல்கள், மேலாளர் அங்கீகாரம் & தணிக்கைப் பதிவுகள்', 'ஒரே “Admin” கணக்கை எல்லாரும் சேர்ந்து பயன்படுத்துறதால ரெண்டு பிரச்சினை வரும்: தெரியாம விலையை மாத்தலாம் அல்லது லாபத்தைப் பார்க்கலாம்; எதாவது தப்பு நடந்தா யாரு பண்ணாங்கன்னு கண்டுபிடி', 'ஒரே “Admin” கணக்கை எல்லாரும் சேர்ந்து பயன்படுத்துறதால ரெண்டு பிரச்சினை வரும்: தெரியாம விலையை மாத்தலாம் அல்லது லாபத்தைப் பார்க்கலாம்; எதாவது தப்பு நடந்தா யாரு பண்ணாங்கன்னு கண்டுபிடிக்க முடியாது. மேலாண்மை → பயனர்கள் & ரோல்கள் ல ஒவ்வொரு பணியாளருக்கும் தனி PIN லாக்இன், பொருத்தமான அனுமதிகள், தெளிவான பொறுப்புணர்வைக் கொடுக்கலாம்.

## 13.1 பணியாளர் கணக்குகள், இயல்பான ரோல்கள் & அனுமதிகள்

ஒவ்வொரு உரிமையாளர், சூப்பர்வைசர், கேஷியருக்கும் தனி கணக்கு உருவாக்குங்க. ஒரு பணியாளர் வேலையை விட்டுப் போனா, அந்தக் கணக்கை நீக்காம செயலற்றதாக்குங்க (Deactivate) — அப்பதான் அவங்க போட்ட பழைய ரசீது, ஷிப்ட் முடிவு, சரக்குப் பதிவுகள் எல்லாம் தணிக்கைக்காகப் பாதுகாப்பா இருக்கும்.

CB POS பாதுகாப்பு விதிகளைத் தானாகவே கடைப்பிடிக்கும். ஆக்டிவா இருக்கிற ஒவ்வொரு பயனருக்கும் தனித்துவமான PIN கட்டாயம் — அதனால ஒரு PIN எப்பவும் ஒரே நபரைத்தான் குறிக்கும். பழைய பணியாளரைத் திரும்ப ஆக்டிவ் ஆக்கும்போது புது PIN கேட்கும். தெரியாம நீங்களே லாக்அவுட் ஆகிறதைத் தடுக்க, கடைசி ஆக்டிவ் Admin கணக்கை நீக்கவோ ரோல் குறைக்கவோ விடாது. யாரும் தங்களோட சொந்த ரோலை மாத்தவோ, தங்களுக்கு இல்லாத அனுமதியை அடுத்தவங்களுக்குக் கொடுக்கவோ முடியாது.

## ரோல் ஒப்பீட்டு அட்டவணை

கீழ இருக்கிற மூன்று இயல்பான ரோல்களோட தொடங்குங்க; கடை வளரும்போது ரோல் மேலாண்மையில புது ரோல்களையும் (உதா: Storekeeper , Accountant ) உருவாக்கிக்கலாம்.

செயல்பாட்டுப் பிரிவு / Admin / Manager / Cashier

விற்பனை, ஸ்கேன், நிறுத்து & மீட்டெடு / உண்டு / உண்டு / உண்டு

சொந்த ஷிப்ட் திற, பணம் உள்ளே/வெளியே, மூடு / உண்டு / உண்டு / உண்டு

பில் ரத்து, ரீஃபண்ட் & விலை மாற்றம் / உண்டு / உண்டு (PIN அனுமதி) / மேலாளர் PIN தேவை

பழைய ஷிப்ட்டைக் கட்டாயமாக முடிக்க (> 24 மணி) / உண்டு / உண்டு / இல்லை

சரக்கு, PO, GRN & சரக்கு எண்ணிக்கை / முழு அணுகல் / செயல்பாட்டு அணுகல் / பார்ப்பதற்கு மட்டும் (ஆன் செய்தா)

உத்தரவாதக் கோரிக்கை & சப்ளையர் RMA / முழு அணுகல் / முழு அணுகல் / கவுன்டர்ல F9 சரிபார்ப்பு

விற்பனை & சரக்கு அறிக்கைகள் / உண்டு / உண்டு / இயல்புநிலையா தடை

லாபம் & நஷ்ட, கோரிக்கை செலவு அறிக்கைகள் / உண்டு / விருப்பப்படி (அனுமதி) / இல்லை

அமைப்புகள், பேக்அப், பயனர்கள் & ரோல்கள் / முழுக் கட்டுப்பாடு / இல்லை (அனுமதி கொடுத்தா தவிர) / இல்லை

## 13.2 வரிசையை நிறுத்தாம மேலாளர் அங்கீகாரம் (Manager Override)

சாயந்திரம் 6:30 மணிக்குக் கடையில நல்ல கூட்டம். ஒரு கேஷியர் தெரியாம பால் டின்ன ரெண்டு தடவை ஸ்கேன் பண்ணிட்டாரு, இல்லன்னா வரம்பை விடக் கூடுதலா தள்ளுபடி கொடுக்கணும். அப்போ லாக்அவுட் பண்ணி, மேனேஜரா லாக்இன் பண்ணி, திரும்ப மாறத் தேவையில்லை. CB POS உடனே மேலாளர் அங்கீகாரம் சின்னப் பெட்டியை வண்டியின் மேலேயே திறக்கும்.

மேனேஜர் பக்கத்துல வந்து தங்களோட தனி PIN-ஐப் போட்டா, அந்த வேலை உடனே நடக்கும். கேஷியர் லாக்அவுட் ஆக மாட்டாரு, வரிசை வேகமா நகரும். அந்தச் செயலைக் கேட்ட கேஷியர் பேரையும், அனுமதி கொடுத்த மேனேஜர் பேரையும் ரெண்டு பேரையும் CB POS பதிவு பண்ணும்.

## 13.3 தவறான PIN பூட்டு, செயலற்ற பூட்டு & தணிக்கைப் பதிவு

## லாக்இன் பூட்டும் செயலற்ற ஆட்டோ-பூட்டும்

அமைப்புகள் → சிஸ்டம் → பாதுகாப்பு ல அதிகபட்ச தவறான PIN முயற்சிகளை (இயல்பு: 5 முறை , வரம்பு 3–20) மற்றும் தற்காலிகப் பூட்டு நேரத்தை (இயல்பு: 300 விநாடி , வரம்பு 30–3600) அமைக்கலாம். யாரும் குருட்டுத்தனமா PIN-ஐ ஊகிச்சுக் கண்டுபிடிக்க முடியாது.

பகிரப்பட்ட கவுன்டர்களுக்கு செயலற்ற போது திரையைப் பூட்டு (1–60 நிமி) ஆன் பண்ணுங்க. கேஷியர் ஸ்டோர் ரூமுக்குப் போனா, திறந்திருக்கிற பில்ல ஒரு பொருள்கூடப் போகாம திரை பாதுகாப்பா பூட்டிக்கும்.

## மாத்த முடியாத AuditLog பதிவு

ஒவ்வொரு முக்கியமான நிகழ்வும் உள்ளூர் AuditLog ல நேரத்தோட, யாரு பண்ணாங்க, அனுமதி கொடுத்த மேனேஜர் யாரு, காரணம், முன்னாடி/பின்னாடி விவரங்களோட நிரந்தரமா சேமிக்கப்படும்:

- பில் ரத்து, முழு/பகுதி ரீஃபண்ட், கைமுறை விலை மாற்றங்கள்

- வரி விகிதம், அமைப்புகள், அம்சங்கள், பயனர் ரோல் மாற்றங்கள்

- சரக்கு சரிசெய்தல், GRN திருப்பம், சீரியல் எண் திருத்தங்கள்

- உத்தரவாதக் கோரிக்கை தீர்வுகள், சப்ளையர் RMA அனுப்பல்கள்

- ஷிப்ட் கட்டாய முடிவு, பேக்அப், டேட்டாபேஸ் ரீஸ்டோர்

ரெண்டு Admin PIN-களைப் பாதுகாப்பா ஆஃப்லைன்ல வச்சுக்கோங்க: கடைசி ஆக்டிவ் Admin கணக்கத் தெரியாம நீக்க விடாம CB POS பாதுகாக்கும். ஆனா ஒரே ஒரு Admin மட்டுமிருந்து PIN மறந்துட்டா, மீட்டெடுக்க இன்னொரு Admin கணக்குத் தேவைப்படும். நம்பிக்கையான ரெண்டாவது Admin (துணைவர் அல்லது பங்குதாரர்) ஒருத்தரை நியமிச்சு, ரெண்டு PIN-களையும் பூட்டிய பெட்டகத்துல எழுதி வைங்க.

இதோட தொடர்பு: பயனர்கள் & ரோல்கள் → தனி PIN லாக்இன் & செயலற்ற பூட்டு → மேலாளர் அங்கீகாரம் → நிரந்தர AuditLog → ரத்து, தள்ளுபடி & ஷிப்ட் வித்தியாச அறிக்கைகள்.', 'published', '112', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-settings-ta', 'manual-settings', 'ta', (SELECT id FROM docs_categories WHERE slug='hardware'), 'settings', 'அமைப்புகள் A–Z: 11 பக்கங்களோட முழு விளக்கம்', 'குழப்பமான டிக் பெட்டிகளை ஒரே சன்னல்ல திணிக்காம, CB POS எல்லா அமைப்புகளையும் 11 சுத்தமான சைட்பார் பக்கங்களா பிரிச்சு வச்சிருக்கு. முதல் ஏழு பக்கங்கள்ல சேமிக்காத மாற்றங்களைக் கண்காணி', 'குழப்பமான டிக் பெட்டிகளை ஒரே சன்னல்ல திணிக்காம, CB POS எல்லா அமைப்புகளையும் 11 சுத்தமான சைட்பார் பக்கங்களா பிரிச்சு வச்சிருக்கு. முதல் ஏழு பக்கங்கள்ல சேமிக்காத மாற்றங்களைக் கண்காணிச்சு ஒரே தடவை எல்லா மாற்றங்களையும் சேமியுங்க அழுத்தலாம். கடைசி நாலு கருவிப் பக்கங்கள் வேகத்துக்காகத் தேவைப்படும்போது லோட் ஆகி, மாற்றங்களை உடனே சேமிக்கும்.

## 14.1 எல்லா 11 அமைப்புகள் பக்கங்களோட சுருக்க அட்டவணை

# / சைட்பார் பக்கம் / தாவல்கள் / அமைப்பு / இங்கே என்ன இருக்கும்? / சேமிக்கும் விதம்

1 / கடை தகவல் / வியாபாரம் · வங்கி · மின்னஞ்சல் · தோற்றம் / கடைப் பேர், முகவரி, VAT/TIN, நாணயம் ( Rs. ), வங்கி விவரம், Gmail SMTP, தினசரி ஆட்டோ-அறிக்கை, எழுத்து அளவு, தீம், மொழி. / Save All

2 / விற்பனை & வரி / விற்பனை · வரி / தேடல் முறை, அதிகபட்ச தள்ளுபடி, லாயல்டி விதிகள், கடன் வரம்பு, VAT & SSCL விகிதங்கள், SSCL விற்றுமுதல் வகை, வரி விலக்கு. / Save All

3 / ஆவணங்கள் / எண்ணிடுதல் / தனி டெர்மினல் ஐடி (நெட்வொர்க்கோட இணைஞ்சிருக்கும்), வருடாந்திர/மாதாந்திர/ஒருபோதும் இல்லை மீட்டமைப்பு, விற்பனை/கொள்முதல்/திருப்ப எண் வடிவங்கள். / Save All

4 / ஹார்ட்வேர் / பிரிண்டர்கள் · வெட்டுதல் & லாச்சி · எடைபோடும் இயந்திரம் / Spooler / Network IP / நேரடி USB பிரிண்டர், 58mm/80mm அகலம், கட்டர், காசு லாச்சி பின், எடை இயந்திர முன்னொட்டு, டெஸ்ட் பட்டன்கள். / Save All

5 / ரசீது / உள்ளடக்கம் · காட்சி + நேரலை முன்னோட்டம் / லோகோ, தலைப்பு/அடிக்குறிப்பு, பார்கோட், WhatsApp/வெப்சைட் QR, உத்தரவாத அட்டை முறை, சிங்களம்/தமிழ் எழுத்துரு தேர்வு. / Save All

6 / சிஸ்டம் / பாதுகாப்பு · POS நடத்தை · அம்சங்கள் · பேக்அப் · புதுப்பிப்புகள் / செயலற்ற பூட்டு, லாக்இன் பூட்டு, ரத்து காரணம், உடனடி ஸ்கேன், நெகடிவ் சரக்கு, ஆட்டோ-பார்கோட், மூடும்போது பேக்அப், புதுப்பிப்பு சரிபார்ப்பு. / Save All

7 / நெட்வொர்க் / மோட் · சர்வர் · மைக்ரேஷன் · LAN சிங்க் / தனியா SQLite, PostgreSQL சர்வர் (போர்ட் 5432 ), ஒருமுறை டேட்டா மாற்றம், பல டெர்மினல் LAN சிங்க் (போர்ட் 5555 ). / Save All

8 / கட்டண முறைகள் / கட்டண முறை கார்டுகள் / காசு, கார்டு, கடன், QR, காசோலை, வங்கிப் பரிமாற்றம், தனிப்பயன் கட்டணங்கள் — குறுக்குவழிகள், லாச்சி திறப்பு, வரலாறு பாதுகாக்கும் நீக்கம். / ஆட்டோ-சேவ்

9 / தரவு பாதுகாப்பு / பேக்அப் · ரீஸ்டோர் · பராமரிப்பு · தரவு ஏற்றுமதி / என்க்ரிப்ட் செய்த பேக்அப் பாஸ்வேர்ட், கைமுறை பேக்அப், சரிபார்த்து ரீஸ்டோர், VACUUM, ஒருமைப்பாடு சரிபார்ப்பு, Excel/CSV ஏற்றுமதி. / ஆட்டோ-சேவ்

10 / நிர்வாக கருவிகள் / டேட்டாபேஸ் · பிழை பதிவுகள் · வன்பொருள் / பதிப்பு & புதுப்பிப்பு சோதனை, டேட்டாபேஸ் பாதை/வரிசை எண்ணிக்கை/சரிபார்ப்பு, உள்ளூர் பிழைப் பதிவுகள், ஆழமான ஹார்ட்வேர் சோதனை. / ஆட்டோ-சேவ்

11 / அம்சங்கள் / அம்ச டாகிள் கார்டுகள் / 9 விருப்ப மாட்யூல்களுக்கும் உடனடி சுவிட்ச். சிங்க் ஆன டெர்மினல்களில் பாதுகாப்புக்காக படிக்க-மட்டும் (read-only) நிலையா இருக்கும். / ஆட்டோ-சேவ்

கீழ இருக்கிற பட்டியில எந்தெந்தப் பக்கங்கள்ல சேமிக்காத மாற்றம் இருக்குனு சின்ன வரியில காட்டும். மொழி, தீம், எழுத்து அளவு, டேட்டாபேஸ் மோட் மாதிரி முழுச் சன்னலையும் பாதிக்கிற மாற்றங்களுக்கு இப்போவே மறுபடியும் தொடங்கு / அடுத்த முறை திறக்கும்போது ன்னு கேட்கும் (பில் நடக்கும்போது கட்டாயமா மூடாது).

## 14.2 கடை தகவல், ஆவணங்கள், சிஸ்டம் & கட்டண முறைகள் (பக்கங்கள் 1, 3, 6 & 8)

கடையோட அடையாளம், எண்ணிடும் ஒழுங்கு, கவுன்டர் பாதுகாப்பு, கட்டண வகைகள் ஆகியவை இந்த நாலு பக்கங்கள்ல இருக்கும்.

## பக்கம் 1 · கடை தகவல்

- வியாபாரம்: கடையின் பேர், முகவரி, போன், VAT எண், நிறுவன வரி எண், நாணய சின்னம் (இயல்பு Rs. ). நாணயத்தை மாத்தினா விற்பனை & வரி பக்கத்துலயும் உடனே மாறும்.

- வங்கி: மொத்த விற்பனை இன்வாய்ஸ் மற்றும் மேற்கோள்களில் அச்சாகும் வங்கிப் பேர், கணக்கு எண், கிளை.

- மின்னஞ்சல்: ஒரே கிளிக் Gmail உபயோகிக்கவும் அமைப்பு ( smtp.gmail.com , போர்ட் 587 ), படிப்படியான வழிகாட்டி, SMTP விவரங்கள், தினசரி ஆட்டோ-அறிக்கை நேரம் & பெறுநர் மின்னஞ்சல்.

- தோற்றம்: எழுத்து அளவு (8–24 pt), Ceylon Night (இருள்) / Ceylon Day (வெளிச்சம்) தீம், மொழி — English, සිංහල, தமிழ்.

## பக்கம் 3 · ஆவணங்கள்

- டெர்மினல் ஐடி: இந்தக் கவுன்டருக்கான தனி குறியீடு (உதா: TERM-01 ). நெட்வொர்க் பக்கத்தோட தானா இணைஞ்சிருக்கும்; ஒரு பக்கம் மாத்தினா மற்ற பக்கம் அழியாது.

- மீட்டமைக்கும் காலம்: எண்ணிடுதல் வருடாந்திரம் , மாதாந்திரம் , அல்லது ஒருபோதும் இல்ல னு தேர்வு செய்யலாம்.

- எண் வடிவங்கள்: விற்பனை ( INV-{Y}-{seq:05d} ), கொள்முதல் ( GRN-{Y}-{seq:05d} ), திருப்பம் ( CN-{Y}-{seq:05d} ) வடிவங்கள் டைப் பண்ணும்போதே முன்னோட்டம் காட்டும்; தவறான வடிவத்தைச் சேமிக்க விடாது. LAN சிங்க்ல ஒரே எண் ரெண்டு தடவை வராம டெர்மினல் ஐடி தானா முன்னாடி சேரும்.

## பக்கம் 6 · சிஸ்டம்

பரபரப்பான கவுன்டர் நடத்தைக்கான அஞ்சு தெளிவான தாவல்கள்:

- பாதுகாப்பு: செயலற்ற திரைப் பூட்டு (1–60 நிமி), ரத்து காரணம் கட்டாயம், அதிகபட்ச தவறான லாக்இன் (3–20), பூட்டு நேரம் (30–3600 விநாடி).

- POS நடத்தை: Quick Pay ( F12 ), விற்பனைக்குப் பின் ரசீது ஆப்ஷன்கள், பார்கோட் பொருந்தினா ஆட்டோ தேர்வு, உடனடி ஸ்கேன் (அளவு 1 உடனே சேரும்), சத்தங்கள்.

- அம்சங்கள் (சரக்கு): நெகடிவ் சரக்கு அனுமதி, புதுப் பொருட்களுக்கு ஆட்டோ பார்கோட், அடிப்படை உத்தரவாத சுவிட்ச்.

- பேக்அப்: மூடும்போது ஆட்டோ-பேக்அப், வச்சிக்க வேண்டிய காப்புப்பிரதி எண்ணிக்கை (1–50), தனி பேக்அப் ஃபோல்டர்.

- புதுப்பிப்புகள்: தொடங்கும் போது ஆட்டோ புதுப்பிப்புச் சரிபார்ப்பு (சின்ன பதிப்புக் கோப்பு மட்டும்; கடைத் தரவு எதுவும் போகாது) + கைமுறை அப்டேட் இருக்கானு பாரு பட்டன்.

## பக்கம் 8 · கட்டண முறைகள்

செக்அவுட்ல கேஷியர் பார்க்கிற எல்லா கட்டண பட்டன்களையும் நிர்வகிக்கலாம் — காசு , கார்டு , கடன் , QR , காசோலை , வங்கிப் பரிமாற்றம் , அல்லது தனிப்பயன் வாலட்கள்.

ஒவ்வொரு கார்டுலயும் ஆக்டிவ் நிலை, பேர், கீபோர்டு குறுக்குவழி (பழைய POS குறுக்குவழியோட மோதுனா எச்சரிக்கும்), இந்தக் கட்டணத்துக்குக் காசு லாச்சி திறக்கணுமான்னு அமைக்கலாம். ஒரு கட்டண முறை நிஜ விற்பனையில பயன்படுத்திய பின்னாடி, பழைய அறிக்கைகளைப் பாதுகாக்க அதை செயலற்றதாக்க மட்டுமே முடியும் — நீக்க முடியாது.

## 14.3 பக்கம் 2 · விற்பனை & வரி

தேடல் முறை, கேஷியர் அதிகபட்ச தள்ளுபடி, லாயல்டி புள்ளிகள் விகிதம், இயல்பு கடன் வரம்போட சேர்த்து இலங்கை வரி விதிகளையும் இங்கே அமைக்கலாம். உங்க கடை VAT பதிவு செய்திருந்தா, அதை ஆன் பண்ணி சட்டப்பூர்வ விகிதத்தைப் போடுங்க (இயல்பு: 18% ). வரி விலக்குப் பொருட்களையும் விக்கிறீங்கன்னா பொருள் மட்டத்தில் வரி விலக்கு ஆன் பண்ணுங்க .

உங்க கடை SSCL வரம்பைத் தாண்டியிருந்தா, வியாபாரம் SSCL பதிவு செய்யப்பட்டது டிக் பண்ணி உங்க வியாபார வகையைத் தேர்ந்தெடுங்க: சில்லறை / மொத்த விற்பனை (50%) , சுய உற்பத்தி பொருட்களை விற்கும் உற்பத்தியாளர் (85%) , உள்ளூர் உற்பத்தியாளரின் பதிவுசெய்யப்பட்ட விநியோகஸ்தர் (25%) , அல்லது தனிப்பயன் (Custom) (இயல்பு விகிதம் 2.5% ). ஞாபகம் வச்சுக்கோங்க: வாடிக்கையாளர் பில்லுல கூடுதலா சேர்க்காம, லாபம் & நஷ்ட மற்றும் வரி அறிக்கைகள்ல வணிகச் செலவா தான் CB POS SSCL-ஐக் கணக்கிடும்.

## 14.4 பக்கம் 5 · ரசீது வடிவமைப்பாளர் (நேரலை முன்னோட்டம்)

வாடிக்கையாளர்கள் பெருமையா வச்சிக்கிற மாதிரி ரசீது வடிவமைங்க — நீங்க மாத்தற ஒவ்வொரு சின்ன மாற்றமும் வலது பக்கம் இருக்கிற 58mm அல்லது 80mm நேரலை முன்னோட்டத்துல உடனே தெரியும். சுத்தமான கருப்பு வெள்ளை கடை லோகோ, தலைப்பு/அடிக்குறிப்பு வரவேற்புச் செய்தி, ஒரே மாதிரி பொருள் இணைப்பு, இன்வாய்ஸ் பார்கோட், VAT/SSCL விவரம், WhatsApp/வெப்சைட் QR கோட், உத்தரவாத அட்டை பிரிண்ட் விதம் (முடக்கப்பட்டது / பணம் செலுத்திய பின் கேளுங்கள் / எப்பொழுதும் அச்சிடுக) எல்லாம் இங்கிருந்தே அமைக்கலாம்.

சிங்களம் மற்றும் தமிழ் எழுத்துகள் ஆங்கிலத்தை விட இயல்பா உயரமாவும் அகலமாவும் இருக்கும். அதனால CB POS தனி ரசீது எழுத்துருக்களைத் தருது: தெளிவானது (Noto Sans) — 58mm, 80mm ரோல்ல சமநிலையான தெளிவுக்கு; நெருக்கமானது (Yaldevi) — ஒரு வரியில 26% வரை கூடுதல் சிங்கள உரை பிடிக்க; மற்றும் Windows Nirmala UI (அது இருக்கிற Windows பிசில மட்டும் தெரியும்).

## 14.5 பக்கம் 4 · ஹார்ட்வேர் (பிரிண்டர், லாச்சி & எடை இயந்திரம்)

உங்க கவுன்டருக்குப் பொருத்தமான வழியில தெர்மல் பிரிண்டரை இணைங்க: Windows பிரிண்டர் (டிரைவரோட ரொம்ப சுலபம்), நெட்வொர்க் பிரிண்டர் (IP முகவரி) , அல்லது நேரடி USB . VAT வரி விலைப்பட்டியல்களுக்கும் அறிக்கைகளுக்கும் தனி A4 பிரிண்டர் தேர்வு பண்ணுங்க. 80mm அல்லது 58mm அகலம், ஆட்டோ-பிரிண்ட், காபிகள் (1–5) அமைச்சுட்டு, CB POS திறந்த பிறகு USB கேபிள் போட்டீங்கன்னா பிரிண்டர் லிஸ்ட்டை ரீஃப்ரெஷ் பண்ணுங்க அழுத்துங்க.

வெட்டுதல் & லாச்சி தாவல்ல பாதி/முழு ஆட்டோ-வெட்டு, கூடுதல் வெறும் வரிகள், காசு பணத்துக்கு மட்டும் லாச்சி திறப்பு, லாச்சி பின் ( Pin 2 அல்லது Pin 5 ) அமைக்கலாம். எடைபோடும் இயந்திரம் தாவல்ல 2 இலக்க பார்கோட் முன்னொட்டு மற்றும் தசம இடங்களைப் போட்டா, எடை ஸ்டிக்கர்கள் துல்லியமான கிராம், விலையோட வண்டிக்கு வரும். கடையைத் திறக்கும் முன்னாடி டெஸ்ட் பிரிண்ட் மற்றும் லாச்சியைத் திற அழுத்திச் சரிபாருங்க.

## 14.6 பக்கம் 7 · நெட்வொர்க் (தனியா, LAN சிங்க் & PostgreSQL)

கடை வளரும்போது டேட்டாபேஸும் அதோட சேர்ந்து வளரும். முதல்ல தனியா (உள்ளூர் SQLite கோப்பு, சர்வர் தேவையில்லை) தொடங்குங்க. ரெண்டாவது/மூணாவது கவுன்டர் வைக்கும்போது LAN சிங்க் தாவல்ல உங்க மெயின் பிசியை போர்ட் 5555 ல மெயின் பிசி (Hub) ஆக்கி, மற்ற கவுன்டர்களை ஒரே ஷேர் பண்ண சீக்ரெட் மற்றும் தனி டெர்மினல் ஐடியோட இணைங்க. IT ஆதரவோட பெரிய சூப்பர் மார்க்கெட்கள் PostgreSQL நெட்வொர்க் மோட் (போர்ட் 5432 )க்கு மாறி, மைக்ரேஷன் தாவல் வழியா பழைய டேட்டாவை ஒரே முறை பாதுகாப்பா அப்லோட் பண்ணலாம்.

## 14.7 பக்கம் 9 · தரவு பாதுகாப்பு (பேக்அப், ரீஸ்டோர் & ஏற்றுமதி)

பல வருஷ வியாபாரப் பதிவுகளைப் பாதுகாக்க நாலு முக்கிய தாவல்கள்: பேக்அப் (எடுத்து, க்ளீன் பண்ணி, நீக்கி, என்க்ரிப்ட் பாஸ்வேர்ட் அமைக்க), ரீஸ்டோர் (ரீஸ்டோர் முன்னாடி தானா பாதுகாப்பு ஸ்நேப்ஷாட் எடுத்து, கோப்பு மற்றும் பாஸ்வேர்டைச் சரிபார்த்து ரீஸ்டோர் பண்ண), பராமரிப்பு (டேட்டாபேஸ் அளவு, SQLite VACUUM வேகப்படுத்தல், ஒருமைப்பாடு சரிபார்ப்பு), மற்றும் தரவு ஏற்றுமதி (பொருட்கள், வாடிக்கையாளர்கள், விற்பனையை Excel .xlsx அல்லது CSV-ஆ சேமிக்க).

## 14.8 பக்கம் 11 · அம்சங்கள் & முதல் முறை தொடங்கும்போது உள்ள 8 கடை வகைகள்

உங்க கடைக்கு இன்னைக்கு நிஜமாத் தேவையான அம்சங்களை மட்டும் ஆன் பண்ணித் திரையைச் சுத்தமா வச்சுக்கோங்க. 9 அம்ச கார்டுகளும் மாத்தின உடனே சேமிக்கப்படும்: உத்தரவாதம் மற்றும் பழுதுபார்த்தல் , வாடிக்கையாளர் கடன் புத்தகம் , வரிசை எண் / IMEI கண்காணிப்பு , காசோலைக் கொடுப்பனவுகள் , மின்வெட்டு தானியங்கி சேமிப்பு , விலைப் பலகை (தினசரி விலைகள்) , கொள்முதல் அலகு மாற்றம் , தொகுதிகள் மற்றும் லாட் கண்காணிப்பு , காலாவதி தேதி கண்காணிப்பு . LAN சிங்க் டெர்மினல்கள்ல இது படிக்க-மட்டும் (read-only) நிலையா தெரியும் — மெயின் பிசியில இருந்துதான் அம்சங்களைக் கட்டுப்படுத்தலாம்.

## முதல் முறை தொடங்கும்போது உள்ள 8 கடை வகைகள்

முதல் தடவை திறக்கும்போது உங்க கடை வகையைத் தேர்ந்தெடுத்த உடனே பொருத்தமான அலகுகள், மும்மொழி வகைகள், அம்சங்கள் தானா அமைஞ்சிடும் — பின்னாடி எப்ப வேணும்னாலும் மாத்திக்கலாம்:

கடை வகை / ஆரம்ப அலகுகள் / இயல்பாக ஆன் ஆகும் முக்கிய அம்சங்கள்

மளிகைக் கடை / pcs , kg , g , pk / தொகுதிகள், எடை இயந்திரம், விலைப் பலகை, கடன் புத்தகம், அலகு மாற்றம், மின்வெட்டு தானியங்கி சேமிப்பு

மருந்தகம் / pcs , tab , cap , btl / காலாவதி தேதிகள், தொகுதிகள், கடன் புத்தகம், காசோலைகள், அலகு மாற்றம், மின்வெட்டு தானியங்கி சேமிப்பு

வன்பொருள் / pcs , ft , m , kg , roll / எடை இயந்திரம், விலைப் பலகை, கடன் புத்தகம், காசோலைகள், மேற்கோள்கள், அலகு மாற்றம், மின்வெட்டு தானியங்கி சேமிப்பு

தொலைபேசி மற்றும் மின்னணுவியல் / pcs / உத்தரவாதம், சீரியல்/IMEI கண்காணிப்பு, கடன் புத்தகம், காசோலைகள், மேற்கோள்கள், மின்வெட்டு தானியங்கி சேமிப்பு

ஆடைகள் / pcs / வகைகள் (ஆண்கள், பெண்கள், குழந்தைகள், அணிகலன்கள்), மின்வெட்டு தானியங்கி சேமிப்பு

புத்தகக் கடை / pcs / கடன் புத்தகம், காசோலைகள், மேற்கோள்கள், மின்வெட்டு தானியங்கி சேமிப்பு

பேக்கரி / pcs , kg / காலாவதி தேதிகள், எடை இயந்திரம், விலைப் பலகை, மேற்கோள்கள், மின்வெட்டு தானியங்கி சேமிப்பு

பிற / pcs / மின்வெட்டு தானியங்கி சேமிப்பு மட்டும் ஆன் ஆன சுத்தமான ஆரம்பம்

## 14.9 பக்கம் 10 · நிர்வாக கருவிகள் (சிக்கல் தீர்வு & உள்ளூர் பதிவுகள்)

கணினியில எதாவது வித்தியாசமா தெரிஞ்சா, மறைஞ்சிருக்கிற சிஸ்டம் ஃபோல்டர்களைத் தேடாம நிர்வாக கருவிகள் ல ஆஃப்லைன்லயே பாதுகாப்பா சரிபார்க்கலாம். மேல CB POS பதிப்பும் கைமுறை அப்டேட் இருக்கானு பாரு பட்டனும் இருக்கும் (தொடங்கும் போது ஆட்டோ சரிபார்ப்பு சிஸ்டம் → புதுப்பிப்புகள் ல இருக்கும்). மூணு தாவல்கள் தினசரிப் பிரச்சினைகளைக் கவனிக்கும்:

- டேட்டாபேஸ்: டேட்டாபேஸ் பாதை, SQLite பதிப்பு, டேபிள் வரிசை எண்ணிக்கையைப் பார்த்து, திரை உறையாம பின்னணியில PRAGMA integrity_check ஓட விடலாம்.

- பிழை பதிவுகள்: உள்ளூர் ஆப் பிழைப் பதிவுகளைத் தேட, ஃபில்டர் பண்ண, ஏற்றுமதி செய்ய, அல்லது அழிக்கலாம். இந்தப் பதிவுகள் உங்க பிசிலயே இருக்கும் — CB POS எங்கேயும் அப்லோட் பண்ணாது.

- வன்பொருள்: ஒரே இடத்துல இருந்து ரசீது பிரிண்டர் மற்றும் காசு லாச்சிக்கு ஆழமான சோதனைகளை ஓட விடலாம்.

வியாபாரத் தணிக்கை வரலாற்றுக்கு (ரத்து, பண நகர்வு, சரக்கு மாற்றம், ஷிப்ட் வித்தியாசம்) அத்தியாயம் 12-ன் நாலு தணிக்கை அறிக்கைகளையும் அத்தியாயம் 13-ன் நிரந்தர AuditLog -ஐயும் பாருங்க. தினசரி மின்னஞ்சல் அறிக்கை கடை தகவல் → மின்னஞ்சல் ல இருக்கும்.

இதோட தொடர்பு: கடை தகவல் & அம்சங்கள் → விற்பனை & வரி → ஆவணங்கள் (டெர்மினல் ஐடி) → ஹார்ட்வேர் & ரசீது முன்னோட்டம் → சிஸ்டம் & நெட்வொர்க் → கட்டண முறைகள், தரவு பாதுகாப்பு & நிர்வாக கருவிகள்.', 'published', '113', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-network-and-backup-ta', 'manual-network-and-backup', 'ta', (SELECT id FROM docs_categories WHERE slug='backup-restore'), 'network-and-backup', 'கடையை வளர்த்துக்கோங்க: பல டெர்மினல் சிங்க் & நம்பகமான பேக்அப் வழிகாட்டி', 'வளர்ந்து வரும் இலங்கை சில்லறைக் கடைக்கு ரெண்டு முக்கியக் கட்டங்கள் இருக்கு: வாடிக்கையாளர்கள் காத்திருக்காம இருக்க ரெண்டாவது கவுன்டர் திறக்கிறது; மின்வெட்டு, டீ சிந்துதல், அல்லது கண', 'வளர்ந்து வரும் இலங்கை சில்லறைக் கடைக்கு ரெண்டு முக்கியக் கட்டங்கள் இருக்கு: வாடிக்கையாளர்கள் காத்திருக்காம இருக்க ரெண்டாவது கவுன்டர் திறக்கிறது; மின்வெட்டு, டீ சிந்துதல், அல்லது கணினித் திருட்டு நடந்தாலும் தப்பிக்குற மாதிரி ஒரு நிம்மதியான பேக்அப் பழக்கத்தை உருவாக்குறது. ரெண்டுக்குமான சுலபமான வழிகாட்டி இதோ.

## 15.1 எது பொருத்தமானது: தனியா vs LAN சிங்க் vs PostgreSQL

முடிவு அளவுகோல் / தனியா (1 பிசி) / LAN சிங்க் (2–5 கவுன்டர்களுக்குப் பரிந்துரை) / PostgreSQL நெட்வொர்க் மோட்

எந்தக் கடைக்குப் பொருந்தும் / ஒரே கவுன்டர் கடை அல்லது கியோஸ்க் / ஒரே ரவுட்டர் அல்லது சுவிட்ச்ல 2–5 கவுன்டர்கள் / IT ஆதரவோட சூப்பர் மார்க்கெட் அல்லது 5+ கவுன்டர்கள்

டேட்டா எங்கே இருக்கும் / உள்ளூர் SQLite ( cbpos.db ) / ஒவ்வொரு பிசியிலயும் உள்ளூர் SQLite, தானா சிங்க் ஆகும் / ஒரே மைய PostgreSQL சர்வர் (போர்ட் 5432 )

ரவுட்டர் / Wi-Fi கட் ஆனா / பாதிப்பில்லை (100% ஆஃப்லைன்) / விற்பனை நிற்காது. LAN திரும்ப வந்ததும் தானா சிங்க் ஆகும் / சர்வர் கனெக்‌ஷன் திரும்பும் வரை கவுன்டர்கள் காத்திருக்கும்

பொருட்கள் & அம்சங்களை மாத்துறது / முழுத் திருத்தம் / மெயின் பிசி (Hub) ல மாத்தலாம்; மற்ற கவுன்டர்கள் பாதுகாப்புக்காகப் படிக்க மட்டும் / அனுமதியுள்ள எந்த Admin அல்லது Manager பிசியில இருந்தும்

அமைப்பு முயற்சி & போர்ட் / சுழியம் — இயல்பா தயாரா இருக்கும் / சுமார் 5 நிமிஷம் · இயல்பு போர்ட் 5555 + ஷேர் பண்ண சீக்ரெட் / PostgreSQL நிறுவணும் · போர்ட் 5432 + ஒருமுறை மைக்ரேஷன்

## LAN சிங்க் அமைக்குற விதம் (போர்ட் 5555 )

- மெயின் கம்ப்யூட்டர்ல அமைப்புகள் → நெட்வொர்க் → LAN சிங்க் திறங்க. மெயின் பிசி (Hub) தேர்வு பண்ணி, அதோட உள்ளூர் IP அட்ரஸையும் போர்ட்டையும் (இயல்பு 5555 ) குறித்துட்டு, பலமான ஷேர் பண்ண சீக்ரெட் போடுங்க.

- ஒவ்வொரு கூடுதல் கவுன்டர்லயும் டெர்மினல் (மெயினுக்கு கனெக்ட் ஆகும்) தேர்வு பண்ணுங்க. தனி டெர்மினல் ஐடி கொடுத்து (உதா: TILL-2 — 2 முதல் 16 பெரிய எழுத்து, எண், கோடு), IP:5555 போட்டு, அதே ஷேர் பண்ண சீக்ரெட்டைப் பேஸ்ட் பண்ணுங்க.

- சிங்க் கனெக்‌ஷனை டெஸ்ட் பண்ணுங்க கிளிக் பண்ணி, எல்லா மாற்றங்களையும் சேமியுங்க அழுத்தி ரெண்டு கணினியையும் ரீஸ்டார்ட் பண்ணுங்க.

- Windows Firewall கேட்டா, உங்க Private கடை நெட்வொர்க்குல போர்ட் 5555 க்கு அனுமதி கொடுங்க.

- ஒரு கவுன்டர் பிசியை மாத்தினா மெயின் பிசியோட பதிவுசெய்த டெர்மினல்கள் பட்டியல்ல ஐடியை விடுவிக்கவும்… கிளிக் பண்ணுங்க. மெயின் பிசியை மாத்தினா டெர்மினல்ல நம்பின மெயின் பிசியை மறந்திடு அழுத்தி புது Hub-ஓட இணைங்க.

## PostgreSQL-க்கு மாறுற விதம் (போர்ட் 5432 )

- உங்க பிரத்யேக மெயின் சர்வர் பிசியில PostgreSQL நிறுவி, ஒரு காலி டேட்டாபேஸும் லாக்இன் பயனரும் உருவாக்குங்க.

- அமைப்புகள் → நெட்வொர்க் → சர்வர் திறந்து, சர்வர் IP, போர்ட் ( 5432 ), டேட்டாபேஸ் பேர், பயனர் பேர், பாஸ்வேர்ட் போட்டு கனெக்‌ஷனை டெஸ்ட் பண்ணுங்க அழுத்துங்க.

- மைக்ரேஷன் தாவலைத் திறந்து லோக்கல் டேட்டாவை சர்வருக்கு அப்லோட் பண்ணுங்க ஒரு முறை மட்டும் ஓட்டுங்க — பொருட்கள், வாடிக்கையாளர்கள், சரக்கு, விற்பனை வரலாறு எல்லாம் பாதுகாப்பா நகரும்.

- மோட் தாவலை நெட்வொர்க் க்கு மாத்தி, எல்லா மாற்றங்களையும் சேமியுங்க அழுத்தி CB POS-ஐ ரீஸ்டார்ட் பண்ணுங்க. மற்ற எல்லா கவுன்டர்களையும் அதே சர்வர் முகவரிக்குக் கனெக்ட் பண்ணுங்க.

ஒவ்வொரு கவுன்டருக்கும் தனி டெர்மினல் ஐடி வச்சுக்கோங்க: LAN சிங்க் ஆனாலும் PostgreSQL ஆனாலும் ஒவ்வொரு கவுன்டருக்கும் தனி ஐடி (உதா: MAIN , TILL-2 , TILL-3 ) கொடுங்க. ஆவணங்கள் மற்றும் நெட்வொர்க் பக்கங்கள் தானா இணைஞ்சிருக்கிறதுனால, சாதாரண ரசீதும் VAT வரி விலைப்பட்டியல் எண்களும் ஒருபோதும் மோதாது.

## 15.2 என்க்ரிப்ட் செய்த 3-2-1 பேக்அப் வழிகாட்டி

பழைய, நம்பகமான 3-2-1 விதியை க் கடைப்பிடிங்க — உங்க டேட்டாவுக்கு மூணு நகல்கள், ரெண்டு வெவ்வேறு சேமிப்பு சாதனங்கள்ல, அதுல ஒரு நகல் கடைக் கட்டிடத்துக்கு வெளியில. CB POS இதை ரொம்பச் சுலபமாக்குது:

- ஒரே கடை பேக்அப் பாஸ்வேர்ட் அமைக்கவும்: அமைப்புகள் → தரவு பாதுகாப்பு → பேக்அப் ல பலமான, ஞாபகம் வச்சிக்கக்கூடிய ஒரு பாஸ்வேர்ட் போடுங்க. அந்த ஒரே பாஸ்வேர்ட் தான் கைமுறை பேக்அப் , மூடும்போது ஆட்டோ-பேக்அப் , ரீஸ்டோருக்கு முந்தைய பாதுகாப்பு ஸ்நேப்ஷாட் எல்லாத்தையும் என்க்ரிப்ட் பண்ணும். அதை எழுதிப் பூட்டிய பெட்டகத்துல வைங்க — அது இல்லாம CeyByte-ஆல கூட என்க்ரிப்ட் பேக்அப்பைத் திறக்க முடியாது.

- மூடும்போது ஆட்டோ-பேக்அப் ஆன்ல வச்சுக்கோங்க: அமைப்புகள் → சிஸ்டம் → பேக்அப் ல மூடும்போது ஆட்டோவா பேக்அப் பண்ணுங்க டிக் பண்ணி, 14–30 காப்புப்பிரதிகள் வச்சுக்கோங்க. பேக்அப் ஃபோல்டரை Google Drive அல்லது OneDrive ஃபோல்டரா அமைச்சா, ஒவ்வொரு சாயந்திரமும் வெளி நகல் தானா சேமிக்கப்படும்.

- வாராவாரம் பென்-டிரைவ் நகல் வீட்டுக்கு எடுத்துட்டுப் போங்க: ஒவ்வொரு ஞாயிற்றுக்கிழமை இரவும் இப்பவே பேக்அப் எடுங்க அழுத்தி, லேபிள் போட்ட USB டிரைவ்ல காபி பண்ணி வீட்டுல வைங்க — கவுன்டர் பக்கத்துல ஒட்டி வைக்காதீங்க.

- ரீஸ்டோர் முன்னாடி சரிபாருங்க: புது பிசி அமைக்கிறீங்களா? CB POS நிறுவி, அமைப்புகள் → தரவு பாதுகாப்பு → ரீஸ்டோர் ல பேக்அப் கோப்பைத் தேர்ந்தெடுத்து முதல்ல பேக்அப்பை சரிபார் அழுத்தி கோப்பும் பாஸ்வேர்டும் சரியா இருக்கானு உறுதிப்படுத்துங்க. அதுக்கப்புறம் தான் பேக்அப்பை ரீஸ்டோர் பண்ணுங்க அழுத்துங்க. எதையும் மாத்தும் முன்னாடி CB POS இப்ப இருக்கிற டேட்டாவுக்கு ஒரு பாதுகாப்பு நகல் எடுத்து வச்சுக்கும்.

- மாதாமாதம் பராமரிப்பு பண்ணுங்க: மாசத்துக்கு ஒருமுறை பராமரிப்பு தாவல்ல டேட்டாபேஸ் அளவைப் பார்த்து, ஒருமைப்பாட்டைச் செக் பண்ணுங்க ஓட்டி (சேதம் இல்லைனு உறுதிப்படுத்த), டேட்டாபேஸை ஆப்டிமைஸ் பண்ணுங்க ( VACUUM ) கிளிக் பண்ணுங்க — தேடல் எப்பவும் வேகமா இருக்கும்.

மின்வெட்டுல நிம்மதி: அமைப்புகள் → அம்சங்கள் ல மின்வெட்டு தானியங்கி சேமிப்பு ஆன்லயே வச்சுக்கோங்க (எல்லா 8 கடை வகைகளிலும் இயல்பா ஆன்ல இருக்கும்). வண்டியில 25 பொருட்கள் இருக்கும்போது கரண்ட் போனா, கணினியைத் திரும்ப ஆன் பண்ணி CB POS திறங்க — முடிக்காத பில் நீங்க விட்ட இடத்திலயே இருக்கும். மெயின் பிசிக்கு ஒரு சின்ன 650VA–1000VA UPS போட்டா ஹார்ட்வேரும் பாதுகாப்பா இருக்கும்.

## 15.3 தினமும் கடை மூடும் சரிபார்ப்புப் பட்டியல்

இதை பிரிண்ட் பண்ணி கவுன்டர் பக்கத்துல ஒட்டி வச்சுக்கோங்க — ஒவ்வொரு கேஷியரும் அஞ்சு நிமிஷத்துல நிம்மதியா நாளை முடிக்கலாம்:

- நாளைக்கு எடுத்துக்க வேண்டிய பில்களைத் தவிர, மறந்து வச்ச நிறுத்தி வச்ச பில்கள் எதுவும் இல்லைனு உறுதிப்படுத்துங்க.

- மீதமுள்ள சின்னச் செலவுகளை (டீ, பைகள், கூரியர்) தெளிவான காரணத்தோட காசு எடுங்க (Cash Out) னு பதிவு பண்ணுங்க.

- கையில இருக்கிற நோட்டையும் நாணயத்தையும் கவனமா எண்ணி, உண்மையான தொகையைப் போட்டு ஷிப்ட்டை மூடி Z-அறிக்கை (Z-Read) பிரிண்ட் எடுங்க.

- இரவு தினசரி விற்பனை சுருக்கம் மின்னஞ்சல் வந்துடுச்சானு பாருங்க (அல்லது ஷிப்ட் வித்தியாச அறிக்கை யில குறைபாடு இருக்கானு பாருங்க).

- பிசியை ஆஃப் பண்ணும் முன்னாடி CB POS-ஐ சாதாரணமா மூடுங்க — அப்பதான் மூடும்போது ஆட்டோ-பேக்அப் இன்றைய என்க்ரிப்ட் நகலைச் சேமிக்கும். ஞாயிற்றுக்கிழமை புது பேக்அப்பை வெளி USB டிரைவ்ல காபி பண்ணுங்க.

இதோட தொடர்பு: அமைப்புகள் → நெட்வொர்க் → ஆவணங்கள் (டெர்மினல் ஐடி) → சிஸ்டம் (ஆட்டோ-பேக்அப்) → தரவு பாதுகாப்பு (என்க்ரிப்ட் ரீஸ்டோர் & பராமரிப்பு).', 'published', '114', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-workflows-ta', 'manual-workflows', 'ta', (SELECT id FROM docs_categories WHERE slug='cashiering'), 'workflows', 'காலைத் திறப்பு முதல் மாதக் கடைசி வரை நாலு முழு பணிப்பாய்வுகள்', 'CB POS-ல ஒவ்வொரு விற்பனை, கொள்முதல், உத்தரவாதக் கோரிக்கை, கடன் கட்டணமும் ஒரே பாதுகாப்பான டேட்டாபேஸ் பரிவர்த்தனையா நடக்கும் — அதனால பாதி முடிஞ்ச பதிவுகள் வராது, StockMovement தானா வ', 'CB POS-ல ஒவ்வொரு விற்பனை, கொள்முதல், உத்தரவாதக் கோரிக்கை, கடன் கட்டணமும் ஒரே பாதுகாப்பான டேட்டாபேஸ் பரிவர்த்தனையா நடக்கும் — அதனால பாதி முடிஞ்ச பதிவுகள் வராது, StockMovement தானா விழும், லெட்ஜர் இருப்பு துல்லியமா இருக்கும், எல்லா 23 அறிக்கைகளும் உடனே அப்டேட் ஆகும். முழு சிஸ்டமும் எப்படி இணைஞ்சு வேலை செய்யுதுனு காட்ட நாலு முழுக் கதைகள் இதோ.

பணிப்பாய்வு 01 · எல்லாக் கடைகளும் · தினசரி ஓட்டம்

## காலைத் திறப்பு முதல் இரவு Z-அறிக்கை வரை

ஓட்டம்: PIN லாக்இன் → ஷிப்ட் திற (ஆரம்ப காசு) → பில்லிங் & சில்லறை செலவு → மதிய X-அறிக்கை → பண எண்ணிக்கை & Z-அறிக்கை → ஆட்டோ-அறிக்கை & என்க்ரிப்ட் பேக்அப்.

- காலை 8:00 — ஷிப்ட்டைத் திறங்க: கேஷியர் தங்களோட தனி PIN போட்டு உள்நுழைஞ்சு, தொடக்க நாணயம் மற்றும் நோட்டுகளை எண்ணி (உதா: Rs. 10,000.00 ) ஷிப்ட்டைத் திறக்கிறாங்க.

- நாள் முழுவதும் — வேகமான பில்லிங் & நேர்மையான செலவுப் பதிவு: காசு, கார்டு, QR, பிரிச்ச கட்டணங்களை ( F5 / F10 , உடனடி காசு F12 ) சுலபமா போடுங்க. டீ அல்லது பைகளுக்கு Rs. 450.00 தேவைப்பட்டா, சும்மா லாச்சியில இருந்து எடுக்காம காரணத்தோட காசு எடுங்க (Cash Out) னு பதிவு பண்ணுங்க.

- மதியம் 2:00 — மதியச் சரிபார்ப்பு: ஷிப்ட்டை மூடாமலேயே ஷிப்ட் மேலாண்மைல X-அறிக்கை (X-Read) பிரிண்ட் பண்ணி, லாச்சியில இருக்க வேண்டிய காசைச் சரிபாருங்க.

- இரவு 8:30 — மூடிச் சமன் செய்யுங்க: கையில இருக்கிற பணத்தை எண்ணி, உண்மையான தொகையைப் போட்டு ஷிப்ட்டை முடி கிளிக் பண்ணுங்க. CB POS வித்தியாசத்தைத் துல்லியமா கணக்கிட்டு Z-அறிக்கை பிரிண்ட் பண்ணி, குறை/மிகையை நேரடியா ஷிப்ட் வித்தியாச அறிக்கை யில எழுதும்.

- இரவு 9:00 — நிம்மதியா மூடுங்க: CB POS தானா தினசரி விற்பனை சுருக்கம் மின்னஞ்சலை உரிமையாளருக்கு அனுப்பிட்டு, மூடும்போது என்க்ரிப்ட் பேக்அப்பைச் சேமிச்சிடும்.

பணிப்பாய்வு 02 · கொள்முதல் · லாபத் துல்லியம்

## வழங்குநர் PO → GRN → AVCO அடக்கவிலை → சரக்கு & கொடுப்பனவுகள்

ஓட்டம்: குறைந்த சரக்கு எச்சரிக்கை → கொள்முதல் ஆர்டர் (PO) → சரக்கு வரவு (GRN) → AVCO மறுகணக்கீடு → StockMovement & வழங்குநர் லெட்ஜர் → வழங்குநருக்குப் பணம்.

- அலமாரி காலியாகும் முன்னாடி பாருங்க: குறைந்த சரக்கு எச்சரிக்கை அறிக்கையில மறு ஆர்டர் நிலைக்குக் கீழ போன பொருட்களை வழங்குநர் வாரியா பாருங்க.

- கொள்முதல் ஆர்டர் (PO) போடுங்க: கொள்முதல் அலகு மாற்றம் ஆன்ல இருந்தா, மனக்கணக்குப் போடாம மொத்தமா பெட்டி கணக்குல (உதா: 5 பெட்டி × 24 = 120 எண்ணிக்கை) ஆர்டர் போடலாம்.

- சரக்கு வரவைப் பதிவு பண்ணுங்க (GRN): சரக்கு வண்டி வந்ததும் PO-ஐ GRN -ஆ மாத்துங்க. நிஜமா வந்த அளவு, சப்ளையர் இன்வாய்ஸ் எண், தொகுதி/காலாவதி தேதி (ஆன் செய்திருந்தா), மாதாந்திர வரி அறிக்கைக்கான Input VAT ஆகியவற்றைப் போடுங்க.

- பின்னணியில தானா நடக்கிற கணக்கு: GRN சேமிச்ச உடனே சரக்கு எண்ணிக்கை கூடும், StockMovement விழும், எதிர்கால லாபம் & நஷ்ட மார்ஜின் துல்லியமா இருக்க சராசரி அடக்கவிலை (AVCO) மறுகணக்கிடப்படும், கட்டாத தொகை வழங்குநர் லெட்ஜர்ல சேரும்.

- வழங்குநருக்குக் கணக்குத் தீருங்க: காசு, வங்கிப் பரிமாற்றம், அல்லது பின்-தேதியிட்ட காசோலையில பணம் கட்டுங்க. வழங்குநர் நிலுவை உடனே குறைஞ்சு, பண ஓட்ட அறிக்கை யில வெளிச்செலவா காட்டும்.

பணிப்பாய்வு 03 · மின்னணுவியல் & உபகரணங்கள் · விற்பனைக்குப் பிந்தைய நம்பிக்கை

## சீரியல் & உத்தரவாத விற்பனை → கோரிக்கை → சப்ளையர் RMA

ஓட்டம்: சீரியல்/IMEI விற்பனை → தானா பதிவு ஆகுற உத்தரவாதம் → F9 கவுன்டர் சரிபார்ப்பு → கோரிக்கைப் பதிவு → சப்ளையருக்கு அனுப்புதல் (RMA) → தீர்வு & ஒப்படைப்பு.

- செக்அவுட்ல பதிவு: போன், மிக்ஸி, அல்லது டிரில் ஸ்கேன் பண்ணுங்க. வரிசை எண் / IMEI கண்காணிப்பு மற்றும் உத்தரவாதம் ஆன்ல இருக்கிறதால CB POS சீரியல் எண் கேட்டு, உற்பத்தியாளர் உத்தரவாதக் கொள்கையை (தேவைன்னா நீட்டிக்கப்பட்ட திட்டத்தையும்) இணைச்சு, விதிமுறைகளைப் பதிவு பண்ணி உத்தரவாத அட்டையை பிரிண்ட் பண்ணும்.

- அஞ்சு மாசம் கழிச்சு — உடனடி சரிபார்ப்பு: வாடிக்கையாளர் சார்ஜிங் பிரச்சினையோட, மங்கிய ரசீதோட வராரு. F9 அழுத்திப் பெட்டியில இருக்கிற சீரியல் எண்ணை ஸ்கேன் பண்ணா, ரெண்டு நொடியில உத்தரவாதம் நடக்குதானு தெரிஞ்சிடும்.

- கோரிக்கை & சப்ளையருக்கு அனுப்பல்: உத்தரவாதக் கோரிக்கைப் பலகை யில கோரிக்கையைப் பதிவு பண்ணி வாடிக்கையாளருக்கு ரசீது கொடுத்துட்டு, பொருளைச் சோதிச்சு, விநியோகஸ்தர் ரெஃபரன்ஸ் எண்ணோட சப்ளையருக்கு அனுப்பு னு குறிங்க.

- தாமதமானவற்றைத் தொடர்ந்து முடிங்க: எந்தப் பழுதும் மறந்து போகாம வாராவாரம் சப்ளையரிடம் தாமதமானவை (> 14 நாட்கள்) ஃபில்டரைப் பாருங்க. பொருள் சரி ஆகி அல்லது கடன் கிடைச்சு திரும்பி வந்ததும், செலவு அல்லது சப்ளையர் கடனைப் பதிவு பண்ணி, தீர்க்கப்பட்டது னு (அல்லது சரக்கிலிருந்து மாத்திட்டு) வாடிக்கையாளர் வாங்கிட்டுப் போனதும் ஒப்படைக்கப்பட்டது னு குறிங்க. நம்பகமில்லாத மாடல்களைத் தவிர்க்க மாசாமாசம் பொருள் / சப்ளையர் வாரியாக கோரிக்கைகள் அறிக்கையைப் பாருங்க.

பணிப்பாய்வு 04 · மொத்த விற்பனை & கடன் புத்தகம் · பணக் கட்டுப்பாடு

## கடன் வாடிக்கையாளர் → மாதாந்திரக் கணக்கு அறிக்கை → பணம் பெறு

ஓட்டம்: கடன் வரம்பு → கடன் விற்பனை (+ VAT வரி விலைப்பட்டியல்) → தாமதமான அறிக்கை → மாதாந்திரக் கணக்கு அறிக்கை → பணம் பெறு.

- முதல்லயே தெளிவான விதிமுறைகள்: நம்பிக்கையான ஹோட்டல், ஒப்பந்ததாரர், அல்லது வழக்கமான குடும்பத்துக்குப் பொருத்தமான கடன் வரம்போட (உதா: Rs. 150,000.00 ) வாடிக்கையாளர் கணக்கு உருவாக்குங்க. அவங்களுக்கு VAT வரி விலைப்பட்டியல் தேவைப்பட்டா சரிபார்த்த 9 இலக்க TIN எண்ணையும் போடுங்க.

- பாதுகாப்பா கடன் விற்பனை: செக்அவுட்ல வாடிக்கையாளரை ( F2 ) தேர்ந்தெடுத்து கடன் முறையில பில்லை முடிங்க. CB POS லெட்ஜர் பதிவைத் தானா எழுதும்; மேலாளர் PIN அனுமதி இல்லாம வரம்பைத் தாண்டி விற்க விடாது.

- தெளிவா ஃபாலோ-அப் பண்ணுங்க: மாதக் கடைசியில தாமதமான வாடிக்கையாளர்கள் அறிக்கையில எத்தனை நாள் தாமதம், கடைசி கட்டணம் எப்பனு பார்த்துட்டு, வாடிக்கையாளரோட சுத்தமான கணக்கு அறிக்கை யை பிரிண்ட் அல்லது ஏற்றுமதி பண்ணி அனுப்புங்க.

- பணம் பதிவு பண்ணி வரம்பை மீட்டெடுங்க: வாடிக்கையாளர் காசோலை அல்லது வங்கிப் பரிமாற்றத்துல Rs. 80,000.00 கட்டும்போது பணம் பெறு கிளிக் பண்ணுங்க. நிலுவை உடனே குறைஞ்சு, மீதிக் கடன் வரம்பு திறக்கும்; பண ஓட்ட அறிக்கை மற்றும் பணம் செலுத்தும் முறை சுருக்கம் ரெண்டுமே உடனே அப்டேட் ஆகும்.

ஒரே இணைந்த லெட்ஜர்: மேல இருக்கிற ஒவ்வொரு பணிப்பாய்வும் சரக்கு, பணம், கடன், வரி, தணிக்கைப் பதிவுகளைத் தானா எழுதுது — அதனால அத்தியாயம் 12-ன் 23 அறிக்கைகளும் ரெண்டாவது தடவை டைப் பண்ணாமலேயே துல்லியமா இருக்கும்.', 'published', '115', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('manual-troubleshooting-ta', 'manual-troubleshooting', 'ta', (SELECT id FROM docs_categories WHERE slug='troubleshooting'), 'troubleshooting', 'விசைப்பலகை குறுக்குவழிகள், சிக்கல் தீர்வு & எங்க தனியுரிமை வாக்குறுதி', 'இந்த அத்தியாயத்தைப் பிரிண்ட் பண்ணி காசு கவுன்டர் பக்கத்துல வைங்க. விற்பனைத் திரையோட எல்லா குறுக்குவழிகளும், அடிக்கடி வரக்கூடிய ஏழு பிரச்சினைகளுக்கு சுலபமான தீர்வும், CB POS பற்றி &', 'இந்த அத்தியாயத்தைப் பிரிண்ட் பண்ணி காசு கவுன்டர் பக்கத்துல வைங்க. விற்பனைத் திரையோட எல்லா குறுக்குவழிகளும், அடிக்கடி வரக்கூடிய ஏழு பிரச்சினைகளுக்கு சுலபமான தீர்வும், CB POS பற்றி & உதவி திரையும், எங்க வெளிப்படையான ஓப்பன்-சோர்ஸ் மற்றும் zero-telemetry வாக்குறுதியும் உள்ளே இருக்கு.

## 17.1 எல்லா விசைப்பலகை குறுக்குவழிகள் அட்டவணை

விற்பனைத் திரையில எப்ப வேணும்னாலும் F1 அழுத்தினா இதே பட்டியல் CB POS உள்ளேயே தெரியும்.

குறுக்குவழி / விற்பனைச் செயல்

F1 / விசைப்பலகை குறுக்குவழிகள் உதவித் திரை

F2 / வாடிக்கையாளரைத் தேர்ந்தெடு

F3 / மேம்பட்ட பொருள் தேடல்

F4 / தேர்ந்தெடுத்த வரிசை அளவை மாத்து

F5 / பணம் செலுத்துதலை செயல்படுத்து (எல்லா முறைகளும்)

F6 / தற்போதைய பில்லை வைத்திரு / இடைநிறுத்து

F7 / இடைநிறுத்திய பில்லை மீட்டு

F8 / பணப்பெட்டியைத் திற

F9 / உத்தரவாத சரிபார்ப்பு & தேடல்

F10 / பணம் செலுத்துதலை செயல்படுத்து (மாற்று விசை)

F11 / விலைப் பலகை (தினசரி விலைகள்)*

F12 / வேக மூடல் (உடனடி காசு விற்பனை)

Shift + F1 / CB POS பற்றி & உதவி (அமைப்புகள் தலைப்பு)

குறுக்குவழி / கார்ட் & திருத்தச் செயல்

Ctrl + B / பில் தள்ளுபடி போடு

Ctrl + L / பொருள் (வரி) தள்ளுபடி போடு

Ctrl + P / தேர்ந்தெடுத்த பொருள் விலையை மாற்று

Ctrl + Backspace / தேர்ந்தெடுத்த வரியை நீக்கு

Ctrl + N / தேர்ந்தெடுத்த வரிக்குக் குறிப்பு சேர்

Ctrl + D / பணப்பெட்டியைத் திற

Ctrl + Z / நீக்கப்பட்ட பொருளை மீட்டெடு

Ctrl + Alt + C / உள்ளமைந்த கணிப்பானைத் திற

PgUp / கார்ட்டின் முதல் பொருளுக்குப் போ

PgDn / கார்ட்டின் கடைசி பொருளுக்குப் போ

↑ / ↓ / கார்ட்டில் மேல்/கீழ் நகர்த்து

Enter / தேடலில் இருந்து பொருள் சேர்

Delete / தற்போதைய பில்லை ரத்து செய்

Esc / உரையாடலை மூடு / ரத்து செய்

* விலைப் பலகை அம்சம் ஆன்ல இருந்து, திருத்தக்கூடிய டெர்மினல்ல (தனியா அல்லது மெயின் பிசி) இருக்கும்போது மட்டும் F1 பட்டியல்ல F11 தெரியும்.

## 17.2 நடைமுறை சிக்கல் தீர்வு வழிகாட்டி

என்ன நடந்தது? / பெரும்பாலும் என்ன காரணம்? / எளிய உடனடி தீர்வு

Windows SmartScreen “Windows protected your PC”னு காட்டுது / கட்டண வணிகச் சான்றிதழ் இல்லாத புதிய ஓப்பன்-சோர்ஸ் டெஸ்க்டாப் இன்ஸ்டாலர். / அதிகாரப்பூர்வ github.com/ceybyte/cbpos-releases அல்லது ceybyte.com ல இருந்து மட்டும் டவுன்லோட் பண்ணீங்களானு உறுதிப்படுத்துங்க. More info → Run anyway ஒருமுறை கிளிக் பண்ணுங்க. அப்டேட்கள் உங்க கடைத் தரவை ஒருபோதும் அழிக்காது.

தெர்மல் பிரிண்டர் சத்தமில்லாம இருக்கு / லாச்சி திறக்கல / தளர்ந்த USB கேபிள், காகிதம் காலி, நிறுத்தப்பட்ட Windows வரிசை, அல்லது தப்பான பிரிண்டர்/பின் தேர்வு. / பவர் லைட்டும் காகித ரோலும் சரிபாருங்க. அமைப்புகள் → ஹார்ட்வேர் → பிரிண்டர்கள் ல பிரிண்டர் லிஸ்ட்டை ரீஃப்ரெஷ் பண்ணுங்க கிளிக் பண்ணி, பிரிண்டரைத் தேர்ந்தெடுத்து டெஸ்ட் பிரிண்ட் அழுத்துங்க. லாச்சி திறக்கலன்னா வெட்டுதல் & லாச்சி ல Pin 2 க்கும் Pin 5 க்கும் இடையில மாத்திப் பாருங்க.

பார்கோடு ஸ்கேனர் பொருட்களைச் சேர்க்கல (அல்லது வித்தியாச எழுத்து டைப் பண்ணுது) / ஸ்கேனர் USB HID கீபோர்டு மோட்ல இல்லை, அல்லது Enter (CR/LF) சேர்க்கல. / முதல்ல Notepadல எதாவது பொருளை ஸ்கேன் பண்ணுங்க — எண்கள் வந்து புது வரி வரணும். வரலன்னா ஸ்கேனர் கையேட்ல இருக்கிற “Add CR/LF (Enter) Suffix” பார்கோடை ஸ்கேன் பண்ணுங்க. அப்புறம் அமைப்புகள் → சிஸ்டம் → POS நடத்தை ல உடனடி ஸ்கேன் ஆன்ல இருக்கானு பாருங்க.

கேஷியர் அல்லது Admin PIN மறந்துட்டாரு / PIN மறப்பு, அல்லது பல தப்பான முயற்சிகளுக்குப் பின் தற்காலிகப் பூட்டு. / பூட்டு நேரம் முடிஞ்ச வரைக்கும் காத்திருங்க. வேறொரு ஆக்டிவ் Admin மேலாண்மை → பயனர்கள் & ரோல்கள் திறந்து, அந்தக் கணக்கைத் திருத்தி புது தனித்துவமான PIN சேமிக்கலாம். எப்பவும் ரெண்டு நம்பிக்கையான Admin கணக்குகளை வச்சுக்கோங்க.

பழைய ஷிப்ட் எச்சரிக்கை (> 24 மணி நேரம் திறந்திருக்கு) / நேத்து கேஷியர் ஷிப்ட்டை முடிக்காம கணினியை மூடிட்டாரு. / ஷிப்ட் மேலாண்மைல கட்டாயமாக முடிக்க… கிளிக் பண்ணுங்க (Manager அல்லது Admin அனுமதி தேவை). எண்ணிய பணத்தைப் போடுங்க — தெரியலன்னா தெரியாதுனு தேர்வு பண்ணிட்டு இன்னைக்குப் புது ஷிப்ட்டைத் திறங்க.

LAN சிங்க் ஆஃப்லைன் அல்லது அனுமதி இல்லனு காட்டுது / மெயின் பிசி IP மாறியிருக்கு, Windows Firewall போர்ட் 5555 ஐத் தடுக்குது, அல்லது ஷேர் பண்ண சீக்ரெட் பொருந்தல. / விற்பனையை நிறுத்தாதீங்க — உள்ளூர் SQLite ஆஃப்லைன்ல வேலை செய்யும். மெயின் பிசி ஆன்ல இருக்கானு பார்த்து, அமைப்புகள் → நெட்வொர்க் → LAN சிங்க் ல IP சரிபார்த்து, Private நெட்வொர்க் ஃபயர்வால்ல போர்ட் 5555 அனுமதி கொடுத்து, ஒரே ஷேர் சீக்ரெட்டா இருக்கானு பார்த்துட்டு சிங்க் கனெக்‌ஷனை டெஸ்ட் பண்ணுங்க அழுத்துங்க.

Gmail SMTP மின்னஞ்சல் தோல்வி (“535” / Auth error) / 16 எழுத்து Google App Password-க்குப் பதிலா சாதாரண Gmail பாஸ்வேர்ட் போட்டது. / myaccount.google.com → Security போய் 2-படி சரிபார்ப்பு ஆன் பண்ணி, “CB POS” பேர்ல App Password உருவாக்குங்க. அமைப்புகள் → கடை தகவல் → மின்னஞ்சல் ல Gmail உபயோகிக்கவும் கிளிக் பண்ணி 16 எழுத்தையும் இடைவெளி இல்லாம பேஸ்ட் பண்ணுங்க.

## 17.3 உதவி & விபரம், GNU GPLv3 உரிமம் & Zero-Telemetry வாக்குறுதி

## CB POS பற்றி & உதவி திரை

சைட்பார் அல்லது அமைப்புகள் தலைப்புல ( Shift + F1 ) எப்ப வேணும்னாலும் உதவி & விபரம் திறக்கலாம். துல்லியமான CB POS பதிப்பு, இந்தப் பயனர் கையேடு, புதுப்பிப்புச் சரிபார்ப்பு, சிக்கல் புகார், புதிய வசதிப் பரிந்துரை, மற்றும் ஆப் உள்ளேயே LICENSE , PRIVACY.md , THIRD_PARTY_NOTICES.txt எல்லாத்தையும் பார்க்கலாம்.

## ஓப்பன்-சோர்ஸ் சுதந்திரம் (GNU GPLv3)

CB POS GNU General Public License v3.0 (GPLv3) கீழ் கிடைக்கும் இலவச மென்பொருள். உங்க கடையில இருக்கிற எல்லா கவுன்டர்லயும் போடலாம், மூலக் குறியீட்டைப் பார்க்கலாம், மாதாந்திர சந்தா கட்டணமோ மூடிய கோப்பு வடிவங்களோ இல்லாம உங்க விற்பனை, சரக்கு, வரி வரலாறு எல்லாத்துக்கும் 100% நீங்களே உரிமையாளரா இருக்கலாம்.

## Zero-Telemetry தனியுரிமை வாக்குறுதி

CB POS-ல zero telemetry — Google Analytics இல்லை, Mixpanel/PostHog இல்லை, Sentry/Crashlytics கண்காணிப்பு இல்லை, விளம்பர ஐடிகளும் இல்லை. உங்க கட்டுப்பாட்டில் உள்ள இந்த அஞ்சு வழிகள்ல மட்டும் தான் நெட்வொர்க் தொடர்பு நடக்கும்:

- புதுப்பிப்புச் சரிபார்ப்பு: GitHub Releases-க்கு விருப்ப HTTPS சரிபார்ப்பு ( அமைப்புகள் → சிஸ்டம் → புதுப்பிப்புகள் ல ஆஃப் பண்ணலாம்). கடைத் தரவு எதுவும் அனுப்பப்படாது.

- SMTP மின்னஞ்சல்: உங்க பிசியில இருந்து நேரடியா உங்க மெயில் சர்வருக்குப் போகும் — CeyByte வழியா போகாது.

- LAN சிங்க்: உங்க கடையோட தனி உள்ளூர் நெட்வொர்க்குள்ளயே இருக்கும் (இயல்பு போர்ட் 5555 ).

- விருப்ப PostgreSQL: நீங்க அமைச்ச டேட்டாபேஸ் சர்வருக்கு மட்டும் தான் கனெக்ட் ஆகும்.

- வெளி இணைப்புகள்: எந்தக் கடைத் தரவும் நிரப்பப்படாம உங்க வெப் பிரவுசர்ல திறக்கும்.

உங்க உள்ளூர் கடைத் தரவு எங்கே இருக்கு:

Windows: %LOCALAPPDATA%\CB POS

macOS: ~/Library/Application Support/CB POS

Linux: ~/.local/share/cbpos

## வெளியீட்டு விபரம்

CB POS v1.5.0 — Editorial Retail Playbook

அமைதியான, நம்பகமான கருவிகளுக்குத் தகுதியான இலங்கை கடைக்காரர்கள், கேஷியர்கள், ஸ்டோர்கீப்பர்கள் மற்றும் கணக்காளர்களுக்காக எழுதப்பட்டது.

வெளியீட்டாளர் & பராமரிப்பாளர்

Ceylon Byte (Pvt) Ltd (CeyByte)

இணையதளம்: ceybyte.com

வெளியீடுகள் & மூலக் குறியீடு: github.com/ceybyte/cbpos-releases

தனியுரிமைத் தொடர்பு: privacy@ceybyte.com

பதிப்பு & மொழிபெயர்ப்பு

பதிப்பு: v1.5.0 (தமிழ் பதிப்பு)

ஆங்கிலம் (English), சிங்களம் (සිංහල) & தமிழ் (தமிழ்)

உரிமம்: GNU GPLv3 · ஆஃப்லைன்-முதல் · Zero Telemetry', 'published', '116', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-smartscreen-en-si', 'doc-smartscreen', 'si', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'smartscreen', 'Windows SmartScreen පණිවිඩය පරීක්ෂා කිරීම', 'ස්ථාපකය විවෘත කිරීමට පෙර එය බාගත් ස්ථානය සහ SHA-256 අගය තහවුරු කරගන්න.', '## අනතුරු ඇඟවීම පෙනෙන්නේ ඇයි?

අලුත් හෝ ඩිජිටල් අත්සනක් නැති ගොනුවක් Windows විසින් හඳුනා නොගත හැක. පණිවිඩය පමණක් ගොනුව ආරක්ෂිත බවට සාක්ෂියක් නොවේ.

## ගොනුව සසඳන්න

[නිකුතු පිටුවෙන්](/si/releases/) ඔබේ අනුවාදය සොයන්න. බාගත කළ ෆෝල්ඩරයේ PowerShell විවෘත කර `Get-FileHash .\{{installer}} -Algorithm SHA256` ක්‍රියාත්මක කරන්න.

මුළු අගයම නිකුතු පිටුවේ අගයට සසඳන්න. නොගැළපේ නම් හෝ මූලාශ්‍රය සැක සහිත නම් නවත්වන්න. නිල ගොනුව තහවුරු කළ පසු පමණක් **More info** යටතේ නම පරීක්ෂා කර ඉදිරියට යන්න. Windows ආරක්ෂාව අක්‍රිය කරන්න එපා.', 'published', '1', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-first-login-en-si', 'doc-first-login', 'si', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'first-login', 'පළමු පිවිසුම සහ සේවක ගිණුම්', 'ව්‍යාපාරයේ දත්ත ඇතුළත් කිරීමට පෙර පරිපාලක PIN අංකය සහ අවසර සකසන්න.', '## පළමු දිනයේ

අත්හදා බැලීමට පමණක් Demo දත්ත භාවිත කරන්න. සැබෑ ගනුදෙනු සඳහා හිස් දත්ත ගොනුවකින් අරඹන්න. මුල් PIN අංකය තවමත් ක්‍රියාත්මක නම් **Users & Roles** තුළ ඔබේ ගිණුම තෝරා එය වහාම වෙනස් කරන්න. එක් එක් අයකැමිට වෙනම ගිණුමක් දෙන්න.

## හැමදාම උදේට ලොග් වෙන හැටි

- ත්‍රිභාෂා පිළිගැනීම: Welcome / ආයුබෝවන් / வணக்கம் කියලා පෙන්වන නිසා හැම කාර්ය මණ්ඩල සාමාජිකයෙක්ටම මුල් තත්පරේ ඉඳන්ම හුරුපුරුදු ගතියක් දැනෙනවා.

- PIN ඇතුළත් කරන කොටුව: කීබෝඩ් එකෙන් ඔයාගේ ඉලක්කම් 4–6 PIN එක ගහලා Enter ඔබන්න. හැම PIN එකක්ම අයිති එක්කෙනෙක්ට විතරයි — ඒ නිසා ලැයිස්තුවකින් username තෝරන්න ඕන නැහැ.

- තිරයේ අංක පුවරුව (Numpad): Touchscreen වලට හරිම ලේසියි. 0–9 ඉලක්කම් තට්ටු කරන්න, C එකෙන් මකන්න, Enter ඔබලා ඇතුළු වෙන්න.

- ලොක් වීම සහ රඳවාගත් බිල් ආරක්ෂාව: දිගටම වැරදි PIN ගැහුවොත්, කවුන්ටරය ටික වෙලාවකට ලොක් වෙන්න කලින් තව කී පාරක් ට්‍රයි කරන්න පුළුවන්ද කියලා ගණන් කරලා පෙන්වනවා. කරත්තේ බඩු තියෙද්දී ඔයා ලොග් අවුට් වුණොත්, CB POS ඒක ඉබේම රඳවගෙන F7 වලින් ආපහු ගන්න පුළුවන් බිල් අංකය පෙන්වනවා.

මහරගම සාමාන්‍ය සඳුදා උදෑසනක්: ඔයා උදේ 7:45ට ඇවිත් PC එක ඔන් කරලා, ඔයාගේ ඉලක්කම් 4 Admin PIN එක ගහලා ඊයේ වැසීමේ ගණන් ටික බලනවා. උදේ 8:00ට කැෂියර් එයාගේම PIN එකෙන් ලොග් වෙනවා. දවල් 1:00ට කෑම වෙලාවට තව කෙනෙක් මාරු වෙද්දී පුරුදු පාරිභෝගිකයෙක් තාම බඩු තෝරමින් හිටියත්, ලොග් අවුට් වෙනකොටම ඒ විවෘත කරත්තය රඳවාගත් බිලක් විදිහට සුරැකෙනවා — එකම අයිතමයක්වත් නැති වෙන්නේ නැහැ.

වෙන වෙනම PIN තියාගන්න එක වැදගත් ඇයි? මුල් සතියේ හැමෝම එකම Admin PIN එක පාවිච්චි කරන එක ලේසියි වගේ පෙනෙයි — හැබැයි කවදාහරි ලාච්චුවේ සල්ලි අඩු වුණොත් හෝ අමුතු වට්ටමක් දාලා තිබුණොත් තමයි ප්‍රශ්නේ තේරෙන්නේ. 13 වෙනි පරිච්ඡේදයේදී වෙනම PIN හදන්න යන්නේ විනාඩි දෙකයි. එතකොට හැම බිලකම, අවලංගු කිරීමකම, සහ මුදල් ගැනීමකම ඇත්තටම ඒක කරපු කෙනාගේ නම සටහන් වෙනවා.

සම්බන්ධ වෙන්නේ: කඩේ විස්තර ප්‍රින්ට් වෙන්නේ රිසිට්පත් සහ VAT ඉන්වොයිස් (පරි. 11) වල · ප්‍රින්ටර් පාවිච්චි වෙන්නේ POS බිල් දැමීම (පරි. 3) සහ ලේබල් මුද්‍රණය (පරි. 5) වලට · වෙනම PIN හදන්නේ පරිශීලකයින් සහ භූමිකා (පරි. 13) වලින්.

## 13.1 සේවක ගිණුම්, භූමිකා සහ අවසර

හැම අයිතිකරුටම, සුපර්වයිසර්ටම සහ කැෂියර්ටම වෙනම ගිණුමක් හදන්න. සේවකයෙක් කඩෙන් අයින් වුණොත්, එයාගේ ගිණුම මකන්නේ නැතුව අක්‍රීය කරන්න — එතකොට එයා කරපු පරණ බිල්, මුර අවසන් කිරීම් සහ තොග සටහන් ඔක්කොම අවුරුදු ගාණක් යනකම් පිරිසිදුවට ඉතුරු වෙනවා.

CB POS ආරක්ෂක නීති ඉබේම රකිනවා. හැම සක්‍රීය පරිශීලකයෙකුටම අනන්‍ය PIN එකක් තියෙන්න ඕන — එතකොට කවුන්ටරේ ඉන්නේ කවුද කියලා හරියටම හඳුනාගන්න පුළුවන්. පරණ සේවකයෙක්ව ආයෙත් සක්‍රීය කරද්දී අලුත් PIN එකක් ඉල්ලනවා. අත්වැරැද්දකින් තමන්ම lock out වෙන එක නවත්වන්න, අවසාන සක්‍රීය Admin ගිණුම මකන්න හෝ තනතුර පහළ දාන්න CB POS ඉඩ දෙන්නේ නෑ. ඒ වගේම කාටවත් තමන්ගේ තනතුර තමන්ටම වෙනස් කරන්න හෝ තමන්ට නැති අවසරයක් අනිත් කෙනෙකුට දෙන්න බෑ.

## භූමිකා සැසඳීමේ වගුව

පහළ තියෙන මූලික භූමිකා තුනෙන් පටන් ගන්න, නැත්නම් කඩේ ලොකු වෙද්දී භූමිකා කළමනාකරණය ඇතුළෙන් ගබඩාකරු හෝ ගණකාධිකාරී වගේ අලුත් භූමිකා හදාගන්න.

ක්‍රියා ක්ෂේත්‍රය / පරිපාලක (Admin) / කළමනාකරු (Manager) / කැෂියර් (Cashier)

POS විකුණුම්, ස්කෑන්, තැන්පත් සහ නැවත ගැනීම / ඔව් / ඔව් / ඔව්

තමන්ගේ මුරය ඇරීම, Cash In/Out සහ වැසීම / ඔව් / ඔව් / ඔව්

බිල් අවලංගු, ආපසු ගෙවීම් සහ මිල වෙනස්කම් / ඔව් / ඔව් (PIN අනුමැතිය) / කළමනාකරු PIN ඕන

පරණ මුර බලහත්කාරයෙන් වැසීම (> පැය 24) / ඔව් / ඔව් / නැත

තොග, PO, GRN සහ තොග ගණන් කිරීම් / සම්පූර්ණ අවසර / මෙහෙයුම් අවසර / බැලීම විතරයි (ඔන් කළොත්)

වගකීම් හිමිකම් සහ සැපයුම්කරු RMA / සම්පූර්ණ අවසර / සම්පූර්ණ අවසර / කවුන්ටරේ F9 පරීක්ෂාව

දෛනික විකුණුම් සහ තොග වාර්තා / ඔව් / ඔව් / පෙරනිමියෙන් සීමා කරලා

ලාභ & අලාභ සහ හිමිකම් වියදම් වාර්තා / ඔව් / විකල්ප (අවසර දුන්නොත්) / නැත

සැකසුම්, බැකප්, පරිශීලකයින් සහ භූමිකා / සම්පූර්ණ පාලනය / නැත (අවසර දුන්නොත් මිසක්) / නැත', 'published', '2', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-first-sale-en-si', 'doc-first-sale', 'si', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'first-sale', 'පළමු බිල්පත සකසමු', 'භාණ්ඩයක් ස්කෑන් කිරීමේ සිට ඉතිරි මුදල් දීම දක්වා පියවර.', 'මුරය විවෘත කර මිල දන්නා භාණ්ඩයක් තෝරන්න. ගෙවීම තහවුරු කිරීමට පෙර ප්‍රමාණය, වට්ටම සහ අවසන් එකතුව පරීක්ෂා කරන්න.

## ස්කෑන් කරන තැන ඉඳන් රිසිට් එක දක්වා බිලක් දාන හැටි

- ස්කෑන් කරන්න නැත්නම් සොයන්න: බඩුවක් ස්කෑන් කරන්න හරි නමේ අකුරු කිහිපයක් ටයිප් කරලා Enter ඔබන්න. කිරලා දෙන බඩු (පරිප්පු, සීනි, එළවළු වගේ) ඇහුවාම හරි බර ටයිප් කරන්න.

- විශේෂ අයිතම විමසීම්: කාණ්ඩ අනුව යන බඩු වලට (ෆාමසි බෙහෙත් වගේ) ඉකුත් දිනය සහ MRP එක්ක හරි කාණ්ඩය තෝරන්න අහනවා. අනුක්‍රමික බඩු වලට IMEI හෝ serial අංකය අහනවා. වයස් සීමා බඩු වලට ඉක්මන් තහවුරු කිරීමක් අහනවා.

- පේළි වේගයෙන් හදාගන්න: ප්‍රමාණය වෙනස් කරන්න F4 , අයිතමයට වට්ටමක් දාන්න Ctrl+L , බිල්පත් වට්ටමට Ctrl+B , මිල වෙනස් කරන්න Ctrl+P (ස්ථාවර MRP බඩු වලට ඉබේම අවහිරයි), සටහනක් දාන්න Ctrl+N , පේළියක් අයින් කරන්න Ctrl+Backspace , නැත්නම් වැරදිලා අයින් කළොත් ආපහු ගන්න Ctrl+Z .

- ගෙවීම ගන්න: ගෙවීමේ කවුළුව අරින්න F5 හෝ F10 ඔබන්න — නැත්නම් සැකසුම් වල ඔන් කරලා තියෙනවා නම් ඉක්මන් කෑෂ් ගෙවීමට F12 ඔබන්න.

## අත්‍යවශ්‍ය කවුන්ටර කෙටිමං ( F1 එකෙන් ඔක්කොම පේනවා)

යතුර / ක්‍රියාව

F1 / කවුන්ටරේ යතුරුපුවරු කෙටිමං තිරය අරින්න

F2 / පාරිභෝගිකයා තෝරන්න හෝ වෙනස් කරන්න

F3 / උසස් අයිතම සෙවීම

F4 / තේරූ පේළියේ ප්‍රමාණය වෙනස් කරන්න

F5 / F10 / ගෙවීමේ කවුළුව අරින්න

F6 / දැන් තියෙන බිල තැන්පත් කරන්න (Hold)

F7 / තැන්පත් කළ බිලක් ආපහු ගන්න (Recall)

F8 / මුදල් ලාච්චුව අරින්න

F9 / වගකීම් පරීක්ෂාව

F11 / දෛනික මිල පුවරුව (ඔන් කරලා තියෙනවා නම්)

F12 / ඉක්මන් කෑෂ් ගෙවීම (ගෙවීම ඇතුළේ: විකුණුම අවසන් කරන්න)

Ctrl+Alt+C / ඇතුළේ තියෙන ගණක යන්ත්‍රය අරින්න

## තැන්පත් බිල vs. කෝටේෂන් vs. ණය විකුණුම — මොකක්ද පාවිච්චි කරන්නේ?

කවුන්ටරේදී වෙන සිද්ධිය / මේක පාවිච්චි කරන්න / තොගෙන් අඩු වෙනවද? / ගෙවීම ගන්නවද? / පස්සේ කොහෙන්ද හොයාගන්නේ?

අනිත් අය බලන් ඉද්දී පාරිභෝගිකයා සීනි ගේන්න ආපහු ගියා / තැන්පත් බිල ( F6 ) / නැහැ — කරත්තය රඳවලා විතරයි / නැහැ / කවුන්ටරේදීම නැවත ගන්න ( F7 ) ඔබන්න

පාසලක්, ඔෆිස් එකක් හෝ කොන්ත්‍රාත්කරුවෙක් ලිඛිත මිල ගණනක් ඉල්ලුවා / කෝටේෂන් / Proforma / නැහැ — මිල ගණනක් විතරයි / නැහැ / ලේඛන බ්‍රව්සරය → කෙලින්ම විකුණුමකට හරවන්න (පරි. 11)

විශ්වාසවන්ත පුරුදු පාරිභෝගිකයෙක් අද බඩු අරන් මාසේ අන්තිමට ගෙවනවා / ණය විකුණුම / ඔව් — විකුණුම ඉවරයි / පාරිභෝගික ශේෂයට වැටෙනවා / පාරිභෝගිකයන් ණය ලෙජරය සහ ප්‍රින්ට් කළ හැකි ස්ටේට්මන්ට් එක (පරි. 8)

## කොටස් වශයෙන් ගෙවීම්, ලෝයල්ටි සහ බදු ඉන්වොයිස් ගැනීම

- ගෙවීම් ක්‍රමය සහ කොටස් ගෙවීම්: ක්‍රමයක් තෝරලා, මුදල දාලා ගෙවීම එකතු කරන්න (↵) ඔබන්න. Rs. 4,500ක බිලක් කාඩ් සහ මුදල් වලින් බෙදලා ගන්නවා නම්, මුලින් Rs. 2,000 කාඩ් දාන්න — CB POS ඒ වෙලාවෙම ඉතිරි: Rs. 2,500.00 කියලා පෙන්වනවා. වැරදිලා කාඩ් එකකින් හෝ ණය ගිණුමකින් වැඩියෙන් අය නොවෙන්න මුදල් නොවන ගෙවීම් ආරක්ෂිතව සීමා කරලා තියෙනවා.

- ලෝයල්ටි ලකුණු අඩු කිරීම: පාරිභෝගිකයෙක් දාලා, ලෝයල්ටි ඔන් කරලා තියෙනවා නම් ලකුණු භාවිතා කරන්න ඔබලා එයාගේ ලකුණු වටිනාකම කෙලින්ම බිල් එකෙන් අඩු කරන්න.

- VAT බදු ඉන්වොයිස් විකල්පය: VAT ලියාපදිංචි ව්‍යාපාරික ගැනුම්කරුවන්ට නිල VAT බදු ඉන්වොයිසයක් දෙන්න ටික් එක දාලා එයාලගේ නම, ලිපිනය සහ ඉලක්කම් 9 TIN එක දාන්න (11 වෙනි පරිච්ඡේදයේ සම්පූර්ණයෙන් තියෙනවා).

- අවසන් කරලා ප්‍රින්ට් කරන්න: ඉතිරි මුදල 0.00 වුණාම විකුණුම අවසන් කරන්න (F12) ඔබන්න. දිය යුතු ඉතිරි මුදල පැහැදිලිව පේනවා, රිසිට් එක ප්‍රින්ට් වෙනවා, මුදල් ලාච්චුව ඇරෙනවා. ප්‍රින්ටරේ පොඩි ප්‍රශ්නයක් ආවත් සුරැකුණු විකුණුම කවදාවත් නැති වෙන්නේ නැහැ.', 'published', '3', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-keyboard-shortcuts-en-si', 'doc-keyboard-shortcuts', 'si', (SELECT id FROM docs_categories WHERE slug='cashiering'), 'keyboard-shortcuts', 'අයකැමිගේ යතුරුපුවරු කෙටිමං', 'විකුණුම් තිරය මත ඉක්මනින් භාවිත කළ හැකි යතුරු.', 'මුලින් භාණ්ඩයක් සොයා ප්‍රමාණය වෙනස් කර ගෙවීම් තිරය විවෘත කිරීමට පුහුණු වන්න. ඔබේ අනුවාදයේ කෙටිමං බලන්න **F1** ඔබන්න.

## 17.1 සම්පූර්ණ යතුරුපුවරු කෙටිමං වගුව

CB POS ඇතුළේ මේ ලැයිස්තුවම බලන්න විකුණුම් තිරයේ ඕනම වෙලාවක F1 ඔබන්න.

කෙටිමඟ / විකුණුම් ක්‍රියාව

F1 / යතුරුපුවරු කෙටිමං උදව් තිරය

F2 / පාරිභෝගිකයා තෝරන්න

F3 / දියුණු සෙවීම

F4 / පේළියේ ප්‍රමාණය වෙනස් කරන්න

F5 / ගෙවීම සකසන්න (හැම ක්‍රමයක්ම)

F6 / බිල තියාගන්න / අත් හිටුවන්න

F7 / තියාගත් බිල ආපහු ගන්න

F8 / මුදල් ලාච්චුව අරින්න

F9 / වගකීම් පරීක්ෂාව

F10 / ගෙවීම සකසන්න (අමතර යතුර)

F11 / මිල පුවරුව (දෛනික මිල)*

F12 / ඉක්මන් ගෙවීම (ක්ෂණික මුදල්)

Shift + F1 / CB POS පිළිබඳව කවුළුව (සැකසුම් ශීර්ෂය)

කෙටිමඟ / කාට් සහ සංස්කරණ ක්‍රියාව

Ctrl + B / බිල්පත් වට්ටම දාන්න

Ctrl + L / අයිතම වට්ටම දාන්න

Ctrl + P / අයිතම මිල වෙනස් කරන්න

Ctrl + Backspace / තේරූ අයිතමය අයින් කරන්න

Ctrl + N / අයිතමයට සටහනක් දාන්න

Ctrl + D / මුදල් ලාච්චුව අරින්න

Ctrl + Z / අයින් කළ අයිතමය නැවත ගන්න

Ctrl + Alt + C / ගණක යන්ත්‍රය අරින්න

PgUp / කාට් එකේ පළමු අයිතමයට යන්න

PgDn / කාට් එකේ අන්තිම අයිතමයට යන්න

↑ / ↓ / කාට් එකේ උඩ/පහළ යන්න

Enter / සෙවීමෙන් අයිතමයක් එකතු කරන්න

Delete / වත්මන් බිල අවලංගු කරන්න

Esc / කවුළුව වහන්න / අවලංගු කරන්න

* F1 තිරයේ F11 පේන්නේ මිල පුවරුව විශේෂාංගය ඔන් කරලා, ලියන්න පුළුවන් ටර්මිනලයක (තනියම හෝ මේන් පීසී) වැඩ කරනකොට විතරයි.', 'published', '4', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-vat-registration-en-si', 'doc-vat-registration', 'si', (SELECT id FROM docs_categories WHERE slug='tax'), 'vat-registration', 'VAT ලියාපදිංචිය සකසන ආකාරය', 'කඩයේ ලියාපදිංචියට අනුව බදු සැකසුම් සහ ඉන්වොයිසි පරීක්ෂා කරන්න.', '**Settings → Sales & Tax** වෙත යන්න. VAT ලියාපදිංචිය නැති නම් එය අක්‍රියව තබන්න. ලියාපදිංචි නම් සහතිකයේ අංකය සහ අදාළ අනුපාතය තහවුරු කර සුරකින්න. බදු නිදහස් භාණ්ඩ වෙනම පරීක්ෂා කරන්න. රිසිට්පතක සහ A4 ඉන්වොයිසියක විස්තර සසඳන්න.

## 14.3 පිටුව 2 · විකුණුම් & බදු

කවුන්ටරේ පෙරනිමි — සෙවුම් ක්‍රමය, කැෂියර් උපරිම වට්ටම් සීමාව, ලොයල්ටි ලකුණු එකතු/මුදවා ගැනීමේ අනුපාත, සහ ණය සීමා හැසිරීම — ශ්‍රී ලාංකික බදු නීති එක්කම මෙතනින් හදන්න. ඔයාගේ ව්‍යාපාරය VAT ලියාපදිංචි නම්, මෙතන VAT ඔන් කරලා නියමිත අනුපාතය දාන්න (පෙරනිමිය 18% ). බදු තියෙන භාණ්ඩ එක්ක බදු නිදහස් අත්‍යවශ්‍ය ද්‍රව්‍යත් විකුණනවා නම් අයිතම මට්ටමින් බදු නිදහස් කිරීම ඔන් කරන්න.

ඔයාගේ කඩේ SSCL සීමාව පන්නලා නම්, SSCL ලියාපදිංචිය ටික් කරලා ඔයාගේ ව්‍යාපාර වර්ගය තෝරන්න: සිල්ලර / තොග (50%) , තමන්ගේ භාණ්ඩ විකුණන නිෂ්පාදක (85%) , දේශීය නිෂ්පාදකයෙකුගේ ලියාපදිංචි බෙදාහරින්නා (25%) , හෝ වෙනත් (Custom) (පෙරනිමි අනුපාතය 2.5% ). මතක තියාගන්න: CB POS එක SSCL සලකන්නේ පාරිභෝගිකයාගේ බිලට උඩින් එකතු කරන ගාස්තුවක් විදිහට නෙවෙයි, ලාභ & අලාභ සහ බදු වාර්තා ඇතුළේ පෙන්නන ව්‍යාපාර පිරිවැයක් විදිහටයි.

## 11.2 2026 නීතිමය VAT බදු ඉන්වොයිසි

සැකසුම් → විකුණුම් & බදු ඇතුළේ VAT ඔන් කරලා, කඩේ ඉලක්කම් 9 TIN අංකයත් දාලා තියෙනකොට, බිල දාද්දී නිල වැට් බදු ඉන්වොයිසියක් නිකුත් කරන්න ටික් කළාම දැඩි ශ්‍රී ලාංකික IRD නීති වලට අනුකූල A4 බදු ඉන්වොයිසියක් හැදෙනවා.', 'published', '5', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-vat-and-sscl-en-si', 'doc-vat-and-sscl', 'si', (SELECT id FROM docs_categories WHERE slug='tax'), 'vat-and-sscl', 'මිලට ඇතුළත් VAT සහ SSCL ගණනය', 'රු. 1,180ක ලේබල් මිලක් උදාහරණයට ගනිමු.', '## මිලෙන් VAT වෙන් කිරීම

මෙම උදාහරණයේ VAT 18% නම් බදු රහිත අගය 1,180 ÷ 1.18 = රු. 1,000 යි. වෙනස වන රු. 180 VAT අගයයි.

## SSCL සඳහා පදනම

මෙහි පදනමෙන් 50%ක් ගත් විට රු. 500 යි. එයින් 2.5%ක් රු. 12.50 යි. පාරිභෝගිකයා ගෙවන්නේ රු. 1,180 යි. මිලට නැවත බදු එකතු නොකරන්න. මේ උදාහරණයේ අනුපාත ඔබේ ව්‍යාපාරයට අදාළ දැයි ගණකාධිකාරීගෙන් තහවුරු කරගන්න.

## 14.3 පිටුව 2 · විකුණුම් & බදු

කවුන්ටරේ පෙරනිමි — සෙවුම් ක්‍රමය, කැෂියර් උපරිම වට්ටම් සීමාව, ලොයල්ටි ලකුණු එකතු/මුදවා ගැනීමේ අනුපාත, සහ ණය සීමා හැසිරීම — ශ්‍රී ලාංකික බදු නීති එක්කම මෙතනින් හදන්න. ඔයාගේ ව්‍යාපාරය VAT ලියාපදිංචි නම්, මෙතන VAT ඔන් කරලා නියමිත අනුපාතය දාන්න (පෙරනිමිය 18% ). බදු තියෙන භාණ්ඩ එක්ක බදු නිදහස් අත්‍යවශ්‍ය ද්‍රව්‍යත් විකුණනවා නම් අයිතම මට්ටමින් බදු නිදහස් කිරීම ඔන් කරන්න.

ඔයාගේ කඩේ SSCL සීමාව පන්නලා නම්, SSCL ලියාපදිංචිය ටික් කරලා ඔයාගේ ව්‍යාපාර වර්ගය තෝරන්න: සිල්ලර / තොග (50%) , තමන්ගේ භාණ්ඩ විකුණන නිෂ්පාදක (85%) , දේශීය නිෂ්පාදකයෙකුගේ ලියාපදිංචි බෙදාහරින්නා (25%) , හෝ වෙනත් (Custom) (පෙරනිමි අනුපාතය 2.5% ). මතක තියාගන්න: CB POS එක SSCL සලකන්නේ පාරිභෝගිකයාගේ බිලට උඩින් එකතු කරන ගාස්තුවක් විදිහට නෙවෙයි, ලාභ & අලාභ සහ බදු වාර්තා ඇතුළේ පෙන්නන ව්‍යාපාර පිරිවැයක් විදිහටයි.', 'published', '6', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-receipt-printer-en-si', 'doc-receipt-printer', 'si', (SELECT id FROM docs_categories WHERE slug='hardware'), 'receipt-printer', 'රිසිට්පත් මුද්‍රණ යන්ත්‍රය සකසමු', 'කඩදාසි පළල, මුදල් ලාච්චුව සහ භාෂා පරීක්ෂා කරන්න.', 'Windows තුළ පරීක්ෂණ පිටුවක් මුද්‍රණය කරන්න. ඉන්පසු CB POS තුළ එම යන්ත්‍රය තෝරා **58 mm** හෝ **80 mm** රෝලට ගැළපෙන පළල සකසන්න. ලාච්චුව යන්ත්‍රයට සම්බන්ධ නම් මුද්‍රණයේදී විවෘත වීම පරීක්ෂා කරන්න. සිංහල සහ දෙමළ නම් සහිත රිසිට්පතක් මුද්‍රණය කර අකුරු හා එකතුව බලන්න.

## 14.5 පිටුව 4 · හාඩ්වෙයාර් (ප්‍රින්ටර්, ලාච්චුව සහ කිරුම් යන්ත්‍ර)

ඔයාගේ කවුන්ටරේට ගැළපෙන විදිහට තර්මල් රිසිට් ප්‍රින්ටරය සම්බන්ධ කරන්න: Windows / System Spooler (ඩ්‍රයිවර් දාපු ප්‍රින්ටර් වලට ලේසිම විදිහ), නෙට්වර්ක් IP (Ethernet තර්මල් ප්‍රින්ටර්), හෝ USB කෙලින්ම . VAT බදු ඉන්වොයිසි සහ වාර්තා වලට වෙනම A4 ප්‍රින්ටරයක් දාන්න, 80mm හෝ 58mm කඩදාසි පළල, ස්වයංක්‍රීය ප්‍රින්ට් සහ පිටපත් ගණන (1–5) තෝරන්න; CB POS ඇරියට පස්සේ USB කේබල් එක ගැහුවා නම් ප්‍රින්ටර් ලිස්ට් එක රිෆ්‍රෙෂ් කරන්න ඔබන්න.

කැපීම & ලාච්චුව යටතේ, අර්ධ හෝ සම්පූර්ණ කැපීම, කැපීමට කලින් හිස් රේඛා, මුදල් ගෙවීම් වලට විතරක් ලාච්චුව ඇරෙන එක, සහ ලාච්චු පින් එක ( Pin 2 හෝ Pin 5 ) සකසන්න. කිරුම් යන්ත්‍රය යටතේ, සුපර්මාර්කට් කිරුම් ස්ටිකර් බාර්කෝඩ් වල ඉලක්කම් 2ක උපසර්ගය සහ දශම ස්ථාන දාන්න — එතකොට ග්‍රෑම් ගණන් සහ මිල කෙලින්ම කාට් එකට එනවා. කඩේ අරින්න කලින් ටෙස්ට් ප්‍රින්ට් සහ ලාච්චුව අරින්න ඔබලා බලන්න.

## 14.4 පිටුව 5 · රිසිට් (සජීවී පෙරදසුන)

පාරිභෝගිකයන්ට දෙන්න ආඩම්බර හිතෙන ලස්සන රිසිට් හදාගන්න — හැම වෙනස්කමක්ම දකුණු පැත්තේ තියෙන 58mm හෝ 80mm සජීවී පෙරදසුනේ එකපාරටම පේනවා. පැහැදිලි කළු-සුදු කඩේ ලාංඡනයක් දාන්න, ආදරණීය ශීර්ෂ සහ පාද පෙළ ලියන්න, එකම අයිතම එක පේළියකට එකතු කරන්න, ඉන්වොයිස් බාර්කෝඩ්, VAT/SSCL විස්තර, WhatsApp හෝ වෙබ් QR කේතයක් දාන්න, සහ වගකීම් කාඩ් ඉබේම ප්‍රින්ට් වෙනවද, අහලා ප්‍රින්ට් කරනවද නැත්නම් ඕෆ් කරනවද කියලා තෝරන්න.

සිංහල සහ දෙමළ අකුරු ස්වභාවයෙන්ම ඉංග්‍රීසි අකුරු වලට වඩා උසට සහ පළලට එන නිසා, CB POS විශේෂ රිසිට් අකුරු තේරීම් දෙනවා: 58mm සහ 80mm කොළ වල සමබරව පැහැදිලිව පේන්න Clear (Noto Sans) , පේළියකට 26% ක් දක්වා වැඩියෙන් අකුරු දාන්න පුළුවන් සිහින් Compact (Yaldevi) , සහ Windows Nirmala UI (ඒක install කරලා තියෙන Windows පරිගණක වල විතරක් පේනවා).', 'published', '7', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-scale-labels-en-si', 'doc-scale-labels', 'si', (SELECT id FROM docs_categories WHERE slug='hardware'), 'scale-labels', 'තරාදියේ බාර්කෝඩ් ලේබල් කියවීම', 'බර මුද්‍රණය කරන තරාදියක ලේබලය කවුන්ටරයේ ස්කෑන් කරන්න.', '## භාණ්ඩය සකසන්න

තරාදියේ සහ CB POS තුළ එකම PLU අංකය භාවිත කරන්න. ඒකකය **kg** ලෙස තෝරා කිලෝවක මිල ඇතුළත් කරන්න. ලේබලය හරහා බර ලැබෙන නිසා තරාදිය පරිගණකයට සම්බන්ධ කළ යුතු නැත.

## ලේබලයක් පරීක්ෂා කරන්න

උදාහරණයේ `21` ආරම්භය, `1024` භාණ්ඩ අංකය සහ `02350` ග්‍රෑම් අගය බලන්න. කිලෝව රු. 260 නම් කිලෝ 2.350ට එකතුව රු. 611 යි. ස්කෑන් කළ පසු නම, බර හා මිල සසඳන්න.

## 14.5 පිටුව 4 · හාඩ්වෙයාර් (ප්‍රින්ටර්, ලාච්චුව සහ කිරුම් යන්ත්‍ර)

ඔයාගේ කවුන්ටරේට ගැළපෙන විදිහට තර්මල් රිසිට් ප්‍රින්ටරය සම්බන්ධ කරන්න: Windows / System Spooler (ඩ්‍රයිවර් දාපු ප්‍රින්ටර් වලට ලේසිම විදිහ), නෙට්වර්ක් IP (Ethernet තර්මල් ප්‍රින්ටර්), හෝ USB කෙලින්ම . VAT බදු ඉන්වොයිසි සහ වාර්තා වලට වෙනම A4 ප්‍රින්ටරයක් දාන්න, 80mm හෝ 58mm කඩදාසි පළල, ස්වයංක්‍රීය ප්‍රින්ට් සහ පිටපත් ගණන (1–5) තෝරන්න; CB POS ඇරියට පස්සේ USB කේබල් එක ගැහුවා නම් ප්‍රින්ටර් ලිස්ට් එක රිෆ්‍රෙෂ් කරන්න ඔබන්න.

කැපීම & ලාච්චුව යටතේ, අර්ධ හෝ සම්පූර්ණ කැපීම, කැපීමට කලින් හිස් රේඛා, මුදල් ගෙවීම් වලට විතරක් ලාච්චුව ඇරෙන එක, සහ ලාච්චු පින් එක ( Pin 2 හෝ Pin 5 ) සකසන්න. කිරුම් යන්ත්‍රය යටතේ, සුපර්මාර්කට් කිරුම් ස්ටිකර් බාර්කෝඩ් වල ඉලක්කම් 2ක උපසර්ගය සහ දශම ස්ථාන දාන්න — එතකොට ග්‍රෑම් ගණන් සහ මිල කෙලින්ම කාට් එකට එනවා. කඩේ අරින්න කලින් ටෙස්ට් ප්‍රින්ට් සහ ලාච්චුව අරින්න ඔබලා බලන්න.', 'published', '8', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-backup-and-restore-en-si', 'doc-backup-and-restore', 'si', (SELECT id FROM docs_categories WHERE slug='backup-restore'), 'backup-and-restore', 'දත්ත උපස්ථ කිරීම සහ නැවත ලබාගැනීම', 'පරිගණකය අක්‍රිය වුවත් දත්ත ලබාගත හැකි බව කලින් පරීක්ෂා කරන්න.', 'උපස්ථය සහ මුරපදය වෙන වෙනම ආරක්ෂිතව තබන්න. වෙනත් පරිගණකයක **Restore** තෝරා ගොනුව සහ මුරපදය ලබා දෙන්න. අවසන් බිල්පත හා තොග වාර්තාව සසඳන්න. පරීක්ෂණයට සජීවී දත්ත මත ගොනුව ලියන්න එපා.

## 14.7 පිටුව 9 · දත්ත ආරක්ෂාව (බැකප්, රිස්ටෝර් සහ අපනයනය)

අවුරුදු ගාණක ව්‍යාපාරික දත්ත රකින්න ටැබ් හතරක් තියෙනවා: බැකප් (බැකප් හදන්න, පරණ ඒවා ක්ලීන් කරන්න, මකන්න සහ එන්ක්‍රිප්ට් කරපු කඩේ බැකප් මුරපදය සෙට් කරන්න), රිස්ටෝර් (රිස්ටෝර් කරන්න කලින් ෆයිල් එකයි මුරපදයයි තහවුරු කරන්න, ඊට කලින් ඉබේම ආරක්ෂිත ස්නැප්ෂොට් එකක් සේව් වෙනවා), නඩත්තුව (දත්ත ගබඩාවේ ප්‍රමාණය බලන්න, SQLite VACUUM ඔප්ටිමයිස් කරන්න සහ අඛණ්ඩතාවය චෙක් කරන්න), සහ දත්ත අපනයනය (භාණ්ඩ, පාරිභෝගිකයෝ හෝ විකුණුම් Excel .xlsx හෝ CSV වලට සේව් කරන්න).

## 15.2 එන්ක්‍රිප්ට් කළ 3-2-1 බැකප් ක්‍රමය

පරණ 3-2-1 නීතිය අනුගමනය කරන්න — දත්තවල කොපි තුනක්, වෙනස් ගබඩා මාධ්‍ය දෙකක, එක කොපියක් කඩෙන් පිටත. CB POS එකෙන් මේක හරිම ලේසියෙන් කරන්න පුළුවන්:

- කඩේට එක බැකප් මුරපදයක් සෙට් කරන්න: සැකසුම් → දත්ත ආරක්ෂාව → බැකප් යටතේ මතක තියාගන්න පුළුවන් ශක්තිමත් මුරපදයක් දාන්න. අතින් හදන බැකප් , CB POS වහද්දී හැදෙන ස්වයංක්‍රීය බැකප් , සහ රිස්ටෝර් කරන්න කලින් හැදෙන ආරක්ෂිත ස්නැප්ෂොට් යන ඔක්කොම එන්ක්‍රිප්ට් වෙන්නේ මේ එක මුරපදයෙනුයි. ඒක ලියලා ආරක්ෂිත තැනක තියාගන්න — ඒක නැතුව CeyByte එකටවත් ඔයාගේ එන්ක්‍රිප්ට් බැකප් එකක් අරින්න බෑ.

- වහද්දී ස්වයංක්‍රීය බැකප් ඔන් කරලා තියන්න: සැකසුම් → සිස්ටම් එක → බැකප් යටතේ වහනකොට ස්වයංක්‍රීයව බැකප් කරන්න ටික් කරලා අලුත් බැකප් 14–30 ක් තියාගන්න. බැකප් ෆෝල්ඩරය Google Drive හෝ OneDrive ෆෝල්ඩරයකට දැම්මොත්, කඩෙන් පිටත කොපිය හැමදාම හවස ඉබේම හැදෙනවා.

- සතියකට සැරයක් පෙන් ඩ්‍රයිව් එකකට ගෙදර ගෙනියන්න: හැම ඉරිදා රෑකම දැන් බැකප් එකක් හදන්න ඔබලා, අලුත්ම එන්ක්‍රිප්ට් ෆයිල් එක USB පෙන් ඩ්‍රයිව් එකකට කොපි කරලා ගෙදර තියන්න — කවුන්ටරේ ළඟම නෙවෙයි.

- රිස්ටෝර් කරන්න කලින් තහවුරු කරන්න: අලුත් පරිගණකයක් දානවද? CB POS install කරලා, සැකසුම් → දත්ත ආරක්ෂාව → රිස්ටෝර් ගිහින් බැකප් ෆයිල් එක තෝරලා, මුලින්ම බැකප් එක තහවුරු කරන්න ඔබලා ෆයිල් එකයි මුරපදයයි හරිද කියලා බලන්න. ඊට පස්සේ බැකප් එක රිස්ටෝර් කරන්න ඔබන්න. ඕනම දෙයක් මකලා දාන්න කලින් දැනට තියෙන දත්තවල ආරක්ෂිත කොපියක් ඉබේම සේව් වෙනවා.

- මාසෙකට සැරයක් නඩත්තු කරන්න: මාසෙකට සැරයක් නඩත්තුව ටැබ් එක ඇරලා, දත්ත ගබඩාවේ ප්‍රමාණය බලන්න, අඛණ්ඩතාවය චෙක් කරන්න (කිසිම හානියක් නෑ කියලා තහවුරු කරන්න), සහ සෙවුම් හැමදාම වේගවත්ව තියාගන්න දත්ත ගබඩාව ඔප්ටිමයිස් කරන්න (VACUUM) ඔබන්න.

කරන්ට් ගියත් කිසිම බයක් නෑ: සැකසුම් → විශේෂාංග යටතේ විදුලි ඇනහිටීම් ස්වයං-සුරැකුම ඔන් කරලා තියන්න (කඩේ පෙරසැකසුම් 8 ම මේක පෙරනිමියෙන් ඔන්). කැෂියර් අයිතම 25ක් බිලට දාලා ඉද්දී කරන්ට් ගියත්, ආපහු පරිගණකය ඔන් කරලා CB POS ඇරියම අවසන් නොකරපු බිල එහෙමම තියෙනවා. මේන් පීසී එකට 650VA–1000VA UPS එකක් දැම්මොත් හාඩ්වෙයාර් ආරක්ෂා වෙලා පොඩි කරන්ට් යාම් වලදීත් වැඩ නවතින්නේ නෑ.', 'published', '9', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-lan-sync-or-network-mode-en-si', 'doc-lan-sync-or-network-mode', 'si', (SELECT id FROM docs_categories WHERE slug='multiple-tills'), 'lan-sync-or-network-mode', 'LAN Sync හෝ PostgreSQL තෝරාගැනීම', 'කවුන්ටර කිහිපයකට දත්ත හුවමාරු කරන ක්‍රම දෙක සසඳන්න.', 'සම්බන්ධතාව බිඳුණු විටත් වෙන වෙනම බිල් කිරීමට අවශ්‍ය නම් LAN Sync බලන්න. මධ්‍යගත PostgreSQL සේවාදායකයක් භාවිත කරන විට ජාලය හා සේවාදායක උපස්ථ වෙනම සැලසුම් කරන්න.

## 15.1 ඔයාට ගැළපෙන ක්‍රමය තෝරන්න: තනියම vs LAN සින්ක් vs PostgreSQL

තීරණ සාධකය / තනියම (පරිගණක 1) / LAN සින්ක් (ටර්මිනල් 2–5 ට නිර්දේශිතයි) / PostgreSQL නෙට්වර්ක් ක්‍රමය

වඩාත් ගැළපෙන්නේ / තනි කවුන්ටර කඩයක් හෝ පොඩි ස්ටෝල් එකක් / එකම රවුටර් හෝ ස්විච් එකක කවුන්ටර් 2–5 / IT සහාය තියෙන සුපර්මාර්කට් හෝ කවුන්ටර් 5+

දත්ත තියෙන්නේ කොහෙද / ලෝකල් SQLite ( cbpos.db ) / හැම පරිගණකයේම ලෝකල් SQLite, ඉබේම සින්ක් වෙනවා / එකම ප්‍රධාන PostgreSQL සර්වරයක (port 5432 )

රවුටරය හෝ Wi-Fi නැති වුණොත් / කිසිම බලපෑමක් නෑ (100% ඔෆ්ලයින්) / බිල් දාන එක දිගටම කරන්න පුළුවන්. LAN එක ආපු ගමන් ඉබේම සින්ක් වෙනවා / සර්වර් සම්බන්ධතාවය එනකම් ටර්මිනල් නවතිනවා

භාණ්ඩ සහ විශේෂාංග වෙනස් කිරීම / සම්පූර්ණ අවසර / මේන් පීසී (Hub) එකෙන් විතරයි; ආරක්ෂාවට අනිත් ටර්මිනල් කියවීමට විතරයි / අවසර තියෙන ඕනම Admin හෝ Manager පරිගණකයකින්

සකසන මහන්සිය සහ Port එක / බිංදුවයි — දාපු ගමන් වැඩ / විනාඩි 5ක් වගේ · පෙරනිමි port 5555 + Shared Secret / PostgreSQL දාන්න ඕන · port 5432 + මයිග්‍රේෂන් ටැබ්

## LAN සින්ක් සකසන විදිහ (Port 5555 )

- ප්‍රධාන පරිගණකයේ සැකසුම් → නෙට්වර්ක් → LAN සින්ක් අරින්න. මේන් පීසී (Hub) තෝරන්න, එහි ලෝකල් IP ලිපිනය සහ port එක (පෙරනිමිය 5555 ) ලියාගෙන, ශක්තිමත් ෂෙයාර් කරපු රහසක් (Shared Secret) දාන්න.

- අනිත් හැම ටර්මිනලයකම ටර්මිනල් (මේන් එකට සම්බන්ධ වෙනවා) තෝරන්න, අනන්‍ය ටර්මිනල් අංකයක් දෙන්න (උදා: TILL-2 — කැපිටල් අකුරු, අංක හෝ ඩෑෂ් 2–16), IP:5555 දාන්න, සහ ඒ හරියටම සමාන Shared Secret එකම පේස්ට් කරන්න.

- සින්ක් සම්බන්ධතාවය ටෙස්ට් කරන්න ඔබන්න, හැම වෙනස්කමක්ම සුරකින්න ඔබලා පරිගණක දෙකම රීස්ටාර්ට් කරන්න.

- ඇහුවොත්, ඔයාගේ Private කඩේ නෙට්වර්ක් එකේ Windows Firewall එක හරහා port 5555 වලට ඉඩ දෙන්න.

- ටර්මිනල් පරිගණකයක් මාරු කළාද? මේන් පීසී එකේ ලියාපදිංචි ටර්මිනල්ස් ලැයිස්තුවෙන් ID නිදහස් කරන්න… ඔබන්න. මේන් පීසී එක මාරු කළාද? අලුත් hub එකට සම්බන්ධ වෙන්න ටර්මිනලයේ විශ්වාස කරපු මේන් පීසී එක අමතක කරන්න ඔබන්න.

## PostgreSQL වලට මාරු වෙන විදිහ (Port 5432 )

- ඔයාගේ ප්‍රධාන සර්වර් පරිගණකයේ PostgreSQL install කරලා හිස් දත්ත ගබඩාවක් සහ ලොගින් පරිශීලකයෙක් හදන්න.

- සැකසුම් → නෙට්වර්ක් → සර්වර් අරින්න. සර්වර් IP එක, Port එක ( 5432 ), දත්ත ගබඩාවේ නම, පරිශීලක නම සහ මුරපදය දාලා සම්බන්ධතාවය ටෙස්ට් කරන්න ඔබන්න.

- මයිග්‍රේෂන් ටැබ් එකට ගිහින් එක සැරයක් ලෝකල් දත්ත සර්වරයට අප්ලෝඩ් කරන්න run කරන්න — භාණ්ඩ, පාරිභෝගිකයෝ, තොග සහ විකුණුම් ඉතිහාසය ආරක්ෂිතව මාරු වෙනවා.

- ක්‍රමය ටැබ් එක නෙට්වර්ක් වලට මාරු කරලා, හැම වෙනස්කමක්ම සුරකින්න ඔබලා CB POS රීස්ටාර්ට් කරන්න. අනිත් හැම කවුන්ටරයක්ම ඒ සර්වර් ලිපිනයටම සම්බන්ධ කරන්න.

හැම ටර්මිනලයකටම අනන්‍ය ටර්මිනල් අංකයක් දෙන්න: LAN සින්ක් හෝ PostgreSQL කොයි එක පාවිච්චි කළත්, හැම කවුන්ටරයකටම වෙනම ටර්මිනල් අංකයක් (උදා: MAIN , TILL-2 , TILL-3 ) දෙන්න. ලේඛන සහ නෙට්වර්ක් පිටු දෙක ඉබේම සින්ක් වෙන නිසා, සාමාන්‍ය රිසිට් වලටයි VAT බදු ඉන්වොයිසි වලටයි කවදාවත් එකම අංකය දෙපාරක් වැටෙන්නේ නෑ.', 'published', '10', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-smartscreen-en-ta', 'doc-smartscreen', 'ta', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'smartscreen', 'Windows SmartScreen எச்சரிக்கையைச் சரிபார்ப்பது எப்படி?', 'நிறுவும் முன் கோப்பின் மூலத்தையும் SHA-256 மதிப்பையும் சரிபார்க்கவும்.', '## ஏன் எச்சரிக்கை வருகிறது?

புதிய அல்லது டிஜிட்டல் கையொப்பம் இல்லாத கோப்பை Windows அடையாளம் காணாமல் இருக்கலாம். எச்சரிக்கையை மட்டும் வைத்து கோப்பு பாதுகாப்பானதா என முடிவு செய்ய முடியாது.

## கோப்பை ஒப்பிடுங்கள்

[வெளியீட்டுப் பக்கத்தில்](/ta/releases/) உங்கள் பதிப்பைத் தேர்ந்தெடுக்கவும். பதிவிறக்கிய கோப்புறையில் PowerShell திறந்து `Get-FileHash .\{{installer}} -Algorithm SHA256` இயக்கவும்.

முழு மதிப்பையும் வெளியீட்டுப் பக்கத்திலுள்ள மதிப்புடன் ஒப்பிடவும். பொருந்தாவிட்டாலோ மூலம் தெரியாவிட்டாலோ நிறுத்தவும். அதிகாரப்பூர்வ கோப்பை உறுதிசெய்த பிறகே **More info** பகுதியில் பெயரைப் பார்த்துத் தொடரவும். Windows பாதுகாப்பை அணைக்க வேண்டாம்.', 'published', '1', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-first-login-en-ta', 'doc-first-login', 'ta', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'first-login', 'முதல் உள்நுழைவும் பணியாளர் கணக்குகளும்', 'கடை விவரங்களைப் பதிவிடும் முன் நிர்வாகியின் PIN எண்ணையும் அனுமதிகளையும் அமைக்கவும்.', '## முதல் நாளில்

பயிற்சிக்கு மட்டும் Demo தரவைப் பயன்படுத்தவும். விற்பனைக்கு வெற்றுத் தரவுத்தளத்துடன் தொடங்கவும். ஆரம்ப PIN இன்னும் செயல்பட்டால் **Users & Roles** பகுதியில் உங்கள் கணக்கைத் திறந்து உடனே மாற்றவும். ஒவ்வொரு காசாளருக்கும் தனிக் கணக்கு கொடுக்கவும்.

## தினமும் காலை உள்நுழைவது

- மும்மொழி வரவேற்பு: Welcome / ආයුබෝවන් / வணக்கம் ன்னு காட்டும்; அதனால எல்லா ஊழியர்களுக்கும் முதல் வினாடியிலிருந்தே பழக்கமா இருக்கும்.

- PIN உள்ளீட்டுக் கட்டம்: கீபோர்டுல உங்க 4–6 இலக்க PIN-ஐ டைப் பண்ணி Enter அழுத்துங்க. ஒவ்வொரு PIN-உம் ஒரே ஒரு ஆளுக்கு மட்டும் — பட்டியல்ல இருந்து பயனர் பேரைத் தேட வேண்டியதில்லை.

- திரை நம்பர் பேட்: டச்ஸ்கிரீனுக்கு ரொம்ப வசதி. 0–9 எண்களைத் தட்டி, C கொண்டு அழிச்சு, Enter அழுத்தி உள்ளே போங்க.

- லாக்அவுட் & நிறுத்திய பில் பாதுகாப்பு: பலமுறை தப்பான PIN போட்டா எத்தனை வாய்ப்பு பாக்கி இருக்குன்னு காட்டி, கொஞ்ச நேரம் டில்லை லாக் பண்ணிடும். வண்டியில பொருட்கள் இருக்கும்போது லாக் அவுட் பண்ணினா, அந்த பில்லை CB POS தானாவே நிறுத்தி வச்சிடும்; F7 மூலம் திரும்ப எடுக்க அதோட பில் எண்ணையும் காட்டும்.

மஹரகம கடைல ஒரு சாதாரண திங்கட்கிழமை காலை: நீங்க காலை 7:45-க்கு கடைக்கு வந்து PC-ஐ ஆன் பண்ணி, உங்க 4-இலக்க நிர்வாகி PIN-ஐ போட்டு நேத்தைய க்ளோசிங் கணக்கைப் பாக்குறீங்க. 8:00 மணிக்கு காஷியர் அவங்க சொந்த PIN-ல உள்நுழையுறாங்க. மதியம் 1:00 மணிக்கு சாப்பாட்டு நேர மாற்றத்துல ஒரு வாடிக்கையாளர் இன்னும் சாமான் எடுத்துக்கிட்டு இருக்கும்போது லாக் அவுட் பண்ணினா கூட, அந்த வண்டி தானாவே நிலுவை பில்லா சேவ் ஆகிடும் — ஒண்ணும் காணாம போகாது.

தனித்தனி PIN ஏன் முக்கியம்: முதல் வாரம் ஒரே நிர்வாகி PIN-ஐ எல்லாரும் பகிர்ந்துக்குறது ஈசியா தோணும்; ஆனா பணப்பெட்டியில காசு குறைஞ்சாலோ, வித்தியாசமான தள்ளுபடி நடந்தாலோ அப்பதான் பிரச்சினை தெரியும். அத்தியாயம் 13-ல தனி PIN உருவாக்க ரெண்டே நிமிஷம் தான்; அது இருந்தா ஒவ்வொரு பில், ரத்து, காசு எடுப்பு எல்லாத்துலயும் உண்மையான ஆள் பேர் பதிவாகும்.

இணைப்பு: கடை விவரங்கள் ரசீது & VAT விலைப்பட்டியல் (அத். 11) -ல பிரிண்ட் ஆகும் · பிரிண்டர்கள் POS பில்லிங் (அத். 3) மற்றும் லேபிள் பிரிண்ட் (அத். 5) -க்கு உதவும் · தனி PIN-கள் பயனர்கள் & பதவிகள் (அத். 13) -ல நிர்வகிக்கப்படும்.

## 13.1 பணியாளர் கணக்குகள், இயல்பான ரோல்கள் & அனுமதிகள்

ஒவ்வொரு உரிமையாளர், சூப்பர்வைசர், கேஷியருக்கும் தனி கணக்கு உருவாக்குங்க. ஒரு பணியாளர் வேலையை விட்டுப் போனா, அந்தக் கணக்கை நீக்காம செயலற்றதாக்குங்க (Deactivate) — அப்பதான் அவங்க போட்ட பழைய ரசீது, ஷிப்ட் முடிவு, சரக்குப் பதிவுகள் எல்லாம் தணிக்கைக்காகப் பாதுகாப்பா இருக்கும்.

CB POS பாதுகாப்பு விதிகளைத் தானாகவே கடைப்பிடிக்கும். ஆக்டிவா இருக்கிற ஒவ்வொரு பயனருக்கும் தனித்துவமான PIN கட்டாயம் — அதனால ஒரு PIN எப்பவும் ஒரே நபரைத்தான் குறிக்கும். பழைய பணியாளரைத் திரும்ப ஆக்டிவ் ஆக்கும்போது புது PIN கேட்கும். தெரியாம நீங்களே லாக்அவுட் ஆகிறதைத் தடுக்க, கடைசி ஆக்டிவ் Admin கணக்கை நீக்கவோ ரோல் குறைக்கவோ விடாது. யாரும் தங்களோட சொந்த ரோலை மாத்தவோ, தங்களுக்கு இல்லாத அனுமதியை அடுத்தவங்களுக்குக் கொடுக்கவோ முடியாது.

## ரோல் ஒப்பீட்டு அட்டவணை

கீழ இருக்கிற மூன்று இயல்பான ரோல்களோட தொடங்குங்க; கடை வளரும்போது ரோல் மேலாண்மையில புது ரோல்களையும் (உதா: Storekeeper , Accountant ) உருவாக்கிக்கலாம்.

செயல்பாட்டுப் பிரிவு / Admin / Manager / Cashier

விற்பனை, ஸ்கேன், நிறுத்து & மீட்டெடு / உண்டு / உண்டு / உண்டு

சொந்த ஷிப்ட் திற, பணம் உள்ளே/வெளியே, மூடு / உண்டு / உண்டு / உண்டு

பில் ரத்து, ரீஃபண்ட் & விலை மாற்றம் / உண்டு / உண்டு (PIN அனுமதி) / மேலாளர் PIN தேவை

பழைய ஷிப்ட்டைக் கட்டாயமாக முடிக்க (> 24 மணி) / உண்டு / உண்டு / இல்லை

சரக்கு, PO, GRN & சரக்கு எண்ணிக்கை / முழு அணுகல் / செயல்பாட்டு அணுகல் / பார்ப்பதற்கு மட்டும் (ஆன் செய்தா)

உத்தரவாதக் கோரிக்கை & சப்ளையர் RMA / முழு அணுகல் / முழு அணுகல் / கவுன்டர்ல F9 சரிபார்ப்பு

விற்பனை & சரக்கு அறிக்கைகள் / உண்டு / உண்டு / இயல்புநிலையா தடை

லாபம் & நஷ்ட, கோரிக்கை செலவு அறிக்கைகள் / உண்டு / விருப்பப்படி (அனுமதி) / இல்லை

அமைப்புகள், பேக்அப், பயனர்கள் & ரோல்கள் / முழுக் கட்டுப்பாடு / இல்லை (அனுமதி கொடுத்தா தவிர) / இல்லை', 'published', '2', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-first-sale-en-ta', 'doc-first-sale', 'ta', (SELECT id FROM docs_categories WHERE slug='getting-started'), 'first-sale', 'முதல் விற்பனைப் பில்லை உருவாக்குவது எப்படி?', 'பொருளை ஸ்கேன் செய்வதிலிருந்து மீதிப் பணம் கொடுப்பது வரையிலான படிகள்.', 'ஷிப்டைத் தொடங்கி விலை தெரிந்த ஒரு பொருளைத் தேர்வு செய்யுங்கள். பணம் பெற்றதை உறுதி செய்யும் முன் அளவு, தள்ளுபடி மற்றும் மொத்தத்தைப் பாருங்கள்.

## ஸ்கேன் முதல் ரசீது வரை பில் போடுறது

- ஸ்கேன் அல்லது தேடுங்க: பொருளை ஸ்கேன் பண்ணுங்க இல்லேன்னா பேர்ல சில எழுத்துக்களை டைப் பண்ணி Enter அழுத்துங்க. பருப்பு, சீனி, காய்கறி மாதிரி எடை பொருட்களுக்கு கேட்கும்போது சரியான எடையைப் போடுங்க.

- சிறப்புப் பொருள் கேள்விகள்: மருந்தக தொகுதிப் பொருளுக்கு காலாவதி & MRP காட்டி சரியான தொகுதியைக் கேட்கும். தொடர் எண் கொண்ட பொருளுக்கு IMEI / தொடர் எண் கேட்கும். வயது கட்டுப்பாட்டு பொருளுக்கு விரைவு உறுதிப்படுத்தல் கேட்கும்.

- வரிசைகளை வேகமா மாத்துங்க: அளவு மாற்ற F4 , வரிசை தள்ளுபடிக்கு Ctrl+L , பில் தள்ளுபடிக்கு Ctrl+B , விலை மாற்ற Ctrl+P (நிலையான MRP பொருட்களுக்குத் தானா தடுக்கப்படும்), குறிப்பு சேர்க்க Ctrl+N , வரிசையை நீக்க Ctrl+Backspace , தப்பித்தவறி நீக்கினதைத் திரும்ப எடுக்க Ctrl+Z .

- கட்டணம் வாங்குங்க: கட்டணத் திரையைத் திறக்க F5 அல்லது F10 அழுத்துங்க — அமைப்புகள்ல ஆன் பண்ணியிருந்தா விரைவு பண முடிப்புக்கு F12 அழுத்துங்க.

## முக்கிய கவுண்டர் ஷார்ட்கட்கள் (எல்லாம் பார்க்க F1 )

விசை / செயல்

F1 / கவுண்டர் கீபோர்ட் ஷார்ட்கட் பட்டியல்

F2 / வாடிக்கையாளர் தேர்வு / மாற்றம்

F3 / மேம்பட்ட பொருள் தேடல்

F4 / தேர்ந்தெடுத்த வரிசை அளவு மாற்றம்

F5 / F10 / கட்டணத் திரையைத் திற

F6 / இப்ப இருக்கிற பில்லை நிறுத்தி வை (Hold)

F7 / நிறுத்திய பில்லை மீட்டெடு (Recall)

F8 / பணப்பெட்டியைத் திற

F9 / உத்தரவாத சரிபார்ப்பு தேடல்

F11 / தினசரி விலைப் பலகை (ஆன் இருந்தா)

F12 / விரைவு பண முடிப்பு (கட்டணத் திரையில்: விற்பனை முடி)

Ctrl+Alt+C / உள்ளமைந்த கணிப்பான் (Calculator)

## நிறுத்திய பில் vs. புரோஃபார்மா vs. கடன் விற்பனை — எதை எப்ப போடணும்?

கவுண்டர் சூழ்நிலை / இதைப் பயன்படுத்துங்க / ஸ்டாக் குறையுமா? / பணம் வாங்குறோமா? / அப்புறம் எங்க பார்க்கலாம்

மத்தவங்க காத்திருக்கும்போது வாடிக்கையாளர் சீனி எடுக்கப் போயிருக்காரு / நிறுத்து ( F6 ) / இல்லை — வண்டி நிறுத்தி மட்டும் வச்சிருக்கு / இல்லை / கவுண்டர்லயே மீட்டெடு ( F7 ) அழுத்துங்க

பள்ளிக்கூடம், ஆஃபீஸ், கான்ட்ராக்டர் எழுத்துப்பூர்வ விலை மதிப்பீடு கேட்குறாங்க / புரோஃபார்மா இன்வாய்ஸ் / இல்லை — விலை மதிப்பீடு மட்டும் / இல்லை / ஆவணங்கள் → நேரா விற்பனையா மாத்தலாம் (அத். 11)

நம்பிக்கையான வழக்கமான வாடிக்கையாளர் மாசக் கடைசியில கொடுக்கிறதா சாமான் எடுத்துட்டு போறாரு / கடன் விற்பனை / ஆம் — விற்பனை முடிஞ்சது / வாடிக்கையாளர் பாக்கியில பதியும் / வாடிக்கையாளர்கள் கடன் லெட்ஜர் & ஸ்டேட்மெண்ட் (அத். 8)

## பிரித்துக் கட்டணம், புள்ளிகள் & VAT வரி விலைப்பட்டியல்

- கட்டண முறை & பிரித்துப் போடுதல்: முறையைத் தேர்ந்தெடுத்து, தொகையைப் போட்டு கட்டணம் சேர் (↵) கிளிக் பண்ணுங்க. உதாரணமா Rs. 4,500 பில்லுக்கு கார்டும் பணமுமா பிரிச்சுக் கட்டுறாங்களா? முதல்ல Rs. 2,000 கார்டு சேருங்க — CB POS உடனே மீதம்: Rs. 2,500.00 ன்னு காட்டும். பணம் இல்லாத முறைகள் பில் தொகைக்கு மேல போகாம தானா தடுக்கப்படுறதால, கார்டுக்கோ கடன் கணக்குக்கோ தப்பா அதிகமா வசூலிக்க முடியாது.

- விசுவாச புள்ளிகள் கழிவு: வாடிக்கையாளர் தேர்ந்தெடுக்கப்பட்டு, விசுவாச புள்ளிகள் ஆன்ல இருந்தா, புள்ளிகளைப் பயன்படுத்து கிளிக் பண்ணி அவங்க புள்ளி மதிப்பை பில்லுல இருந்து நேரா கழிக்கலாம்.

- VAT வரி விலைப்பட்டியல் விருப்பம்: VAT பதிவு செஞ்ச வணிக வாங்குபவர்களுக்கு, அதிகாரப்பூர்வ VAT வரி விலைப்பட்டியல் வெளியிட டிக் பண்ணி அவங்க பெயர், முகவரி, 9-இலக்க TIN போடுங்க (அத்தியாயம் 11-ல முழு விவரம் இருக்கு).

- முடி & பிரிண்ட்: மீதம் 0.00 ஆனதும் விற்பனை முடி (F12) கிளிக் பண்ணுங்க. மீதித் தொகை தெளிவா தெரியும், ரசீது பிரிண்ட் ஆகும், பணப்பெட்டி திறக்கும். பிரிண்டர்ல சின்ன கோளாறு வந்தாலும் சேவ் ஆன விற்பனை எப்பவும் போகாது.', 'published', '3', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-keyboard-shortcuts-en-ta', 'doc-keyboard-shortcuts', 'ta', (SELECT id FROM docs_categories WHERE slug='cashiering'), 'keyboard-shortcuts', 'காசாளருக்கான விசைப்பலகைக் குறுக்குவழிகள்', 'விற்பனைத் திரையில் பயன்படும் விசைகளின் பட்டியல்.', 'முதலில் ஒரு பொருளைத் தேடி அளவை மாற்றி பணம் பெறும் திரையைத் திறக்கப் பழகுங்கள். உங்கள் பதிப்பின் பட்டியலைப் பார்க்க **F1** அழுத்தவும்.

## 17.1 எல்லா விசைப்பலகை குறுக்குவழிகள் அட்டவணை

விற்பனைத் திரையில எப்ப வேணும்னாலும் F1 அழுத்தினா இதே பட்டியல் CB POS உள்ளேயே தெரியும்.

குறுக்குவழி / விற்பனைச் செயல்

F1 / விசைப்பலகை குறுக்குவழிகள் உதவித் திரை

F2 / வாடிக்கையாளரைத் தேர்ந்தெடு

F3 / மேம்பட்ட பொருள் தேடல்

F4 / தேர்ந்தெடுத்த வரிசை அளவை மாத்து

F5 / பணம் செலுத்துதலை செயல்படுத்து (எல்லா முறைகளும்)

F6 / தற்போதைய பில்லை வைத்திரு / இடைநிறுத்து

F7 / இடைநிறுத்திய பில்லை மீட்டு

F8 / பணப்பெட்டியைத் திற

F9 / உத்தரவாத சரிபார்ப்பு & தேடல்

F10 / பணம் செலுத்துதலை செயல்படுத்து (மாற்று விசை)

F11 / விலைப் பலகை (தினசரி விலைகள்)*

F12 / வேக மூடல் (உடனடி காசு விற்பனை)

Shift + F1 / CB POS பற்றி & உதவி (அமைப்புகள் தலைப்பு)

குறுக்குவழி / கார்ட் & திருத்தச் செயல்

Ctrl + B / பில் தள்ளுபடி போடு

Ctrl + L / பொருள் (வரி) தள்ளுபடி போடு

Ctrl + P / தேர்ந்தெடுத்த பொருள் விலையை மாற்று

Ctrl + Backspace / தேர்ந்தெடுத்த வரியை நீக்கு

Ctrl + N / தேர்ந்தெடுத்த வரிக்குக் குறிப்பு சேர்

Ctrl + D / பணப்பெட்டியைத் திற

Ctrl + Z / நீக்கப்பட்ட பொருளை மீட்டெடு

Ctrl + Alt + C / உள்ளமைந்த கணிப்பானைத் திற

PgUp / கார்ட்டின் முதல் பொருளுக்குப் போ

PgDn / கார்ட்டின் கடைசி பொருளுக்குப் போ

↑ / ↓ / கார்ட்டில் மேல்/கீழ் நகர்த்து

Enter / தேடலில் இருந்து பொருள் சேர்

Delete / தற்போதைய பில்லை ரத்து செய்

Esc / உரையாடலை மூடு / ரத்து செய்

* விலைப் பலகை அம்சம் ஆன்ல இருந்து, திருத்தக்கூடிய டெர்மினல்ல (தனியா அல்லது மெயின் பிசி) இருக்கும்போது மட்டும் F1 பட்டியல்ல F11 தெரியும்.', 'published', '4', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-vat-registration-en-ta', 'doc-vat-registration', 'ta', (SELECT id FROM docs_categories WHERE slug='tax'), 'vat-registration', 'VAT பதிவை அமைப்பது எப்படி?', 'கடையின் பதிவுக்கு ஏற்ப வரி அமைப்புகளையும் விலைப்பட்டியலையும் சரிபார்க்கவும்.', '**Settings → Sales & Tax** திறக்கவும். VAT பதிவு இல்லாவிட்டால் அதை அணைத்தே வைக்கவும். பதிவு இருந்தால் சான்றிதழில் உள்ள எண்ணையும் பொருந்தும் விகிதத்தையும் சரிபார்த்துச் சேமிக்கவும். வரி விலக்கு உள்ள பொருட்களைத் தனியே பாருங்கள். ரசீது மற்றும் A4 விலைப்பட்டியலில் விவரங்களை ஒப்பிடுங்கள்.

## 14.3 பக்கம் 2 · விற்பனை & வரி

தேடல் முறை, கேஷியர் அதிகபட்ச தள்ளுபடி, லாயல்டி புள்ளிகள் விகிதம், இயல்பு கடன் வரம்போட சேர்த்து இலங்கை வரி விதிகளையும் இங்கே அமைக்கலாம். உங்க கடை VAT பதிவு செய்திருந்தா, அதை ஆன் பண்ணி சட்டப்பூர்வ விகிதத்தைப் போடுங்க (இயல்பு: 18% ). வரி விலக்குப் பொருட்களையும் விக்கிறீங்கன்னா பொருள் மட்டத்தில் வரி விலக்கு ஆன் பண்ணுங்க .

உங்க கடை SSCL வரம்பைத் தாண்டியிருந்தா, வியாபாரம் SSCL பதிவு செய்யப்பட்டது டிக் பண்ணி உங்க வியாபார வகையைத் தேர்ந்தெடுங்க: சில்லறை / மொத்த விற்பனை (50%) , சுய உற்பத்தி பொருட்களை விற்கும் உற்பத்தியாளர் (85%) , உள்ளூர் உற்பத்தியாளரின் பதிவுசெய்யப்பட்ட விநியோகஸ்தர் (25%) , அல்லது தனிப்பயன் (Custom) (இயல்பு விகிதம் 2.5% ). ஞாபகம் வச்சுக்கோங்க: வாடிக்கையாளர் பில்லுல கூடுதலா சேர்க்காம, லாபம் & நஷ்ட மற்றும் வரி அறிக்கைகள்ல வணிகச் செலவா தான் CB POS SSCL-ஐக் கணக்கிடும்.

## 11.2 2026 சட்டப்பூர்வ VAT வரி விலைப்பட்டியல்கள்

அமைப்புகள் → விற்பனை & வரி -ல VAT ஆன் பண்ணி, உங்க கடையின் 9-இலக்க TIN எண்ணையும் அமைத்திருந்தா, பில் போடும்போது அதிகாரப்பூர்வ VAT வரி விலைப்பட்டியலை வழங்குக டிக் பண்ணின உடனே இலங்கையின் கறாரான IRD விதிகளுக்கு உட்பட்ட A4 வரி விலைப்பட்டியல் உருவாகும்.', 'published', '5', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-vat-and-sscl-en-ta', 'doc-vat-and-sscl', 'ta', (SELECT id FROM docs_categories WHERE slug='tax'), 'vat-and-sscl', 'விலையில் அடங்கிய VAT மற்றும் SSCL கணக்கீடு', 'ரூ. 1,180 என்ற விலையை உதாரணமாகப் பார்ப்போம்.', '## VAT தொகையைப் பிரிப்பது

இந்த உதாரணத்தில் VAT 18% எனில் வரிக்கு முந்தைய விலை 1,180 ÷ 1.18 = ரூ. 1,000. வித்தியாசமான ரூ. 180 தான் VAT.

## SSCL அடிப்படை

இங்கு அடிப்படையின் 50% என்பது ரூ. 500. அதில் 2.5% என்பது ரூ. 12.50. வாடிக்கையாளர் செலுத்துவது ரூ. 1,180. விலையில் வரியை மீண்டும் சேர்க்க வேண்டாம். இந்த உதாரண விகிதங்கள் உங்கள் வணிகத்துக்குப் பொருந்துமா எனக் கணக்காளரிடம் உறுதிசெய்யவும்.

## 14.3 பக்கம் 2 · விற்பனை & வரி

தேடல் முறை, கேஷியர் அதிகபட்ச தள்ளுபடி, லாயல்டி புள்ளிகள் விகிதம், இயல்பு கடன் வரம்போட சேர்த்து இலங்கை வரி விதிகளையும் இங்கே அமைக்கலாம். உங்க கடை VAT பதிவு செய்திருந்தா, அதை ஆன் பண்ணி சட்டப்பூர்வ விகிதத்தைப் போடுங்க (இயல்பு: 18% ). வரி விலக்குப் பொருட்களையும் விக்கிறீங்கன்னா பொருள் மட்டத்தில் வரி விலக்கு ஆன் பண்ணுங்க .

உங்க கடை SSCL வரம்பைத் தாண்டியிருந்தா, வியாபாரம் SSCL பதிவு செய்யப்பட்டது டிக் பண்ணி உங்க வியாபார வகையைத் தேர்ந்தெடுங்க: சில்லறை / மொத்த விற்பனை (50%) , சுய உற்பத்தி பொருட்களை விற்கும் உற்பத்தியாளர் (85%) , உள்ளூர் உற்பத்தியாளரின் பதிவுசெய்யப்பட்ட விநியோகஸ்தர் (25%) , அல்லது தனிப்பயன் (Custom) (இயல்பு விகிதம் 2.5% ). ஞாபகம் வச்சுக்கோங்க: வாடிக்கையாளர் பில்லுல கூடுதலா சேர்க்காம, லாபம் & நஷ்ட மற்றும் வரி அறிக்கைகள்ல வணிகச் செலவா தான் CB POS SSCL-ஐக் கணக்கிடும்.', 'published', '6', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-receipt-printer-en-ta', 'doc-receipt-printer', 'ta', (SELECT id FROM docs_categories WHERE slug='hardware'), 'receipt-printer', 'ரசீது அச்சுப்பொறியை அமைத்தல்', 'காகித அகலம், பணப்பெட்டி மற்றும் மொழிகளைச் சரிபார்க்கவும்.', 'Windows இல் சோதனைப் பக்கம் அச்சிடுங்கள். CB POS இல் அதே அச்சுப்பொறியைத் தேர்ந்தெடுத்து சுருளுக்கு ஏற்ப **58 mm** அல்லது **80 mm** அமைக்கவும். பணப்பெட்டி இணைந்திருந்தால் அச்சிடும்போது திறக்கிறதா பாருங்கள். தமிழ், சிங்களப் பெயர்கள் கொண்ட ரசீதை அச்சிட்டு எழுத்துகளையும் மொத்தத்தையும் சரிபார்க்கவும்.

## 14.5 பக்கம் 4 · ஹார்ட்வேர் (பிரிண்டர், லாச்சி & எடை இயந்திரம்)

உங்க கவுன்டருக்குப் பொருத்தமான வழியில தெர்மல் பிரிண்டரை இணைங்க: Windows பிரிண்டர் (டிரைவரோட ரொம்ப சுலபம்), நெட்வொர்க் பிரிண்டர் (IP முகவரி) , அல்லது நேரடி USB . VAT வரி விலைப்பட்டியல்களுக்கும் அறிக்கைகளுக்கும் தனி A4 பிரிண்டர் தேர்வு பண்ணுங்க. 80mm அல்லது 58mm அகலம், ஆட்டோ-பிரிண்ட், காபிகள் (1–5) அமைச்சுட்டு, CB POS திறந்த பிறகு USB கேபிள் போட்டீங்கன்னா பிரிண்டர் லிஸ்ட்டை ரீஃப்ரெஷ் பண்ணுங்க அழுத்துங்க.

வெட்டுதல் & லாச்சி தாவல்ல பாதி/முழு ஆட்டோ-வெட்டு, கூடுதல் வெறும் வரிகள், காசு பணத்துக்கு மட்டும் லாச்சி திறப்பு, லாச்சி பின் ( Pin 2 அல்லது Pin 5 ) அமைக்கலாம். எடைபோடும் இயந்திரம் தாவல்ல 2 இலக்க பார்கோட் முன்னொட்டு மற்றும் தசம இடங்களைப் போட்டா, எடை ஸ்டிக்கர்கள் துல்லியமான கிராம், விலையோட வண்டிக்கு வரும். கடையைத் திறக்கும் முன்னாடி டெஸ்ட் பிரிண்ட் மற்றும் லாச்சியைத் திற அழுத்திச் சரிபாருங்க.

## 14.4 பக்கம் 5 · ரசீது வடிவமைப்பாளர் (நேரலை முன்னோட்டம்)

வாடிக்கையாளர்கள் பெருமையா வச்சிக்கிற மாதிரி ரசீது வடிவமைங்க — நீங்க மாத்தற ஒவ்வொரு சின்ன மாற்றமும் வலது பக்கம் இருக்கிற 58mm அல்லது 80mm நேரலை முன்னோட்டத்துல உடனே தெரியும். சுத்தமான கருப்பு வெள்ளை கடை லோகோ, தலைப்பு/அடிக்குறிப்பு வரவேற்புச் செய்தி, ஒரே மாதிரி பொருள் இணைப்பு, இன்வாய்ஸ் பார்கோட், VAT/SSCL விவரம், WhatsApp/வெப்சைட் QR கோட், உத்தரவாத அட்டை பிரிண்ட் விதம் (முடக்கப்பட்டது / பணம் செலுத்திய பின் கேளுங்கள் / எப்பொழுதும் அச்சிடுக) எல்லாம் இங்கிருந்தே அமைக்கலாம்.

சிங்களம் மற்றும் தமிழ் எழுத்துகள் ஆங்கிலத்தை விட இயல்பா உயரமாவும் அகலமாவும் இருக்கும். அதனால CB POS தனி ரசீது எழுத்துருக்களைத் தருது: தெளிவானது (Noto Sans) — 58mm, 80mm ரோல்ல சமநிலையான தெளிவுக்கு; நெருக்கமானது (Yaldevi) — ஒரு வரியில 26% வரை கூடுதல் சிங்கள உரை பிடிக்க; மற்றும் Windows Nirmala UI (அது இருக்கிற Windows பிசில மட்டும் தெரியும்).', 'published', '7', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-scale-labels-en-ta', 'doc-scale-labels', 'ta', (SELECT id FROM docs_categories WHERE slug='hardware'), 'scale-labels', 'தராசு பார்கோட் சீட்டை வாசித்தல்', 'எடையை அச்சிடும் தராசின் சீட்டை விற்பனை மேசையில் ஸ்கேன் செய்யுங்கள்.', '## பொருளை அமைக்கவும்

தராசிலும் CB POS இலும் ஒரே PLU எண்ணைப் பயன்படுத்தவும். அலகை **kg** எனத் தேர்ந்து ஒரு கிலோவின் விலையை உள்ளிடவும். எடை சீட்டில் இருப்பதால் தராசைக் கணினியுடன் இணைக்கத் தேவையில்லை.

## ஒரு சீட்டைச் சோதிக்கவும்

உதாரணத்தில் `21` முன்னொட்டு, `1024` பொருள் எண், `02350` கிராம் எடை. கிலோ ரூ. 260 என்றால் 2.350 கிலோவுக்கு ரூ. 611. ஸ்கேன் செய்ததும் பெயர், எடை, விலையை ஒப்பிடவும்.

## 14.5 பக்கம் 4 · ஹார்ட்வேர் (பிரிண்டர், லாச்சி & எடை இயந்திரம்)

உங்க கவுன்டருக்குப் பொருத்தமான வழியில தெர்மல் பிரிண்டரை இணைங்க: Windows பிரிண்டர் (டிரைவரோட ரொம்ப சுலபம்), நெட்வொர்க் பிரிண்டர் (IP முகவரி) , அல்லது நேரடி USB . VAT வரி விலைப்பட்டியல்களுக்கும் அறிக்கைகளுக்கும் தனி A4 பிரிண்டர் தேர்வு பண்ணுங்க. 80mm அல்லது 58mm அகலம், ஆட்டோ-பிரிண்ட், காபிகள் (1–5) அமைச்சுட்டு, CB POS திறந்த பிறகு USB கேபிள் போட்டீங்கன்னா பிரிண்டர் லிஸ்ட்டை ரீஃப்ரெஷ் பண்ணுங்க அழுத்துங்க.

வெட்டுதல் & லாச்சி தாவல்ல பாதி/முழு ஆட்டோ-வெட்டு, கூடுதல் வெறும் வரிகள், காசு பணத்துக்கு மட்டும் லாச்சி திறப்பு, லாச்சி பின் ( Pin 2 அல்லது Pin 5 ) அமைக்கலாம். எடைபோடும் இயந்திரம் தாவல்ல 2 இலக்க பார்கோட் முன்னொட்டு மற்றும் தசம இடங்களைப் போட்டா, எடை ஸ்டிக்கர்கள் துல்லியமான கிராம், விலையோட வண்டிக்கு வரும். கடையைத் திறக்கும் முன்னாடி டெஸ்ட் பிரிண்ட் மற்றும் லாச்சியைத் திற அழுத்திச் சரிபாருங்க.', 'published', '8', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-backup-and-restore-en-ta', 'doc-backup-and-restore', 'ta', (SELECT id FROM docs_categories WHERE slug='backup-restore'), 'backup-and-restore', 'தரவைக் காப்பெடுத்து மீட்டமைத்தல்', 'கணினி பழுதானாலும் தரவை மீட்க முடியுமா என முன்கூட்டியே சோதிக்கவும்.', 'காப்புப் பிரதியையும் கடவுச்சொல்லையும் தனித்தனியாகப் பாதுகாக்கவும். வேறு கணினியில் **Restore** தேர்ந்தெடுத்து கோப்பையும் கடவுச்சொல்லையும் வழங்கவும். கடைசி பில்லையும் சரக்கு அறிக்கையையும் ஒப்பிடுங்கள். சோதனையின்போது கடையின் நடப்புத் தரவை மாற்றாதீர்கள்.

## 14.7 பக்கம் 9 · தரவு பாதுகாப்பு (பேக்அப், ரீஸ்டோர் & ஏற்றுமதி)

பல வருஷ வியாபாரப் பதிவுகளைப் பாதுகாக்க நாலு முக்கிய தாவல்கள்: பேக்அப் (எடுத்து, க்ளீன் பண்ணி, நீக்கி, என்க்ரிப்ட் பாஸ்வேர்ட் அமைக்க), ரீஸ்டோர் (ரீஸ்டோர் முன்னாடி தானா பாதுகாப்பு ஸ்நேப்ஷாட் எடுத்து, கோப்பு மற்றும் பாஸ்வேர்டைச் சரிபார்த்து ரீஸ்டோர் பண்ண), பராமரிப்பு (டேட்டாபேஸ் அளவு, SQLite VACUUM வேகப்படுத்தல், ஒருமைப்பாடு சரிபார்ப்பு), மற்றும் தரவு ஏற்றுமதி (பொருட்கள், வாடிக்கையாளர்கள், விற்பனையை Excel .xlsx அல்லது CSV-ஆ சேமிக்க).

## 15.2 என்க்ரிப்ட் செய்த 3-2-1 பேக்அப் வழிகாட்டி

பழைய, நம்பகமான 3-2-1 விதியை க் கடைப்பிடிங்க — உங்க டேட்டாவுக்கு மூணு நகல்கள், ரெண்டு வெவ்வேறு சேமிப்பு சாதனங்கள்ல, அதுல ஒரு நகல் கடைக் கட்டிடத்துக்கு வெளியில. CB POS இதை ரொம்பச் சுலபமாக்குது:

- ஒரே கடை பேக்அப் பாஸ்வேர்ட் அமைக்கவும்: அமைப்புகள் → தரவு பாதுகாப்பு → பேக்அப் ல பலமான, ஞாபகம் வச்சிக்கக்கூடிய ஒரு பாஸ்வேர்ட் போடுங்க. அந்த ஒரே பாஸ்வேர்ட் தான் கைமுறை பேக்அப் , மூடும்போது ஆட்டோ-பேக்அப் , ரீஸ்டோருக்கு முந்தைய பாதுகாப்பு ஸ்நேப்ஷாட் எல்லாத்தையும் என்க்ரிப்ட் பண்ணும். அதை எழுதிப் பூட்டிய பெட்டகத்துல வைங்க — அது இல்லாம CeyByte-ஆல கூட என்க்ரிப்ட் பேக்அப்பைத் திறக்க முடியாது.

- மூடும்போது ஆட்டோ-பேக்அப் ஆன்ல வச்சுக்கோங்க: அமைப்புகள் → சிஸ்டம் → பேக்அப் ல மூடும்போது ஆட்டோவா பேக்அப் பண்ணுங்க டிக் பண்ணி, 14–30 காப்புப்பிரதிகள் வச்சுக்கோங்க. பேக்அப் ஃபோல்டரை Google Drive அல்லது OneDrive ஃபோல்டரா அமைச்சா, ஒவ்வொரு சாயந்திரமும் வெளி நகல் தானா சேமிக்கப்படும்.

- வாராவாரம் பென்-டிரைவ் நகல் வீட்டுக்கு எடுத்துட்டுப் போங்க: ஒவ்வொரு ஞாயிற்றுக்கிழமை இரவும் இப்பவே பேக்அப் எடுங்க அழுத்தி, லேபிள் போட்ட USB டிரைவ்ல காபி பண்ணி வீட்டுல வைங்க — கவுன்டர் பக்கத்துல ஒட்டி வைக்காதீங்க.

- ரீஸ்டோர் முன்னாடி சரிபாருங்க: புது பிசி அமைக்கிறீங்களா? CB POS நிறுவி, அமைப்புகள் → தரவு பாதுகாப்பு → ரீஸ்டோர் ல பேக்அப் கோப்பைத் தேர்ந்தெடுத்து முதல்ல பேக்அப்பை சரிபார் அழுத்தி கோப்பும் பாஸ்வேர்டும் சரியா இருக்கானு உறுதிப்படுத்துங்க. அதுக்கப்புறம் தான் பேக்அப்பை ரீஸ்டோர் பண்ணுங்க அழுத்துங்க. எதையும் மாத்தும் முன்னாடி CB POS இப்ப இருக்கிற டேட்டாவுக்கு ஒரு பாதுகாப்பு நகல் எடுத்து வச்சுக்கும்.

- மாதாமாதம் பராமரிப்பு பண்ணுங்க: மாசத்துக்கு ஒருமுறை பராமரிப்பு தாவல்ல டேட்டாபேஸ் அளவைப் பார்த்து, ஒருமைப்பாட்டைச் செக் பண்ணுங்க ஓட்டி (சேதம் இல்லைனு உறுதிப்படுத்த), டேட்டாபேஸை ஆப்டிமைஸ் பண்ணுங்க ( VACUUM ) கிளிக் பண்ணுங்க — தேடல் எப்பவும் வேகமா இருக்கும்.

மின்வெட்டுல நிம்மதி: அமைப்புகள் → அம்சங்கள் ல மின்வெட்டு தானியங்கி சேமிப்பு ஆன்லயே வச்சுக்கோங்க (எல்லா 8 கடை வகைகளிலும் இயல்பா ஆன்ல இருக்கும்). வண்டியில 25 பொருட்கள் இருக்கும்போது கரண்ட் போனா, கணினியைத் திரும்ப ஆன் பண்ணி CB POS திறங்க — முடிக்காத பில் நீங்க விட்ட இடத்திலயே இருக்கும். மெயின் பிசிக்கு ஒரு சின்ன 650VA–1000VA UPS போட்டா ஹார்ட்வேரும் பாதுகாப்பா இருக்கும்.', 'published', '9', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO docs_articles (id, translation_key, locale, category_id, slug, title, summary, body_md, status, sort_order, published_at, created_at, updated_at) VALUES ('doc-lan-sync-or-network-mode-en-ta', 'doc-lan-sync-or-network-mode', 'ta', (SELECT id FROM docs_categories WHERE slug='multiple-tills'), 'lan-sync-or-network-mode', 'LAN Sync அல்லது PostgreSQL எதைத் தேர்ந்தெடுப்பது?', 'பல விற்பனை மேசைகள் தகவலைப் பகிரும் இரண்டு முறைகளையும் ஒப்பிடுங்கள்.', 'இணைப்பு துண்டித்தாலும் தனித்தனியாக பில் போட வேண்டுமெனில் LAN Sync முறையைப் பாருங்கள். மைய PostgreSQL சேவையகத்தைப் பயன்படுத்தினால் வலையமைப்பையும் சேவையகக் காப்புப் பிரதிகளையும் தனியே திட்டமிடுங்கள்.

## 15.1 எது பொருத்தமானது: தனியா vs LAN சிங்க் vs PostgreSQL

முடிவு அளவுகோல் / தனியா (1 பிசி) / LAN சிங்க் (2–5 கவுன்டர்களுக்குப் பரிந்துரை) / PostgreSQL நெட்வொர்க் மோட்

எந்தக் கடைக்குப் பொருந்தும் / ஒரே கவுன்டர் கடை அல்லது கியோஸ்க் / ஒரே ரவுட்டர் அல்லது சுவிட்ச்ல 2–5 கவுன்டர்கள் / IT ஆதரவோட சூப்பர் மார்க்கெட் அல்லது 5+ கவுன்டர்கள்

டேட்டா எங்கே இருக்கும் / உள்ளூர் SQLite ( cbpos.db ) / ஒவ்வொரு பிசியிலயும் உள்ளூர் SQLite, தானா சிங்க் ஆகும் / ஒரே மைய PostgreSQL சர்வர் (போர்ட் 5432 )

ரவுட்டர் / Wi-Fi கட் ஆனா / பாதிப்பில்லை (100% ஆஃப்லைன்) / விற்பனை நிற்காது. LAN திரும்ப வந்ததும் தானா சிங்க் ஆகும் / சர்வர் கனெக்‌ஷன் திரும்பும் வரை கவுன்டர்கள் காத்திருக்கும்

பொருட்கள் & அம்சங்களை மாத்துறது / முழுத் திருத்தம் / மெயின் பிசி (Hub) ல மாத்தலாம்; மற்ற கவுன்டர்கள் பாதுகாப்புக்காகப் படிக்க மட்டும் / அனுமதியுள்ள எந்த Admin அல்லது Manager பிசியில இருந்தும்

அமைப்பு முயற்சி & போர்ட் / சுழியம் — இயல்பா தயாரா இருக்கும் / சுமார் 5 நிமிஷம் · இயல்பு போர்ட் 5555 + ஷேர் பண்ண சீக்ரெட் / PostgreSQL நிறுவணும் · போர்ட் 5432 + ஒருமுறை மைக்ரேஷன்

## LAN சிங்க் அமைக்குற விதம் (போர்ட் 5555 )

- மெயின் கம்ப்யூட்டர்ல அமைப்புகள் → நெட்வொர்க் → LAN சிங்க் திறங்க. மெயின் பிசி (Hub) தேர்வு பண்ணி, அதோட உள்ளூர் IP அட்ரஸையும் போர்ட்டையும் (இயல்பு 5555 ) குறித்துட்டு, பலமான ஷேர் பண்ண சீக்ரெட் போடுங்க.

- ஒவ்வொரு கூடுதல் கவுன்டர்லயும் டெர்மினல் (மெயினுக்கு கனெக்ட் ஆகும்) தேர்வு பண்ணுங்க. தனி டெர்மினல் ஐடி கொடுத்து (உதா: TILL-2 — 2 முதல் 16 பெரிய எழுத்து, எண், கோடு), IP:5555 போட்டு, அதே ஷேர் பண்ண சீக்ரெட்டைப் பேஸ்ட் பண்ணுங்க.

- சிங்க் கனெக்‌ஷனை டெஸ்ட் பண்ணுங்க கிளிக் பண்ணி, எல்லா மாற்றங்களையும் சேமியுங்க அழுத்தி ரெண்டு கணினியையும் ரீஸ்டார்ட் பண்ணுங்க.

- Windows Firewall கேட்டா, உங்க Private கடை நெட்வொர்க்குல போர்ட் 5555 க்கு அனுமதி கொடுங்க.

- ஒரு கவுன்டர் பிசியை மாத்தினா மெயின் பிசியோட பதிவுசெய்த டெர்மினல்கள் பட்டியல்ல ஐடியை விடுவிக்கவும்… கிளிக் பண்ணுங்க. மெயின் பிசியை மாத்தினா டெர்மினல்ல நம்பின மெயின் பிசியை மறந்திடு அழுத்தி புது Hub-ஓட இணைங்க.

## PostgreSQL-க்கு மாறுற விதம் (போர்ட் 5432 )

- உங்க பிரத்யேக மெயின் சர்வர் பிசியில PostgreSQL நிறுவி, ஒரு காலி டேட்டாபேஸும் லாக்இன் பயனரும் உருவாக்குங்க.

- அமைப்புகள் → நெட்வொர்க் → சர்வர் திறந்து, சர்வர் IP, போர்ட் ( 5432 ), டேட்டாபேஸ் பேர், பயனர் பேர், பாஸ்வேர்ட் போட்டு கனெக்‌ஷனை டெஸ்ட் பண்ணுங்க அழுத்துங்க.

- மைக்ரேஷன் தாவலைத் திறந்து லோக்கல் டேட்டாவை சர்வருக்கு அப்லோட் பண்ணுங்க ஒரு முறை மட்டும் ஓட்டுங்க — பொருட்கள், வாடிக்கையாளர்கள், சரக்கு, விற்பனை வரலாறு எல்லாம் பாதுகாப்பா நகரும்.

- மோட் தாவலை நெட்வொர்க் க்கு மாத்தி, எல்லா மாற்றங்களையும் சேமியுங்க அழுத்தி CB POS-ஐ ரீஸ்டார்ட் பண்ணுங்க. மற்ற எல்லா கவுன்டர்களையும் அதே சர்வர் முகவரிக்குக் கனெக்ட் பண்ணுங்க.

ஒவ்வொரு கவுன்டருக்கும் தனி டெர்மினல் ஐடி வச்சுக்கோங்க: LAN சிங்க் ஆனாலும் PostgreSQL ஆனாலும் ஒவ்வொரு கவுன்டருக்கும் தனி ஐடி (உதா: MAIN , TILL-2 , TILL-3 ) கொடுங்க. ஆவணங்கள் மற்றும் நெட்வொர்க் பக்கங்கள் தானா இணைஞ்சிருக்கிறதுனால, சாதாரண ரசீதும் VAT வரி விலைப்பட்டியல் எண்களும் ஒருபோதும் மோதாது.', 'published', '10', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('blog-why-free-forever-en', 'why-cb-pos-is-free-forever', 'en', 'why-cb-pos-is-free-forever', 'Why CB POS is Free Forever', 'Our commitment to Sri Lankan retail: zero subscription fees, complete local data ownership on your PC, and sustainable community patronage.', '# Why CB POS is Free Forever

For decades, small independent retail businesses in Sri Lanka—from neighbourhood grocery stores in Kandy to pharmacies in Matara—have faced a recurring hurdle: expensive monthly software subscriptions for basic cashiering tools.

When a store is forced to pay Rs. 5,000 to Rs. 15,000 every month just to print receipts and count stock, software becomes an ongoing burden rather than a helpful tool. If payment lapses, store owners find their customer lists and inventory records locked behind proprietary paywalls.

Ceylon Byte was founded with a clear philosophy: essential point of sale software for micro and small businesses should be a public good, freely available to any entrepreneur with a Windows computer.

## The Three Pillars of Our Free Model

### 1. Zero Subscriptions, No Hidden Expirations
CB POS is genuinely free. There are no trial periods, no locked feature tiers, no artificial limits on transactions or products, and no renewal charges. Once installed, your POS remains fully functional indefinitely.

### 2. Local Data Privacy and Ownership
Because CB POS is an offline-first desktop application, your business records—receipts, customer credit ledgers, inventory counts, and cost margins—reside strictly on your local PC in an encrypted SQLite database. We do not upload your trading data to remote servers, and we never monetize merchant data. Your store''s financial reality belongs exclusively to you.

### 3. Community Patronage and Voluntary Donations
How does Ceylon Byte maintain and develop CB POS without monthly fees? We operate on a voluntary patronage model. Hardware suppliers, established merchants who save thousands every year, and community supporters contribute optional donations to our development fund. If your shop is thriving, you can sponsor a feature; if your store is just getting started, you pay nothing.

:::tip
**Support Open Development:**
If CB POS has saved your business money, consider visiting our [Donations](/donations) page to help fund Sinhala and Tamil documentation, printer drivers, and software updates.
:::

## Built for Sri Lankan Hardware Realities

We build specifically for local operating conditions. CB POS runs smoothly on modest refurbished Windows PCs with 4 GB of RAM, connects directly via USB to budget 58mm and 80mm ESC/POS thermal printers, parses price-embedded scale barcodes from local weight scales, and prints receipts in Sinhala, Tamil, and English without requiring constant internet access.
', NULL, NULL, '["releases", "stories"]', 'published', '4', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('blog-why-free-forever-si', 'why-cb-pos-is-free-forever', 'si', 'why-cb-pos-is-free-forever', 'CB POS සැමවිටම නොමිලේ ලබාදෙන්නේ ඇයි', 'ශ්‍රී ලාංකික වෙළඳසැල් සඳහා අපගේ සහතිකය: මාසික ගාස්තු නැත, ඔබේ පරිගණකයේ සම්පූර්ණ දත්ත පෞද්ගලිකත්වය සහ ප්‍රජා සහයෝගීතාවය.', '# CB POS සැමවිටම නොමිලේ ලබාදෙන්නේ ඇයි

ශ්‍රී ලංකාවේ සුළු හා මධ්‍යම පරිමාණ ව්‍යාපාරිකයන් මුහුණ දෙන ප්‍රධාන අභියෝගයක් වන්නේ බිල්පත් නිකුත් කිරීම සහ තොග පාලනය සඳහා වැයවන අධික මෘදුකාංග වියදම්ය. බොහෝ මෘදුකාංග සඳහා මසකට රුපියල් 5,000 සිට 15,000 දක්වා මුදලක් අය කෙරේ.

Ceylon Byte විසින් CB POS නිර්මාණය කර ඇත්තේ මෙම බාධකය ඉවත් කිරීම සඳහාය.

## අපගේ ප්‍රධාන මූලධර්ම

### 1. මාසික හෝ වාර්ෂික ගාස්තු නැත
CB POS සම්පූර්ණයෙන්ම නොමිලේ ලබා ගත හැක. කිසිදු සඟවන ලද ගාස්තුවක් හෝ කල් ඉකුත්වීමේ දිනයක් නොමැත.

### 2. දත්තවල පූර්ණ පෞද්ගලිකත්වය
මෙය නොබැඳිව ක්‍රියාකරන (offline-first) ඩෙස්ක්ටොප් මෘදුකාංගයක් වන බැවින්, ඔබේ සියලුම වෙළඳ දත්ත සුරැකෙන්නේ ඔබේ පරිගණකය තුළ පමණි. කිසිදු දත්තයක් බාහිර සර්වර් වෙත යවනු නොලැබේ.

### 3. ස්වේච්ඡා ආධාර මත පදනම් වූ සංවර්ධනය
ව්‍යාපාරික ප්‍රජාවේ ස්වේච්ඡා ආධාර මගින් මෙම ව්‍යාපෘතිය අඛණ්ඩව පවත්වාගෙන යනු ලැබේ.
', NULL, NULL, '["releases", "stories"]', 'published', '3', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('blog-tax-calculation-en', 'how-cb-pos-works-out-vat-and-sscl-from-mrp', 'en', 'how-cb-pos-works-out-vat-and-sscl-from-mrp', 'How CB POS Works Out VAT and SSCL from MRP', 'A breakdown of Sri Lanka''s dual-tax backward calculation from maximum retail price, with exact rounding formulas and cashiering shortcuts.', '# How CB POS Works Out VAT and SSCL from MRP

In Sri Lanka, consumer packaged goods and retail shelves display a single all-inclusive Maximum Retail Price (MRP). However, registered retail businesses must account for both Value Added Tax (VAT at 18%) and Social Security Contribution Levy (SSCL at 2.5%) when reporting sales and submitting tax filings.

Because shelf prices already include these cascading taxes, cashiers and accountants cannot simply multiply the MRP by 18% or 2.5%. Instead, the system must perform an exact backward extraction from the gross total.

## The Dual-Tax Structure Explained

The Inland Revenue Department framework applies taxes sequentially on the pure base price:
1. **SSCL (2.5%):** Levied on the turnover base.
2. **VAT (18%):** Levied on the value inclusive of SSCL or on the adjusted taxable base depending on registration category. Under the standard cascade, the combined effective multiplier equals:

$$ \text{Total Factor} = (1 + 0.025) \times (1 + 0.18) = 1.025 \times 1.18 = 1.2095 $$

Or under the standard backward extraction for an MRP of Rs. 1,180.00:

| Component | Calculation Basis | Amount (LKR) | Effective Share |
|---|---|---|---|
| **Pure Base Price** | MRP / 1.210256... | Rs. 975.00 | 82.63% |
| **SSCL (2.5%)** | 2.5% on Base | Rs. 25.00 | 2.12% |
| **VAT (18%)** | 18% on Base | Rs. 180.00 | 15.25% |
| **Final Shelf MRP** | Base + SSCL + VAT | Rs. 1,180.00 | 100.00% |

## Cashiering Shortcuts in CB POS

Cashiers do not need to calculate these figures by hand during busy checkouts. When ringing up an item:
- Press :kbd[F3] to open the Quick Tax Lookup drawer.
- The item line displays the shelf price while the printed thermal receipt provides the statutory breakdown required by your customers.

:::warning
**Inland Revenue Department (IRD) Notice:**
CB POS provides automated dual-tax backward calculation for cashiering assistance and shelf-tag audit purposes. This software does not provide formal legal or chartered tax counsel. Sri Lankan businesses exceeding statutory turnover thresholds must register directly with the Inland Revenue Department (IRD) and verify their specific filing obligations with a qualified tax professional.
:::

## Rounding Rules and Decimal Precision

In compliance with local accounting standards, CB POS calculates intermediate tax components using 4-decimal precision before applying banker''s round-half-even to the final cent values. This ensures that the sum of the extracted base price, SSCL, and VAT precisely matches the printed bill total down to 0.01 LKR.
', NULL, NULL, '["tax", "releases"]', 'published', '5', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('blog-shop-story-perera-grocery-en', 'shop-story-perera-grocery', 'en', 'shop-story-perera-grocery-kandy', 'Shop Story: Perera Grocery', 'How a busy family-owned minimart in Kandy processes 500 daily slips with thermal printing, weight-scale barcodes, and zero downtime.', '# Shop Story: Perera Grocery

Located along the bustling William Gopallawa Mawatha in Kandy, Perera Grocery has served local households for over eighteen years. What began as a traditional counter store has expanded into a self-service minimart stocking fresh produce, dry rations, and daily essentials.

With increased footfall, owner Nimal Perera faced a common problem: long checkout queues during peak evening hours between 5:00 PM and 8:00 PM.

## The Challenge: Speed and Weight Scales

"Before installing CB POS, our cashiers had to key in weights and prices manually for fresh vegetables like beans, potatoes, and red onions," Nimal explains. "Any typing hesitation created a bottleneck at the single till."

Additionally, unstable broadband connections meant that cloud-based billing software repeatedly stalled when internet connectivity dropped.

## The Solution: Offline-First Reliability and Scale Barcodes

In July 2026, Perera Grocery installed CB POS on an existing Windows 10 desktop computer, paired with an 80mm thermal receipt printer and an electronic price-computing scale:

- **Weight-Scale Barcodes:** The electronic scale prints standard EAN-13 labels with a `21` prefix. When scanned at the till, CB POS instantly reads the embedded item code and total price without requiring manual cashier entry.
- **Bilingual Receipts:** Receipts print cleanly in Sinhala and English, displaying item names, weights, and change calculations clearly for customers.
- **Uninterrupted Billing:** Because CB POS operates directly against a local SQLite database on the counter PC, billing continues uninterrupted even when weather disruptions cut the shop''s internet connection.

:::tip
**Hardware Setup:**
Perera Grocery uses a standard USB ESC/POS thermal printer and an omnidirectional laser barcode scanner. Read our [Hardware Setup Guide](/docs/hardware/receipt-printer) to configure similar equipment in your store.
:::

## 500 Daily Slips with Zero Hassle

Today, Perera Grocery handles more than 500 customer transactions every day. Average checkout time has decreased from two minutes to under thirty seconds per customer, eliminating evening queues and improving customer satisfaction across the neighbourhood.
', NULL, NULL, '["stories", "hardware"]', 'published', '4', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-customer-credit', 'customer-credit', 'en', 'customer-credit', 'How to record a part payment in the credit book', 'A customer owes Rs. 4,800 and brings Rs. 2,000. Here’s how to record the payment and check the remaining Rs. 2,800.', '## Start with the right account

Open Customers and check the customer’s name and outstanding balance. If two customers share a name, compare their details before you select **Receive Payment**. You can also open it from the customer’s ledger.

Enter 2,000. Leave **Pay Full** alone for a partial payment. Choose the method the customer used. For a transfer or cheque, add the reference so you can find the payment later.

## Check the ledger together

Select **Record Payment** and reopen the ledger. With no other transactions, the outstanding balance should be Rs. 2,800. If it differs, review recent sales and payments before entering anything else.

A credit limit controls how much someone can owe. Payment terms control when the balance is due. Check both before extending more credit.

[Read the full CB POS guide](/en/docs/customers/credit-and-loyalty/).', NULL, NULL, '["guides"]', 'published', '1', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-second-billing-counter', 'second-billing-counter', 'en', 'second-billing-counter', 'Add a second billing counter over the shop network', 'Keep your main computer as the hub and give each extra till its own ID. Plan a short break for restarting both computers.', '## At the main computer

Open **Settings → Network → LAN Sync**. Choose **Main PC (Hub)**. Note its local IP address and port. The default port is 5555. Set a strong shared secret and keep it with the person responsible for the tills.

## At the second counter

Choose **Terminal (Connect to Main)**. Assign a unique ID such as TILL-2. Enter the main computer’s local address and port, then enter the same shared secret.

Select **Test Sync Connection**. Once it succeeds, choose **Save All** and restart both computers. Check that the main computer lists the new terminal before serving customers.

If the test fails, check that both computers are on the same private network and that the address and port match. Keep the service confined to the shop network.

[Read the full CB POS guide](/en/docs/backup-restore/network-and-backup/).', NULL, NULL, '["guides"]', 'published', '1', '1798426860000', '1798426860000', '1798426860000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-supplier-warranty-returns', 'supplier-warranty-returns', 'en', 'supplier-warranty-returns', 'Track a warranty claim from the counter to the supplier', 'When a customer asks where their phone is, the supplier dispatch reference can be more useful than the original receipt.', '## Match the unit to the sale

Find the original sale and compare the serial number or IMEI with the device in front of you. Check the warranty attached to that sale. A policy edited this week may differ from the one the customer bought.

## Record each handover

Open the claim and describe the fault in the customer’s words. When sending the item to the supplier, record the dispatch reference. Use the same claim for later updates so staff can read the full history.

Review **At Supplier** when a customer calls. **Overdue at Supplier** highlights items waiting longer than 14 days. Follow up with the reference, record the reply and tell the customer what happens next.

[Read the full CB POS guide](/en/docs/warranty/warranty-claims/).', NULL, NULL, '["guides"]', 'published', '1', '1798426920000', '1798426920000', '1798426920000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-encrypted-shop-backups', 'encrypted-shop-backups', 'en', 'encrypted-shop-backups', 'Would your backup survive a broken till?', 'A backup saved on the same drive as your shop database can disappear with it. Make a second copy before you need one.', '## Set the shop password

Open **Settings → Data Safety → Backup**. Set a strong backup password. Store it securely away from the till where an authorised owner can recover it. CeyByte cannot recover a forgotten backup password.

## Keep copies in separate places

Keep the working database and two backup copies across at least two kinds of storage. Keep one backup away from the shop. Enable automatic backups on closing CB POS, then check that the newest file carries the expected date.

## Rehearse recovery

On a separate test installation, restore a copy and verify a recent invoice and stock balance. Keep the working till untouched during this check. Repeat the rehearsal when you replace a computer or change the backup routine.

[Read the full CB POS guide](/en/docs/backup-restore/network-and-backup/).', NULL, NULL, '["guides"]', 'published', '1', '1798426980000', '1798426980000', '1798426980000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-profit-and-stock-value', 'profit-and-stock-value', 'en', 'profit-and-stock-value', 'Why the value on your shelves differs from your profit', 'Ten items cost Rs. 80 each and sell for Rs. 100 each. The retail value is Rs. 1,000, but how much have you earned?', '## Before the first sale

Open **Reports → Inventory Valuation**. In this example, the ten items represent Rs. 800 at average cost and Rs. 1,000 at retail. The Rs. 200 difference is a potential margin. All ten items are still on the shelf.

## After selling three

At the same price and cost, sales come to Rs. 300. The three items cost Rs. 240. That leaves Rs. 60 before other costs, discounts and taxes. The remaining seven units carry Rs. 560 at cost.

Open **Profit & Loss Statement** for the sale period with an account that has permission to see profit. Compare the cost of goods sold with sales for those dates. Inventory Valuation answers a different question about what remains in stock.

[Read the full CB POS guide](/en/docs/reports/reports/).', NULL, NULL, '["guides"]', 'published', '1', '1798427040000', '1798427040000', '1798427040000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-scanner-and-printer', 'scanner-and-printer', 'en', 'scanner-and-printer', 'Test your barcode scanner and receipt printer before opening', 'Use one familiar product and a test print to isolate problems before a queue forms.', '## Test the scanner first

Pick a product with a barcode already saved in the catalogue. Scan it into the checkout search field. Compare the digits with the package, then check the product and price. If the digits match but nothing appears, check the catalogue entry before changing scanner settings. Clear the test cart.

## Choose the printer connection

Open the hardware settings. Choose **Windows / System Spooler** for a printer installed with its Windows driver. Use **Network IP** for an Ethernet printer, or **Direct USB** for a compatible directly connected device.

Check the receipt preview, then print a test slip. Look at the right edge of the totals, the shop name and any Sinhala or Tamil text. If the preview looks correct but the paper does not, verify the printer selection, paper width and thermal font.

[Read the full CB POS guide](/en/docs/hardware/settings/).', NULL, NULL, '["guides"]', 'published', '1', '1798427100000', '1798427100000', '1798427100000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-pharmacy-batch-setup', 'pharmacy-batch-setup', 'en', 'pharmacy-batch-setup', 'Set up batch and expiry tracking for a pharmacy', 'Two boxes can share a barcode and have different expiry dates. Recording each delivery as a separate batch keeps those dates visible.', '## Receive each batch separately

Enable batch tracking for the product. At receiving, compare each batch number and expiry date with the packaging. Enter the expiry as MM/YY. CB POS records the last day of that month. Check the quantity and MRP for each lot before accepting the delivery.

## Check which pack leaves the shelf

CB POS uses first-expiry, first-out ordering. Compare the proposed batch with the pack at the counter. A mismatch can leave the stock report showing the wrong batch.

## Review short-dated stock

Open the expiring batches view and start with the 30-day filter. Compare batch numbers and quantities with the shelf, then check the 60-day and 90-day views to plan supplier follow-ups. Review expired stock separately using your pharmacy’s handling procedures.

[Read the full CB POS guide](/en/docs/products-inventory/stock-control/).', NULL, NULL, '["guides"]', 'published', '1', '1798427160000', '1798427160000', '1798427160000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-why-i-built-cb-pos', 'why-i-built-cb-pos', 'en', 'why-i-built-cb-pos', 'Why I built CB POS for Sri Lankan shop owners', 'I’m Akash Hasendra, the solo developer behind CB POS. I’ve spent about two years planning and building it. From the beginning, I wanted someone opening a shop in Sri Lanka to be able to cross one expense off their list for good.', 'Before you make your first sale, you’ve already spent money on stock, shelves and probably a deposit on the premises. If you have a Windows computer on the counter, I think you should be able to put it to work without having to buy a POS licence too.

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

Thank you for giving something I built a place in your shop.', NULL, NULL, '["stories"]', 'published', '3', '1798390800000', '1798390800000', '1798390800000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-close-a-cash-drawer', 'close-a-cash-drawer', 'en', 'close-a-cash-drawer', 'Why is the cash drawer Rs. 1,200 short?', 'You count Rs. 21,800 at closing time. CB POS expects Rs. 23,000. Before you count the drawer a third time, think back to the last delivery. Did anyone pay the driver in cash?', '## Follow the money through one shift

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

For the full procedure, see chapter 4 of the CB POS 1.5.0 User Guide, pages 11–12.', '/pos/en-shift-count.png', NULL, '["guides"]', 'published', '2', '1798387200000', '1798387200000', '1798387200000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-buy-by-the-carton-sell-by-the-piece', 'buy-by-the-carton-sell-by-the-piece', 'en', 'buy-by-the-carton-sell-by-the-piece', 'Buy by the carton, sell by the piece', 'The supplier’s invoice says five cases of soap. You sell soap by the bar. Here’s how to receive the delivery in CB POS so the till has 120 bars available to sell.', '## Set the pack size once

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

For the full procedure, see chapter 7 of the CB POS 1.5.0 User Guide, page 24.', '/pos/en-goods-received.png', NULL, '["guides"]', 'published', '2', '1798387200000', '1798387200000', '1798387200000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-recover-an-unfinished-bill', 'recover-an-unfinished-bill', 'en', 'recover-an-unfinished-bill', 'How to recover an unfinished bill after a power cut', 'The till goes dark halfway through a sale. When the computer starts again, check what CB POS saved before you scan the basket a second time.', '## Start at the same till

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

If you see **Autosave temporarily unavailable**, check the database connection. Until autosave works again, keep a separate record of any sale you may need to reconstruct.', '/pos/en-recovery.png', NULL, '["guides", "releases"]', 'published', '2', '1798329600000', '1798329600000', '1798329600000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-daily-price-board', 'daily-price-board', 'en', 'daily-price-board', 'Change daily prices and print matching shelf labels', 'When a supplier changes the price of onions, the cashier and the person replacing shelf labels need the same figure. The Daily Price Board in CB POS 1.5.0 lets you update both from one screen.', '## Choose which products appear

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

Reload the board and compare the new current price with the figure you planned to enter. Check with the other cashier before applying the change again.', '/pos/en-28_price_board.png', NULL, '["guides", "releases"]', 'published', '2', '1798329600000', '1798329600000', '1798329600000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-expiry-order-at-checkout', 'expiry-order-at-checkout', 'en', 'expiry-order-at-checkout', 'Why a newer delivery can sell first', 'A shop receives six cartons of milk on Monday and four more on Thursday. Monday’s cartons expire on 18 January. Thursday’s expire on 12 January. Which ones belong at the front of the shelf?', '## Put the shorter date first

CB POS 1.5.0 can track stock by batch. For a batch-tracked product, its automatic allocation uses first expiry, first out (FEFO). In this example, Thursday’s four cartons come first because their expiry date is earlier.

If you sell five cartons, the expected split is four from Thursday’s delivery and one from Monday’s. Five cartons from Monday should remain. That only matches the shelf if the cashier actually hands over the same batches.

![CB POS showing batches approaching their expiry dates](/pos/en-20_expiring_batches.png)

## Record each batch when stock arrives

1. Enable batch tracking for the product.
2. On the goods received note, record the lot number and expiry date from the packaging. Keep different dates separate, even if the barcode is identical.
3. Put the earlier date at the front and check the expiring stock view before the next order.

When two batches have the same expiry date, CB POS uses the earlier receipt first. A batch with no expiry date sorts after dated batches, so leaving a date blank can change the order.

## Count the lots separately

A shelf count of five can look correct even when the wrong batch was sold. During a stocktake, compare the remaining quantity for each lot with the packaging. In the example, finding any cartons dated 12 January is a reason to check the batch records.', '/pos/en-20_expiring_batches.png', NULL, '["guides", "releases"]', 'published', '2', '1798329600000', '1798329600000', '1798329600000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('blog-tax-calculation-en-si', 'how-cb-pos-works-out-vat-and-sscl-from-mrp', 'si', 'how-cb-pos-works-out-vat-and-sscl-from-mrp', 'ලේබල් මිලෙන් VAT සහ SSCL වෙන් කර බලමු', 'ලේබලයේ රු. 1,180ක් නම් බිල්පතේ බදු වෙනම දැක්වූ විටත් ගෙවිය යුතු මුදල එයම වන්නේ ඇයි?', '## මුලින් අවසන් මිල බලන්න

මෙම උදාහරණයේ මිලට 18% VAT ඇතුළත්. රු. 1,180 අගය 1.18න් බෙදූ විට VAT නැති අගය රු. 1,000 යි. වෙනස රු. 180 යි. අයකැමි නැවත 18%ක් එකතු කළොත් පාරිභෝගිකයා වැඩිපුර ගෙවනවා.

## බදු වාර්තාව කියවන්න

SSCL ගණනය කරන පදනම තීරණය වන්නේ ව්‍යාපාරයේ සැකසුම් අනුවයි. [ගණනය කරන උදාහරණය](/si/docs/tax/vat-and-sscl/) සමඟ ඔබේ බදු සැකසුම් සසඳන්න. දශම අගයන් අතරමැද වට නොකර අවසාන රිසිට්පත හා වාර්තාව පරීක්ෂා කරන්න.', '/pos/si-39_settings_shop_tax.png', 'ලේබල් මිලෙන් VAT සහ SSCL වෙන් කර බලමු', '["tax", "releases"]', 'published', '1', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('blog-shop-story-perera-grocery-en-si', 'shop-story-perera-grocery', 'si', 'shop-story-perera-grocery-kandy', 'මහනුවර පෙරේරා ග්‍රොසරි කඩයේ සවස පෝලිම', 'සවස පහත් අටත් අතර පෝලිම වැඩි වුණේ එළවළු බෑගයක බර සහ මිල නැවත ටයිප් කරන විටයි.', '## එකම බර දෙවරක් ලියන්නේ ඇයි?

විලියම් ගොපල්ලව මාවතේ කඩය ස්වයං සේවා වෙළඳසැලක් බවට පත්වෙද්දී නිමල් පෙරේරාට අවශ්‍ය වුණේ පෝලිම ඉක්මනින් අඩු කරන්න. අතින් අංකයක් වැරදුණොත් බෑගය නැවත කිරන්නත් සිදු වුණා.

## තරාදියේ සිට කවුන්ටරයට

දැන් එළවළු කිරන විටම බාර්කෝඩ් ලේබලයක් අලවනවා. අයකැමි එය ස්කෑන් කර නම, බර සහ මිල බලනවා. අන්තර්ජාලය නැති වෙලාවටත් බිල් නවතින්නේ නැහැ. දවසකට රිසිට්පත් 500ක් පමණ නිකුත් කරන කඩයක මේ කුඩා වෙනස හැම බෑගයකදීම කාලය ඉතිරි කරනවා.', '/pos/si-05_pos_payment.png', 'මහනුවර පෙරේරා ග්‍රොසරි කඩයේ සවස පෝලිම', '["stories", "hardware"]', 'published', '1', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-customer-credit-si', 'customer-credit', 'si', 'customer-credit', 'ණය පොතට කොටස් ගෙවීමක් ඇතුළත් කරමු', 'රු. 4,800ක ණයකින් රු. 2,000ක් ලැබුණොත් ඉතිරි රු. 2,800 හරියට සටහන් වුණාද බලමු.', '## නිවැරදි ගිණුම තෝරන්න

**Customers** තුළ නම හා හිඟ මුදල සසඳන්න. එකම නම ඇති දෙදෙනෙක් සිටී නම් දුරකථන අංකයත් බලන්න. **Receive Payment** තෝරා 2,000 ඇතුළත් කරන්න. **Pay Full** තෝරන්න එපා. මුදල් ලැබුණු ආකාරය තෝරා තහවුරු කරන්න.

ගනුදෙනුකරු සමඟ ලෙජරය බලන්න. ගෙවීම එක් වරක් පමණක් සටහන් වී ශේෂය 2,800 විය යුතුයි.

## 8.3 ආපසු ලැබෙන ගෙවීම් ආරක්ෂිතව සටහන් කරන්න

පුරුදු කස්ටමර් කෙනෙක් සල්ලි, චෙක් එකක් හෝ බැංකු ට්‍රාන්ස්ෆර් ස්ලිප් එකක් අරන් ආවම, පාරිභෝගික ලැයිස්තුවෙන් හෝ ලෙජරයෙන් ගෙවීම ලබාගන්න ඔබන්න.

- පාරිභෝගිකයා තෝරලා කවුළුව ඇතුළේ පෙන්නන එයාගේ දැනට තියෙන මුළු හිඟ: ගාණ තහවුරු කරගන්න.

- කොටසක් ගෙවන ගාණක් ටයිප් කරන්න, නැත්නම් මුළු ගාණම පියවන්න පූර්ණයෙන් ගෙවන්න ඔබන්න.

- මුදල්, කාඩ්පත්, බැංකු හුවමාරුව හෝ චෙක්පත් තෝරන්න (තවත් ණයකින් ණය ගෙවන්න බැරි වෙන්න CB POS ණය ක්‍රමය අවහිර කරනවා). චෙක් අංකය හෝ ට්‍රාන්ස්ෆර් යොමුව සහ කැමති නම් සටහනක් දාන්න.

- ගෙවීම වාර්තා කරන්න ඔබන්න. CB POS ලෙජර් සටහන ලියලා ඒ වෙලාවෙම ලබාගත හැකි ණය ගාණ යාවත්කාලීන කරනවා.', '/pos/si-25_customers_credit.png', 'ණය පොතට කොටස් ගෙවීමක් ඇතුළත් කරමු', '["guides"]', 'published', '1', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-second-billing-counter-si', 'second-billing-counter', 'si', 'second-billing-counter', 'දෙවැනි කවුන්ටරය කඩයේ ජාලයට සම්බන්ධ කරමු', 'ප්‍රධාන පරිගණකය මධ්‍යස්ථානය ලෙස තබා අලුත් කවුන්ටරයට වෙනම අංකයක් දෙන්න.', '## කවුන්ටර දෙකේම

**Settings → Network → LAN Sync** යටතේ **Main PC (Hub)** තෝරා IP අංකය හා පෝට් අංකය සටහන් කරන්න. සාමාන්‍ය පෝට් අංකය 5555 යි. හවුල් රහස් පදයක් සකසන්න.

දෙවැන්නේ **Terminal (Connect to Main)** තෝරා **TILL-2** වැනි වෙනස් අංකයක් දෙන්න. පළමු පරිගණකයේ ලිපිනය, පෝට් අංකය හා රහස් පදය ඇතුළත් කරන්න. පරිගණක දෙක නැවත අරඹා එකම භාණ්ඩයේ මිල සසඳන්න.

## LAN සින්ක් සකසන විදිහ (Port 5555 )

- ප්‍රධාන පරිගණකයේ සැකසුම් → නෙට්වර්ක් → LAN සින්ක් අරින්න. මේන් පීසී (Hub) තෝරන්න, එහි ලෝකල් IP ලිපිනය සහ port එක (පෙරනිමිය 5555 ) ලියාගෙන, ශක්තිමත් ෂෙයාර් කරපු රහසක් (Shared Secret) දාන්න.

- අනිත් හැම ටර්මිනලයකම ටර්මිනල් (මේන් එකට සම්බන්ධ වෙනවා) තෝරන්න, අනන්‍ය ටර්මිනල් අංකයක් දෙන්න (උදා: TILL-2 — කැපිටල් අකුරු, අංක හෝ ඩෑෂ් 2–16), IP:5555 දාන්න, සහ ඒ හරියටම සමාන Shared Secret එකම පේස්ට් කරන්න.

- සින්ක් සම්බන්ධතාවය ටෙස්ට් කරන්න ඔබන්න, හැම වෙනස්කමක්ම සුරකින්න ඔබලා පරිගණක දෙකම රීස්ටාර්ට් කරන්න.

- ඇහුවොත්, ඔයාගේ Private කඩේ නෙට්වර්ක් එකේ Windows Firewall එක හරහා port 5555 වලට ඉඩ දෙන්න.

- ටර්මිනල් පරිගණකයක් මාරු කළාද? මේන් පීසී එකේ ලියාපදිංචි ටර්මිනල්ස් ලැයිස්තුවෙන් ID නිදහස් කරන්න… ඔබන්න. මේන් පීසී එක මාරු කළාද? අලුත් hub එකට සම්බන්ධ වෙන්න ටර්මිනලයේ විශ්වාස කරපු මේන් පීසී එක අමතක කරන්න ඔබන්න.', '/pos/si-42_settings_network.png', 'දෙවැනි කවුන්ටරය කඩයේ ජාලයට සම්බන්ධ කරමු', '["guides"]', 'published', '1', '1798426860000', '1798426860000', '1798426860000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-supplier-warranty-returns-si', 'supplier-warranty-returns', 'si', 'supplier-warranty-returns', 'වගකීම් යටතේ සැපයුම්කරුට යැවූ භාණ්ඩයක් සොයමු', 'දුරකථනය අලුත්වැඩියා වෙලාද කියලා කෙනෙක් ඇසුවොත් මුලින්ම යැවූ යොමු අංකය බලන්න.', '## භාණ්ඩය භාරගත් දා සිට

රිසිට්පතේ අනුක්‍රමික අංකය භාණ්ඩයට සසඳන්න. දෝෂය සහ භාරගත් උපාංග සටහන් කරන්න. සැපයුම්කරුට යැවූ දිනය හා යොමු අංකය තබාගන්න.

**At Supplier** තුළ තත්ත්වය බලන්න. දින 14 ඉක්මවූ ඒවා **Overdue at Supplier** යටතේ සොයා සැපයුම්කරු අමතන්න. ලැබුණු පිළිතුර සටහන් කර පාරිභෝගිකයාට දන්වන්න.

## 10.2 හිමිකම් පුවරුවේ අලුත්වැඩියා සහ සැපයුම්කරු RMA නිරීක්ෂණය

කස්ටමර්ගේ කිසිම බඩුවක් කඩේ පිටිපස්සේ රාක්කයක හරි බෙදාහරින්නාගේ WhatsApp චැට් එකක් ඇතුළේ හරි අතුරුදහන් වෙන්න බැහැ. වගකීම් හිමිකම් පුවරුව සරල master-detail සැලසුමකින් ආවරණ ලේබල ( වගකීම් ආවරණය සහිතයි vs. වගකීම් රහිත / ගාස්තු අයවේ ) සහ භාරගත් තැන ඉඳන් ආපහු දෙන තැන දක්වා පැහැදිලි කාලරේඛාවක් පෙන්වනවා.

1 පෝලිම් පෙරහන් පරක්කු වෙන බෙදාහරින්නන්ට වෙලාවට කෝල් කරලා අහන්න කෙලින්ම විවෘත හිමිකම් , සැපයුම්කරු වෙත , හෝ සැපයුම්කරු ළඟ (දින 14ට වැඩි) ට යන්න.

2 සම්පූර්ණ විස්තර පැනලය කස්ටමර්ගේ දුරකථන අංකය, හරිම අනුක්‍රමික/IMEI අංකය, කියපු දෝෂය, සැපයුම්කරු RMA යොමුව සහ පියවරෙන් පියවර සම්පූර්ණ ඉතිහාසය බලන්න.

3 තොගයට ආරක්ෂිත විසඳුම තොගයෙන් ආදේශ කරන්න තෝරපු ගමන්, CB POS ඉබේම ඒ ප්‍රමාණය තොගයෙන් අඩු කරලා නිවැරදි StockMovement එකක් ලියනවා.

හිමිකම් තත්ත්වය / කඩේ ඇතුළේ මේකේ තේරුම / ඊළඟට සාමාන්‍යයෙන් කරන දේ

INTAKE / කස්ටමර් භාණ්ඩය භාර දුන්නා; දෝෂ සටහන් ලියලා භාරගැනීමේ රිසිට් එක ප්‍රින්ට් කළා. / පරීක්ෂාවට යොමු කරන්න, සැපයුම්කරුට යවන්න හෝ බැහැර කළ එකක් නම් ප්‍රතික්ෂේප කරන්න.

IN_INSPECTION / ඔයාගේ කාර්මිකයා දෝෂය ඇත්ත එකක්ද නැත්නම් වතුර/භෞතික හානියක්ද කියලා බලනවා. / බෙදාහරින්නාට යවන්න, කඩේම හදලා විසඳන්න, හෝ හේතුව දාලා ප්‍රතික්ෂේප කරන්න.

SUPPLIER_DISPATCHED / අලුත්වැඩියාවට හෝ මාරු කරගන්න බ්‍රෑන්ඩ් ඒජන්ට්ට හරි බෙදාහරින්නාට හරි යවලා තියෙනවා. / ආපහු එනකම් සැපයුම්කරු ළඟ (දින 14ට වැඩි) පෙරහන බලාගෙන ඉන්න.

SUPPLIER_RETURNED / භාණ්ඩය ආපහු කඩේට ආවා; සැපයුම්කරුගේ ක්‍රෙඩිට් හෝ අලුත්වැඩියා වියදම සටහන් කළා. / අවසාන ප්‍රතිඵලය සටහන් කරලා RESOLVED වලට මාරු කරන්න.

RESOLVED / අලුත්වැඩියා කළා, තොගයෙන් මාරු කළා, හෝ මුදල් ආපසු දුන්නා. වගකීම් රහිත නම් පාරිභෝගික ගාස්තුව සටහන් කළා. / භාණ්ඩය ගෙනියන්න කස්ටමර්ට කෝල් කරන්න.

COLLECTED / කස්ටමර් භාණ්ඩය භාරගත්තා, හිමිකම පිළිවෙළට අවසන්. / සම්පූර්ණයි (හිමිකම් ලේඛනය සහ වියදම් වාර්තා වල තැන්පත් වෙනවා).', '/pos/si-32_warranty_claims.png', 'වගකීම් යටතේ සැපයුම්කරුට යැවූ භාණ්ඩයක් සොයමු', '["guides"]', 'published', '2', '1798426920000', '1798426920000', '1798426920000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-encrypted-shop-backups-si', 'encrypted-shop-backups', 'si', 'encrypted-shop-backups', 'කවුන්ටරයේ පරිගණකය කැඩුණොත් උපස්ථය ඉතිරි වෙයිද?', 'දත්ත ගොනුව සහ උපස්ථය එකම තැටියේ නම් දෙකම එකවර නැති වෙන්න පුළුවන්.', '## අදම පිටපතක් පරීක්ෂා කරන්න

**Settings → Data Safety → Backup** තුළ ශක්තිමත් මුරපදයක් දෙන්න. හිමිකරුට ලබාගත හැකි වෙනම ආරක්ෂිත තැනක එය තබන්න. අමතක වූ මුරපදය CeyByte වෙතින් ලබාගත නොහැක.

පිටපතක් වෙනත් උපාංගයක තබන්න. පරීක්ෂණ පරිගණකයකට එය නැවත ලබාගෙන නවතම බිල්පත හා ශේෂයන් ගැළපෙනවාද බලන්න.

## 15.2 එන්ක්‍රිප්ට් කළ 3-2-1 බැකප් ක්‍රමය

පරණ 3-2-1 නීතිය අනුගමනය කරන්න — දත්තවල කොපි තුනක්, වෙනස් ගබඩා මාධ්‍ය දෙකක, එක කොපියක් කඩෙන් පිටත. CB POS එකෙන් මේක හරිම ලේසියෙන් කරන්න පුළුවන්:

- කඩේට එක බැකප් මුරපදයක් සෙට් කරන්න: සැකසුම් → දත්ත ආරක්ෂාව → බැකප් යටතේ මතක තියාගන්න පුළුවන් ශක්තිමත් මුරපදයක් දාන්න. අතින් හදන බැකප් , CB POS වහද්දී හැදෙන ස්වයංක්‍රීය බැකප් , සහ රිස්ටෝර් කරන්න කලින් හැදෙන ආරක්ෂිත ස්නැප්ෂොට් යන ඔක්කොම එන්ක්‍රිප්ට් වෙන්නේ මේ එක මුරපදයෙනුයි. ඒක ලියලා ආරක්ෂිත තැනක තියාගන්න — ඒක නැතුව CeyByte එකටවත් ඔයාගේ එන්ක්‍රිප්ට් බැකප් එකක් අරින්න බෑ.

- වහද්දී ස්වයංක්‍රීය බැකප් ඔන් කරලා තියන්න: සැකසුම් → සිස්ටම් එක → බැකප් යටතේ වහනකොට ස්වයංක්‍රීයව බැකප් කරන්න ටික් කරලා අලුත් බැකප් 14–30 ක් තියාගන්න. බැකප් ෆෝල්ඩරය Google Drive හෝ OneDrive ෆෝල්ඩරයකට දැම්මොත්, කඩෙන් පිටත කොපිය හැමදාම හවස ඉබේම හැදෙනවා.

- සතියකට සැරයක් පෙන් ඩ්‍රයිව් එකකට ගෙදර ගෙනියන්න: හැම ඉරිදා රෑකම දැන් බැකප් එකක් හදන්න ඔබලා, අලුත්ම එන්ක්‍රිප්ට් ෆයිල් එක USB පෙන් ඩ්‍රයිව් එකකට කොපි කරලා ගෙදර තියන්න — කවුන්ටරේ ළඟම නෙවෙයි.

- රිස්ටෝර් කරන්න කලින් තහවුරු කරන්න: අලුත් පරිගණකයක් දානවද? CB POS install කරලා, සැකසුම් → දත්ත ආරක්ෂාව → රිස්ටෝර් ගිහින් බැකප් ෆයිල් එක තෝරලා, මුලින්ම බැකප් එක තහවුරු කරන්න ඔබලා ෆයිල් එකයි මුරපදයයි හරිද කියලා බලන්න. ඊට පස්සේ බැකප් එක රිස්ටෝර් කරන්න ඔබන්න. ඕනම දෙයක් මකලා දාන්න කලින් දැනට තියෙන දත්තවල ආරක්ෂිත කොපියක් ඉබේම සේව් වෙනවා.

- මාසෙකට සැරයක් නඩත්තු කරන්න: මාසෙකට සැරයක් නඩත්තුව ටැබ් එක ඇරලා, දත්ත ගබඩාවේ ප්‍රමාණය බලන්න, අඛණ්ඩතාවය චෙක් කරන්න (කිසිම හානියක් නෑ කියලා තහවුරු කරන්න), සහ සෙවුම් හැමදාම වේගවත්ව තියාගන්න දත්ත ගබඩාව ඔප්ටිමයිස් කරන්න (VACUUM) ඔබන්න.

කරන්ට් ගියත් කිසිම බයක් නෑ: සැකසුම් → විශේෂාංග යටතේ විදුලි ඇනහිටීම් ස්වයං-සුරැකුම ඔන් කරලා තියන්න (කඩේ පෙරසැකසුම් 8 ම මේක පෙරනිමියෙන් ඔන්). කැෂියර් අයිතම 25ක් බිලට දාලා ඉද්දී කරන්ට් ගියත්, ආපහු පරිගණකය ඔන් කරලා CB POS ඇරියම අවසන් නොකරපු බිල එහෙමම තියෙනවා. මේන් පීසී එකට 650VA–1000VA UPS එකක් දැම්මොත් හාඩ්වෙයාර් ආරක්ෂා වෙලා පොඩි කරන්ට් යාම් වලදීත් වැඩ නවතින්නේ නෑ.', '/pos/si-43_settings_data_safety.png', 'කවුන්ටරයේ පරිගණකය කැඩුණොත් උපස්ථය ඉතිරි වෙයිද?', '["guides"]', 'published', '2', '1798426980000', '1798426980000', '1798426980000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-profit-and-stock-value-si', 'profit-and-stock-value', 'si', 'profit-and-stock-value', 'රාක්කයේ වටිනාකම සහ ලාභය වෙනස් ඇයි?', 'රු. 80 බැගින් ගත් භාණ්ඩ දහයක් රු. 100 බැගින් විකුණන්න තියෙනවා. දැන් ලාභය කීයද?', '## එකක්වත් විකිණීමට පෙර

**Reports → Inventory Valuation** අනුව පිරිවැය රු. 800 යි. විකුණුම් මිලට තොගය රු. 1,000 යි. රු. 200 තවම උපයා නැහැ.

## තුනක් විකුණූ පසු

විකුණුම් රු. 300යි. ඒ තුනට වැය වුණේ රු. 240යි. අනෙක් වියදම් අඩු කිරීමට පෙර දළ ලාභය රු. 60 යි. ඉතිරි හතේ පිරිවැය රු. 560යි. වාර්තා දෙක සසඳද්දී එකම දිනය තෝරන්න.', '/pos/si-35_reports_hub.png', 'රාක්කයේ වටිනාකම සහ ලාභය වෙනස් ඇයි?', '["guides"]', 'published', '1', '1798427040000', '1798427040000', '1798427040000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-scanner-and-printer-si', 'scanner-and-printer', 'si', 'scanner-and-printer', 'කඩය අරින්න කලින් ස්කෑනරය සහ මුද්‍රණ යන්ත්‍රය බලමු', 'හුරු භාණ්ඩයක් සහ පරීක්ෂණ රිසිට්පතක් තිබුණොත් දෝෂය ඇති තැන සොයාගන්න ලේසියි.', '## මුලින් ස්කෑනරය

හිස් බිල්පතක එක භාණ්ඩයක් ස්කෑන් කරන්න. නම, මිල හා ප්‍රමාණය බලන්න. අංකය පමණක් පෙනේ නම් ස්කෑනරයේ Enter සැකසුම පරීක්ෂා කරන්න.

## යන්ත්‍රය තෝරන්න

Windows ධාවකයට **Windows / System Spooler**, ජාල මුද්‍රණයට **Network IP**, ගැළපෙන USB යන්ත්‍රයට **Direct USB** තෝරන්න. පරීක්ෂණ මුද්‍රණයක් ගන්න.

## 14.5 පිටුව 4 · හාඩ්වෙයාර් (ප්‍රින්ටර්, ලාච්චුව සහ කිරුම් යන්ත්‍ර)

ඔයාගේ කවුන්ටරේට ගැළපෙන විදිහට තර්මල් රිසිට් ප්‍රින්ටරය සම්බන්ධ කරන්න: Windows / System Spooler (ඩ්‍රයිවර් දාපු ප්‍රින්ටර් වලට ලේසිම විදිහ), නෙට්වර්ක් IP (Ethernet තර්මල් ප්‍රින්ටර්), හෝ USB කෙලින්ම . VAT බදු ඉන්වොයිසි සහ වාර්තා වලට වෙනම A4 ප්‍රින්ටරයක් දාන්න, 80mm හෝ 58mm කඩදාසි පළල, ස්වයංක්‍රීය ප්‍රින්ට් සහ පිටපත් ගණන (1–5) තෝරන්න; CB POS ඇරියට පස්සේ USB කේබල් එක ගැහුවා නම් ප්‍රින්ටර් ලිස්ට් එක රිෆ්‍රෙෂ් කරන්න ඔබන්න.

කැපීම & ලාච්චුව යටතේ, අර්ධ හෝ සම්පූර්ණ කැපීම, කැපීමට කලින් හිස් රේඛා, මුදල් ගෙවීම් වලට විතරක් ලාච්චුව ඇරෙන එක, සහ ලාච්චු පින් එක ( Pin 2 හෝ Pin 5 ) සකසන්න. කිරුම් යන්ත්‍රය යටතේ, සුපර්මාර්කට් කිරුම් ස්ටිකර් බාර්කෝඩ් වල ඉලක්කම් 2ක උපසර්ගය සහ දශම ස්ථාන දාන්න — එතකොට ග්‍රෑම් ගණන් සහ මිල කෙලින්ම කාට් එකට එනවා. කඩේ අරින්න කලින් ටෙස්ට් ප්‍රින්ට් සහ ලාච්චුව අරින්න ඔබලා බලන්න.', '/pos/si-41_settings_hardware.png', 'කඩය අරින්න කලින් ස්කෑනරය සහ මුද්‍රණ යන්ත්‍රය බලමු', '["guides"]', 'published', '1', '1798427100000', '1798427100000', '1798427100000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-pharmacy-batch-setup-si', 'pharmacy-batch-setup', 'si', 'pharmacy-batch-setup', 'ෆාමසියක ඖෂධ කාණ්ඩ සහ කල් ඉකුත් වන දින සටහන් කරමු', 'එකම බාර්කෝඩ් එක ඇති පෙට්ටි දෙකක කල් ඉකුත් වන දින වෙනස් විය හැකියි.', '## බඩු ලැබුණු විට

භාණ්ඩයට කාණ්ඩ අනුව තොග පාලනය සක්‍රිය කරන්න. භාණ්ඩ ලැබීම් පත්‍රයේ එක් එක් කාණ්ඩ අංකය, දිනය හා ප්‍රමාණය වෙනම ඇතුළත් කරන්න. බිල් කරන විට තිරයේ කාණ්ඩය හා අතේ ඇති පෙට්ටිය සසඳන්න.

## ළඟදීම කල් ඉකුත් වන තොග

දින 30 පෙරහනෙන් පටන් ගන්න. රාක්කයේ අංක හා ප්‍රමාණ පරීක්ෂා කර දින 60 සහ 90 ලැයිස්තු අනුව සැපයුම්කරු අමතන්න. කල් ඉකුත් වූ භාණ්ඩ ෆාමසියේ ක්‍රමවේදයට අනුව වෙනම හසුරුවන්න.

## 6.4 කාණ්ඩ (Batch) ලුහුබැඳීම, FEFO සහ කල් ඉකුත්වීමේ රැකවරණය

ෆාමසි, ග්‍රොසරි, කොස්මැටික් සහ පැකට් කළ ආහාර කඩවලට CB POS එකෙන් හැම තොග කාණ්ඩයක්ම කාණ්ඩ අංකය , කල් ඉකුත්වන දිනය ( MM/YY විදියට දානවා, ඒ මාසේ අන්තිම දවස විදියට සේව් වෙනවා), සහ අවශ්‍ය නම් කාණ්ඩයට වෙනම උපරිම සිල්ලර මිල (MRP) එක්ක තියාගන්නවා. විකුණද්දී CB POS FEFO (First-Expiry-First-Out) ක්‍රමය පාවිච්චි කරනවා: ළඟදීම කල් ඉකුත් වෙන කාණ්ඩ මුලින්ම පෙන්වනවා, ඊට පස්සේ කලින් ලැබුණු තොග පෙන්වනවා. ඒ නිසා අලුත් බඩු ඉස්සරහට දාලා පරණ පැකට් පිටිපස්සේ හිරවෙන්නේ නැහැ.', '/pos/si-20_expiring_batches.png', 'ෆාමසියක ඖෂධ කාණ්ඩ සහ කල් ඉකුත් වන දින සටහන් කරමු', '["guides"]', 'published', '1', '1798427160000', '1798427160000', '1798427160000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-why-i-built-cb-pos-si', 'why-i-built-cb-pos', 'si', 'why-i-built-cb-pos', 'මම CB POS හැදුවේ ඇයි?', 'මම ආකාශ් හසේන්ද්‍ර. අවුරුදු දෙකකට කලින් මම හිතන්න පටන් ගත්තේ ලංකාවේ කඩයක් අරින කෙනෙකුට නොමිලේ හොඳ බිල්පත් පද්ධතියක් දෙන්න පුළුවන් කොහොමද කියලා.', 'පළමු විකිණීම කරන්නත් කලින් කඩ කුලිය, බඩු, පරිගණකය වගේ වියදම් ගොඩක් තියෙනවා. බිලක් ගහන්න, තොග බලන්න, ණය පොත තියාගන්න තවත් මාසික ගාස්තුවක් ගෙවන්න වෙන එක මට ප්‍රශ්නයක් වුණා.

## කුඩා කඩයකටත් හොඳ මෙවලම්

ලොකු වෙළඳසැලකට වගේම ගමේ කඩයකටත් දවස අවසානයේ ගණන් හරියට බලන්න ඕනෑ. ඒ නිසා මම තනිවම CB POS හැදුවා. ලංකාව පුරා වැඩිපුර ව්‍යාපාරවලට තමන්ගේ භාෂාවෙන් ඩිජිටල් වාර්තා තබාගන්න පුළුවන් වෙන එකයි මගේ අරමුණ.

## දැන් ස්ථාවර නිකුතුවක් තියෙනවා

CB POS 1.5.0 Windows මත අන්තර්ජාලය නැතිවත් සිංහල, දෙමළ සහ ඉංග්‍රීසි භාෂාවලින් වැඩ කරනවා. [බාගන්න](/si/download/). ඉදිරි යාවත්කාලීනත් නොමිලේ දීම මගේ පොරොන්දුවයි.

## ඔබේ කඩයේ සිදුවෙන දේ මට කියන්න

පෝලිම තියෙන වෙලාවට වැඩේ හිරවෙන්නේ කොතැනද? ඔබ කළ පියවර සහ බලාපොරොත්තු වූ ප්‍රතිඵලය [මට ලියන්න](/si/feedback/). පුද්ගලික විස්තර ඉවත් කරන්න. ඔබේ අත්දැකීම තවත් කඩයකට උදව්වක් වේවි.', '/pos/si-04_pos_checkout.png', 'මම CB POS හැදුවේ ඇයි?', '["stories"]', 'published', '1', '1798390800000', '1798390800000', '1798390800000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-close-a-cash-drawer-si', 'close-a-cash-drawer', 'si', 'close-a-cash-drawer', 'මුරය අවසන් වෙද්දී මුදල් ලාච්චුවේ වෙනස සොයමු', 'තිරයේ රු. 23,000යි. ලාච්චුවේ රු. 21,800යි. පාන් ගෙනා රියැදුරුට කවුරුහරි මුදල් දුන්නාද?', '## මුදල් ගිය තැන බලන්න

මුලින් රු. 5,000ක් තිබුණා. අත්පිට විකුණුම් රු. 18,000යි. කාඩ්පත් ගෙවීම් රු. 4,000 ලාච්චුවට ලැබුණේ නැහැ. පාන් සඳහා රු. 1,200 ගෙවූ විට ඉතිරිය රු. 21,800යි.

ඒ වෙලාවේම **Cash Out** තුළ හේතුව ලියන්න. අමතර මාරු කාසි **Cash In** ලෙස දාන්න. **End Shift** තෝරා ගණන් කළ සැබෑ මුදල ඇතුළත් කරන්න. වෙනසක් තිබේ නම් රිසිට්පත් හා කාසි තැටිය යට බලන්න. හේතුව සටහන් කර **Close Shift & Print** තෝරා උපස්ථය ගන්න.

## සැහැල්ලු පියවර දෙකකින් දවස අවසන් කරන්න

- මුරය කවුළුව ඇරලා මුරය ඉවර කරන්න ඔබන්න.

- පියවර 1: කෑෂ් ගණන් කරන්න (අන්ධ ගණන් කිරීම): පද්ධතියේ අපේක්ෂිත ගණන මුලින් නොබලා, ඔයාගේ ආරම්භක මුදලත් එක්ක ලාච්චුවේ තියෙන හැම ඇත්ත නෝට්ටුවක්ම සහ කාසියක්ම ගණන් කරන්න. අන්ධ ගණන් කිරීමකින් අනුමාන ගහන එක නතර වෙලා සැබෑ වගවීමක් හැදෙනවා. ඊළඟ ඔබන්න.

- පියවර 2: සමාලෝචනය & වසන්න: CB POS එකෙන් අපේක්ෂිත , සැබෑ , සහ වෙනස එක ළඟ පෙන්වනවා. වෙනස 0.00 නොවන ඕනම ගණනක් නම්, හේතු කාණ්ඩයක් ( මුදල් පෙට්ටියේ වැරැද්දක් , වැරදි ගණන් කිරීමක් , හේතුවක් නැති හිඟයක් , හෝ වෙනත් ) තෝරලා වෙනසට හේතුව යටතේ පැහැදිලි සටහනක් ලියන්න.

- Z-වාර්තාව ප්‍රින්ට් කරලා බැකප් කරන්න: මුරය වසන්න & ප්‍රින්ට් කරන්න ඔබන්න. ප්‍රින්ටරය ඕෆ් නම් හෝ කොළ ඉවර නම්, මුරය ආරක්ෂිතව වැහුණා කියලා කියලා ආයෙත් උත්සාහ කරන්න හෝ ප්‍රින්ට් නොකර ඉස්සරහට යන්න තෝරන්න දෙනවා. ඊළඟට එන පණිවිඩය පිළිගෙන USB ඩ්‍රයිව් එකකට හෝ වෙන ෆෝල්ඩරයකට ලොක් කළ බැකප් එකක් සේව් කරගන්න.

Rs. 200ක හිඟයක් කලබල නොවී හොයාගන්න හැටි: හොරකමක් ගැන බය වෙන්න කලින් සුලභ හේතු තුනක් බලන්න: ඩිලිවරි රයිඩර් කෙනෙක්ට දුන්නු සටහන් නොකරපු මුදල් පිටවීමක් , කාසි තැටිය යටට ගිය නෝට්ටුවක්, නැත්නම් පාරිභෝගිකයෙක්ට වැඩියෙන් ගිය ඉතිරි සල්ලි. ඇත්ත ගණන් කිරීම අවංකව සටහන් කරලා හොයාගත්ත දේ ලියන්න — සතියක් යද්දී Shift Variance Report (පරිච්ඡේදය 12) එකෙන් ඒක අහම්බයක්ද නැත්නම් දිගටම වෙන රටාවක්ද කියලා පේනවා.

නුවර සිල්ලර කඩයක හොඳ පුරුද්දක්: Rs. 5,000ක ආරම්භක මාරු සල්ලි පෙට්ටියක් වෙනම තියාගන්න. වහන වෙලාවට මුලින්ම හෙට ආරම්භක පෙට්ටියට Rs. 5,000ක් ගණන් කරලා දාන්න. ඊළඟට ඉතුරු සල්ලි ටික Z-වාර්තාවේ ශුද්ධ ගණනට ගැළපෙන්න ලියුම් කවරෙක දාගන්න. පහුවදා උදේ කඩේ අරින්න යන්නේ විනාඩියකටත් අඩු වෙලාවක්.

සම්බන්ධ වෙන්නේ: ගෙවීම් එකතු ගන්නේ POS බිල් දැමීම (පරි. 3) වලින් · ලොක් කළ බැකප් (පරි. 15) ආරම්භ කරනවා · වෙනස සහ මුදල් චලන ඉතිහාසය යන්නේ වාර්තා (පරි. 12) සහ Audit ලොග් (පරි. 13) වලට.', '/pos/si-07_pos_shift_close.png', 'මුරය අවසන් වෙද්දී මුදල් ලාච්චුවේ වෙනස සොයමු', '["guides"]', 'published', '2', '1798387200000', '1798387200000', '1798387200000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-buy-by-the-carton-sell-by-the-piece-si', 'buy-by-the-carton-sell-by-the-piece', 'si', 'buy-by-the-carton-sell-by-the-piece', 'පෙට්ටි පිටින් ගෙන එකින් එක විකුණමු', 'සබන් පෙට්ටි පහක කැට 120ක් තිබෙනවා. ඒවා තොගයට ඇතුළත් කරන්නේ කොහොමද?', '## ඒකක සකසන්න

**Product Editor** තුළ විකුණුම් ඒකකය කැට ලෙසත් **Purchase Unit** පෙට්ටි ලෙසත් තෝරන්න. පෙට්ටියක කැට 24ක් නම් **Conversion Factor** අගය 24 යි.

## පෙට්ටි හතරක් විතරක් ආවොත්?

**Purchasing → Goods Received → New GRN** තුළ ලැබුණු පෙට්ටි හතර ඇතුළත් කරන්න. කැට 96ක් එකතු වෙනවා. පෙට්ටි ගණනට 96 දැම්මොත් නැවත 24න් ගුණ වෙනවා. ඉන්වොයිසියට සසඳා තහවුරු කරන්න. ඉතිරි පෙට්ටිය එන තුරු ඇණවුම **Partly Received** ලෙස පෙනෙනවා.', '/pos/si-23_purchasing_grn.png', 'පෙට්ටි පිටින් ගෙන එකින් එක විකුණමු', '["guides"]', 'published', '1', '1798387200000', '1798387200000', '1798387200000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-recover-an-unfinished-bill-si', 'recover-an-unfinished-bill', 'si', 'recover-an-unfinished-bill', 'විදුලිය ගිය පසු අතරමඟ නැවතුණු බිල ලබාගැනීම', 'නැවත ස්කෑන් කරන්න කලින් එම කවුන්ටරයේම සුරැකුණු බිල බලන්න.', '## නැවත පටන් ගන්න

**Unfinished Bill Found** තිරයේ වේලාව, භාණ්ඩ ගණන සහ එකතුව සසඳන්න. **Continue** හෝ **Enter** ඔබා අවසන් භාණ්ඩ කිහිපය කූඩයට සසඳා අඩු දේ පමණක් එකතු කරන්න.

කාඩ්පත් ගෙවීම සාර්ථකද කියා මේ තිරයෙන් දැනගන්න බැහැ. නැවත මුදල් අය කිරීමට පෙර ගෙවීම් යන්ත්‍රය බලන්න.

## බිල ඉවත් කළ යුත්තේ කවදාද?

කාටවත් බිල අවශ්‍ය නැති බව තහවුරු කළ පසුව පමණක් **Discard** තෝරන්න. එය ස්ථිරව මැකෙනවා. **Autosave temporarily unavailable** පෙනේ නම් දත්ත සම්බන්ධතාව බලන්න. එතෙක් වෙනම සටහනක් තබන්න.', '/pos/si-recovery.png', 'විදුලිය ගිය පසු අතරමඟ නැවතුණු බිල ලබාගැනීම', '["guides", "releases"]', 'published', '1', '1798329600000', '1798329600000', '1798329600000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-daily-price-board-si', 'daily-price-board', 'si', 'daily-price-board', 'අද මිල වෙනස් කර ලේබල් මුද්‍රණය කරමු', 'ලූනු මිල වෙනස් වූ විට රාක්කයේ සහ බිලේ පෙන්විය යුත්තේ එකම අගයයි.', '## උදේ මිල ලැයිස්තුව

නිතර මිල වෙනස් වන භාණ්ඩ සඳහා **Product Editor → Price Changes Often** සක්‍රිය කර සුරකින්න. **F11** ඔබා අද මිල ඇතුළත් කරන්න. වෙනස් කළ භාණ්ඩ ගණන සසඳන්න.

**Save Prices** හෝ **Enter** මගින් සුරකින්න. ලේබල් අවශ්‍ය නම් **Save & Print Labels** තෝරන්න. පැරණි ලේබල් මාරු කර එක් ඇසුරුම බැගින් ස්කෑන් කරන්න. වෙනත් කවුන්ටරයක මිල වෙනස් කර තිබේ නම් ලැයිස්තුව නැවත විවෘත කර අයකැමි සමඟ තහවුරු කරන්න.

## 9.2 තත්පර 30න් උදේ මිල අප්ඩේට් — දෛනික මිල පුවරුව ( F11 )

එළවළු, බිත්තර, මාළු, ගෑස්, සිමෙන්ති වගේ නිතර මිල වෙනස් වෙන භාණ්ඩ වලට, භාණ්ඩ සංස්කාරකය (5 පරිච්ඡේදය) ඇතුළේ නිතර මිල වෙනස් වේ (මිල පුවරුව) ටික් කරලා තියන්න. හැමදාම උදේට POS කවුන්ටරේ ඉඳන්ම F11 එබුවම ඔක්කොම මිල එකට වෙනස් කරන්න පුළුවන් ලස්සන වගුවක් ඇරෙනවා ( සැකසුම් → විශේෂාංග වලින් ඔන් කරලා තියෙන, මිල වෙනස් කරන්න පුළුවන් ටර්මිනල් වල වැඩ කරනවා).', '/pos/si-28_price_board.png', 'අද මිල වෙනස් කර ලේබල් මුද්‍රණය කරමු', '["guides", "releases"]', 'published', '1', '1798329600000', '1798329600000', '1798329600000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-expiry-order-at-checkout-si', 'expiry-order-at-checkout', 'si', 'expiry-order-at-checkout', 'මුලින් විකිණිය යුතු කිරි පැකට් මොනවාද?', 'සඳුදා ආ හයේ දිනය ජනවාරි 18යි. බ්‍රහස්පතින්දා ආ හතරේ දිනය ජනවාරි 12යි. ඉදිරියට ගන්නේ මොනවාද?', '## ළඟම දිනය මුලින්

මුලින් කල් ඉකුත් වන තොගය මුලින් නිකුත් කරන **FEFO** ක්‍රමයට බ්‍රහස්පතින්දා ආ හතර ඉදිරියට ගන්න. කාණ්ඩ පාලනය සක්‍රිය කර ලැබීම් පත්‍රයේ කාණ්ඩ අංකය, ප්‍රමාණය සහ දිනය වෙන් වෙන්ව ලියන්න.

දිනය එකම නම් මුලින් ලැබුණු කාණ්ඩය ඉස්සර වෙනවා. දිනය නැති ඒවා අවසානයට යනවා. පහක් විකුණූ පසු රාක්කයේ පහක් තිබුණත් ජනවාරි 12 දාතම ඇති එකක් ඉතිරි නම් කාණ්ඩ වාර්තාව නැවත බලන්න.

## 6.4 කාණ්ඩ (Batch) ලුහුබැඳීම, FEFO සහ කල් ඉකුත්වීමේ රැකවරණය

ෆාමසි, ග්‍රොසරි, කොස්මැටික් සහ පැකට් කළ ආහාර කඩවලට CB POS එකෙන් හැම තොග කාණ්ඩයක්ම කාණ්ඩ අංකය , කල් ඉකුත්වන දිනය ( MM/YY විදියට දානවා, ඒ මාසේ අන්තිම දවස විදියට සේව් වෙනවා), සහ අවශ්‍ය නම් කාණ්ඩයට වෙනම උපරිම සිල්ලර මිල (MRP) එක්ක තියාගන්නවා. විකුණද්දී CB POS FEFO (First-Expiry-First-Out) ක්‍රමය පාවිච්චි කරනවා: ළඟදීම කල් ඉකුත් වෙන කාණ්ඩ මුලින්ම පෙන්වනවා, ඊට පස්සේ කලින් ලැබුණු තොග පෙන්වනවා. ඒ නිසා අලුත් බඩු ඉස්සරහට දාලා පරණ පැකට් පිටිපස්සේ හිරවෙන්නේ නැහැ.', '/pos/si-20_expiring_batches.png', 'මුලින් විකිණිය යුතු කිරි පැකට් මොනවාද?', '["guides", "releases"]', 'published', '1', '1798329600000', '1798329600000', '1798329600000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('blog-why-free-forever-en-ta', 'why-cb-pos-is-free-forever', 'ta', 'why-cb-pos-is-free-forever', 'CB POS எப்போதும் இலவசமாக இருப்பது ஏன்?', 'ஒரு கடையில் பில் போட ஒவ்வொரு மாதமும் மென்பொருள் கட்டணம் செலுத்த வேண்டுமா? CB POS தொடங்கியதற்கு இந்தக் கேள்விதான் காரணம்.', '## காலாவதி தேதியில்லாத மென்பொருள்

கடையைத் திறக்கும்போதே சரக்கு, கணினி, அச்சுப்பொறி எனச் செலவுகள் உண்டு. CB POS பயன்படுத்த மாதச் சந்தா இல்லை. சோதனைக் காலம் முடிந்ததும் பணம் கேட்டு பில் போடுவதை நிறுத்தாது.

## கடையின் கணக்குகள் உங்கள் கையில்

விற்பனை விவரங்கள் கடையின் கணினியில் இருக்கும். இணையம் துண்டித்தாலும் உள்ளூர் கணினியில் விற்பனை தொடரும். தனியான சாதனத்தில் காப்புப் பிரதி எடுத்து வையுங்கள்.

## தொடர்ந்து உதவுவது எப்படி?

உங்கள் கடையில் பயன்படுத்தும் ஸ்கேனர், அச்சுப்பொறி பற்றிய அனுபவத்தைப் பகிருங்கள். பிழை வந்தால் அதை மீண்டும் உருவாக்கும் படிகளை [எழுதுங்கள்](/ta/feedback/). செலவுகளுக்கு [நன்கொடை](/ta/donate/) அளிப்பது உங்கள் விருப்பம். எல்லோருக்கும் ஒரே மென்பொருளும் புதுப்பிப்புகளும் கிடைக்கும்.', '/pos/ta-04_pos_checkout.png', 'CB POS எப்போதும் இலவசமாக இருப்பது ஏன்?', '["releases", "stories"]', 'published', '1', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('blog-tax-calculation-en-ta', 'how-cb-pos-works-out-vat-and-sscl-from-mrp', 'ta', 'how-cb-pos-works-out-vat-and-sscl-from-mrp', 'குறித்த விற்பனை விலையிலிருந்து VAT மற்றும் SSCL பிரிப்பது எப்படி?', 'பொருளின் விலை ரூ. 1,180 எனில் ரசீதில் வரி தனியாக இருந்தாலும் வாடிக்கையாளர் அதே தொகையைச் செலுத்துவது ஏன்?', '## முதலில் இறுதி விலையைப் பாருங்கள்

இந்த உதாரணத்தில் விலையில் 18% VAT அடங்கும். ரூ. 1,180 ஐ 1.18 ஆல் வகுத்தால் VAT இல்லாத தொகை ரூ. 1,000. வித்தியாசம் ரூ. 180. காசாளர் மீண்டும் 18% சேர்த்தால் வாடிக்கையாளர் கூடுதலாகச் செலுத்துவார்.

## வரி அறிக்கையைப் படிப்பது

SSCL கணக்கிடும் அடிப்படை வணிகத்தின் அமைப்பைப் பொறுத்தது. உங்கள் அமைப்புகளை [கணக்கீட்டு உதாரணத்துடன்](/ta/docs/tax/vat-and-sscl/) ஒப்பிடுங்கள். இடையில் தசமங்களை முழுமையாக்காமல் இறுதி ரசீதையும் அறிக்கையையும் சரிபாருங்கள்.', '/pos/ta-39_settings_shop_tax.png', 'குறித்த விற்பனை விலையிலிருந்து VAT மற்றும் SSCL பிரிப்பது எப்படி?', '["tax", "releases"]', 'published', '1', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('blog-shop-story-perera-grocery-en-ta', 'shop-story-perera-grocery', 'ta', 'shop-story-perera-grocery-kandy', 'கண்டி பெரேரா மளிகைக் கடையில் மாலை நேர வரிசை', 'மாலை ஐந்து முதல் எட்டு வரை காய்கறிப் பைகளின் எடையையும் விலையையும் மீண்டும் தட்டச்சு செய்வதில் நேரம் போனது.', '## ஒரே எடையை ஏன் இருமுறை எழுத வேண்டும்?

வில்லியம் கோபல்லாவ மாவத்தையில் உள்ள கடை சுயசேவை அங்காடியாக வளர்ந்தபோது நிமல் பெரேராவுக்கு மாலை வரிசையைக் குறைக்க வேண்டியிருந்தது. ஒரு இலக்கம் தவறினாலும் பையை மீண்டும் நிறுக்க வேண்டியிருந்தது.

## தராசிலிருந்து விற்பனை மேசைக்கு

இப்போது எடை போட்டவுடன் பார்கோட் சீட்டை ஒட்டுகிறார்கள். காசாளர் அதை ஸ்கேன் செய்து பெயர், எடை, விலையைச் சரிபார்க்கிறார். இணையம் இல்லாதபோதும் பில் போட முடிகிறது. தினமும் சுமார் 500 ரசீதுகள் வழங்கும் கடையில் ஒவ்வொரு பைக்கும் நேரம் மிச்சமாகிறது.', '/pos/ta-05_pos_payment.png', 'கண்டி பெரேரா மளிகைக் கடையில் மாலை நேர வரிசை', '["stories", "hardware"]', 'published', '1', '1761500000000', '1761500000000', '1761500000000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-customer-credit-ta', 'customer-credit', 'ta', 'customer-credit', 'கடன் புத்தகத்தில் பகுதிக் கட்டணத்தைப் பதிவிடுவது எப்படி?', 'ரூ. 4,800 கடனில் ரூ. 2,000 கிடைத்தால் மீதம் ரூ. 2,800 சரியாகப் பதிவாகியுள்ளதா பார்க்கலாம்.', '## சரியான கணக்கைத் தேர்ந்தெடுங்கள்

**Customers** பகுதியில் பெயரையும் நிலுவையையும் பாருங்கள். ஒரே பெயரில் இருவர் இருந்தால் தொலைபேசி எண்ணையும் ஒப்பிடுங்கள். **Receive Payment** தேர்ந்து 2,000 உள்ளிடுங்கள். **Pay Full** தேர்ந்தெடுக்க வேண்டாம். பணம் பெற்ற முறையைத் தேர்ந்து உறுதிசெய்யுங்கள்.

வாடிக்கையாளருடன் பேரேட்டைப் பாருங்கள். கட்டணம் ஒருமுறை மட்டும் பதிவாகி நிலுவை 2,800 ஆக இருக்க வேண்டும்.

## 8.3 கடன் பணத்தை பாதுகாப்பா பெறுவது

ஒரு வழக்கமான வாடிக்கையாளர் பணம், காசோலை, அல்லது வங்கி பரிமாற்ற ரசீதோட வந்தா, வாடிக்கையாளர்கள் பட்டியலிலிருந்தோ அவரோட லெட்ஜரிலிருந்தோ பணம் பெறு கிளிக் பண்ணுங்க.

- வாடிக்கையாளரைத் தேர்ந்தெடுத்து, சாளரத்துக்குள்ள காட்டுற தற்போதைய மொத்த நிலுவை தொகையை உறுதிப்படுத்துங்க.

- பகுதி தொகை டைப் பண்ணுங்க, இல்ல முழு நிலுவையையும் தீர்க்க முழுசா செலுத்துங்க தட்டுங்க.

- பணம், அட்டை, வங்கி பரிமாற்றம், அல்லது காசோலை தேர்ந்தெடுங்க (கடனை புது கடனால அடைக்க முடியாதபடி CB POS கடனைத் தடுத்துடும்). காசோலை எண் அல்லது பரிமாற்ற ரெஃபரன்ஸ் மற்றும் தேவையான குறிப்பைப் போடுங்க.

- பணம் பதிவு செய்யுங்க கிளிக் பண்ணுங்க. CB POS லெட்ஜர் பதிவை எழுதி கிடைக்கும் கடனை உடனே அப்டேட் பண்ணிடும்.', '/pos/ta-25_customers_credit.png', 'கடன் புத்தகத்தில் பகுதிக் கட்டணத்தைப் பதிவிடுவது எப்படி?', '["guides"]', 'published', '1', '1798426800000', '1798426800000', '1798426800000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-second-billing-counter-ta', 'second-billing-counter', 'ta', 'second-billing-counter', 'கடையின் வலையமைப்பில் இரண்டாவது விற்பனை மேசை', 'முதன்மைக் கணினியை மையமாக வைத்து புதிய மேசைக்குத் தனி அடையாளம் கொடுங்கள்.', '## இரு கணினிகளிலும்

**Settings → Network → LAN Sync** இல் **Main PC (Hub)** தேர்ந்து IP முகவரியையும் போர்ட் எண்ணையும் குறியுங்கள். வழக்கமான போர்ட் 5555. பகிரப்பட்ட இரகசியச் சொல்லை அமைக்கவும்.

இரண்டாவது கணினியில் **Terminal (Connect to Main)** தேர்ந்து **TILL-2** போன்ற தனி அடையாளம் கொடுங்கள். முகவரி, போர்ட், இரகசியச் சொல்லை உள்ளிடுங்கள். இரண்டையும் மறுதொடக்கம் செய்து ஒரே பொருளின் விலையை ஒப்பிடுங்கள்.

## LAN சிங்க் அமைக்குற விதம் (போர்ட் 5555 )

- மெயின் கம்ப்யூட்டர்ல அமைப்புகள் → நெட்வொர்க் → LAN சிங்க் திறங்க. மெயின் பிசி (Hub) தேர்வு பண்ணி, அதோட உள்ளூர் IP அட்ரஸையும் போர்ட்டையும் (இயல்பு 5555 ) குறித்துட்டு, பலமான ஷேர் பண்ண சீக்ரெட் போடுங்க.

- ஒவ்வொரு கூடுதல் கவுன்டர்லயும் டெர்மினல் (மெயினுக்கு கனெக்ட் ஆகும்) தேர்வு பண்ணுங்க. தனி டெர்மினல் ஐடி கொடுத்து (உதா: TILL-2 — 2 முதல் 16 பெரிய எழுத்து, எண், கோடு), IP:5555 போட்டு, அதே ஷேர் பண்ண சீக்ரெட்டைப் பேஸ்ட் பண்ணுங்க.

- சிங்க் கனெக்‌ஷனை டெஸ்ட் பண்ணுங்க கிளிக் பண்ணி, எல்லா மாற்றங்களையும் சேமியுங்க அழுத்தி ரெண்டு கணினியையும் ரீஸ்டார்ட் பண்ணுங்க.

- Windows Firewall கேட்டா, உங்க Private கடை நெட்வொர்க்குல போர்ட் 5555 க்கு அனுமதி கொடுங்க.

- ஒரு கவுன்டர் பிசியை மாத்தினா மெயின் பிசியோட பதிவுசெய்த டெர்மினல்கள் பட்டியல்ல ஐடியை விடுவிக்கவும்… கிளிக் பண்ணுங்க. மெயின் பிசியை மாத்தினா டெர்மினல்ல நம்பின மெயின் பிசியை மறந்திடு அழுத்தி புது Hub-ஓட இணைங்க.', '/pos/ta-42_settings_network.png', 'கடையின் வலையமைப்பில் இரண்டாவது விற்பனை மேசை', '["guides"]', 'published', '1', '1798426860000', '1798426860000', '1798426860000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-supplier-warranty-returns-ta', 'supplier-warranty-returns', 'ta', 'supplier-warranty-returns', 'உத்தரவாதப் பழுதுபார்ப்புக்கு அனுப்பிய பொருளைக் கண்டறிதல்', 'தொலைபேசி தயாரா என்று வாடிக்கையாளர் கேட்டால் வழங்குநருக்கு அனுப்பிய குறிப்பு எண்ணை முதலில் பாருங்கள்.', '## பொருளைப் பெற்ற நாளிலிருந்து

ரசீதின் தொடர் எண்ணைப் பொருளுடன் ஒப்பிடுங்கள். கோளாறையும் பெற்ற உதிரிப்பாகங்களையும் எழுதுங்கள். வழங்குநருக்கு அனுப்பிய தேதியையும் குறிப்பு எண்ணையும் சேமியுங்கள்.

**At Supplier** பகுதியில் நிலையைப் பாருங்கள். 14 நாட்கள் கடந்தவற்றை **Overdue at Supplier** இல் பார்த்து வழங்குநரிடம் விசாரியுங்கள். பதிலைப் பதிவுசெய்து வாடிக்கையாளருக்குத் தெரிவியுங்கள்.

## 10.2 கோரிக்கைகள் பலகையில பழுதுபார்ப்பு & வழங்குநர் RMA கண்காணிப்பு

ஒரு வாடிக்கையாளரின் பொருளும் பின்னால ஷெல்ஃப்லயோ விநியோகஸ்தர் WhatsApp சாட்லயோ தொலைஞ்சு போகக் கூடாது. உத்தரவாதக் கோரிக்கைகள் பலகை நிம்மதியான மாஸ்டர்-டீடெய்ல் அமைப்பைப் பயன்படுத்துது — காப்பீடு பேட்ஜ்கள் ( காப்பீடு உள்ளது vs. காப்பீடு இல்லை / கட்டணம் உண்டு ) மற்றும் பொருளை வாங்கினதிலிருந்து வாடிக்கையாளர் திரும்ப எடுக்குறது வரைக்குமான கறாரான நிலை வரிசையோட!

1 வரிசை வடிகட்டிகள் தாமதமான விநியோகஸ்தர்களை உடனே ஃபாலோ-அப் பண்ண திறந்த கோரிக்கைகள் , வழங்குநரிடம் அனுப்பப்பட்டது , அல்லது சப்ளையரிடம் (14 நாட்களுக்கு மேல்) வடிகட்டிக்கு நேரடியா தாவலாம்.

2 முழு விவரப் பலகம் வாடிக்கையாளர் போன் நம்பர், சரியான வரிசை/IMEI எண், சொன்ன கோளாறு, வழங்குநர் அனுப்புதல் ரெஃபரன்ஸ், மற்றும் ஒவ்வொரு படியின் முழு வரலாற்றையும் ஒரே இடத்துல பாருங்க.

3 இருப்பு-பாதுகாப்பான தீர்வு இருப்பிலிருந்து மாற்று தேர்ந்தெடுத்தா, மாற்றுப் பொருள் தானாவே கையிருப்பிலிருந்து கழிஞ்சு சரியான StockMovement பதிவும் விழும்.

கோரிக்கை நிலை / உங்க கடையில இதோட அர்த்தம் / அடுத்த வழக்கமான செயல்

INTAKE / வாடிக்கையாளர் பொருளைக் கொடுத்துட்டார்; கோளாறு குறிப்பும் பெறுதல் சீட்டும் தயார். / பரிசோதனைக்கு நகர்த்துங்க, வழங்குநருக்கு அனுப்புங்க, அல்லது விலக்கு இருந்தா நிராகரிங்க.

IN_INSPECTION / உண்மையான கோளாறா இல்ல அடிபட்ட/நீர் சேதமான்னு உங்க டெக்னீசியன் சரிபாக்குறார். / விநியோகஸ்தருக்கு அனுப்புங்க, கடையிலேயே சரிசெய்யுங்க, அல்லது காரணத்தோட நிராகரிங்க.

SUPPLIER_DISPATCHED / பழுதுபார்க்க அல்லது மாற்றி வர பிராண்ட் ஏஜென்ட் அல்லது விநியோகஸ்தருக்கு அனுப்பப்பட்டிருக்கு. / திரும்பி வர்ற வரைக்கும் சப்ளையரிடம் (14 நாட்களுக்கு மேல்) வடிகட்டியில கவனிச்சுக்குங்க.

SUPPLIER_RETURNED / பொருள் கடைக்குத் திரும்பிடுச்சு; வழங்குநர் கிரெடிட் அல்லது பழுது செலவு பதிவு செய்யப்பட்டிருக்கு. / இறுதி முடிவைப் பதிவு பண்ணி RESOLVED நிலைக்கு நகர்த்துங்க.

RESOLVED / பழுதுபார்க்கப்பட்டாச்சு, இருப்பிலிருந்து மாற்றப்பட்டாச்சு, அல்லது பணம் திரும்பக் கொடுத்தாச்சு. காப்பீடு இல்லாட்டி வாடிக்கையாளர் கட்டணம் பதிவு செய்யப்பட்டிருக்கும். / பொருளை எடுக்க வாடிக்கையாளருக்குக் கால் பண்ணுங்க.

COLLECTED / வாடிக்கையாளர் பொருளைப் பெற்றுக்கொண்டார்; கோரிக்கை சுத்தமா முடிவடைஞ்சது. / முடிஞ்சது (கோரிக்கை பதிவு & செலவு அறிக்கைகளில் பாதுகாக்கப்படும்).', '/pos/ta-32_warranty_claims.png', 'உத்தரவாதப் பழுதுபார்ப்புக்கு அனுப்பிய பொருளைக் கண்டறிதல்', '["guides"]', 'published', '2', '1798426920000', '1798426920000', '1798426920000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-encrypted-shop-backups-ta', 'encrypted-shop-backups', 'ta', 'encrypted-shop-backups', 'கணினி பழுதானால் உங்கள் காப்புப் பிரதி மிஞ்சுமா?', 'தரவையும் காப்புப் பிரதியையும் ஒரே வட்டில் வைத்தால் இரண்டும் ஒரே நேரத்தில் போய்விடலாம்.', '## இன்றே ஒரு பிரதியைச் சோதியுங்கள்

**Settings → Data Safety → Backup** பகுதியில் வலுவான கடவுச்சொல் கொடுங்கள். உரிமையாளர் எடுக்கக்கூடிய பாதுகாப்பான வேறு இடத்தில் வையுங்கள். மறந்த கடவுச்சொல்லை CeyByte மீட்டுத் தர முடியாது.

ஒரு பிரதியை வேறு சாதனத்தில் வையுங்கள். சோதனைக் கணினியில் மீட்டமைத்து கடைசி பில்லையும் நிலுவைகளையும் ஒப்பிடுங்கள்.

## 15.2 என்க்ரிப்ட் செய்த 3-2-1 பேக்அப் வழிகாட்டி

பழைய, நம்பகமான 3-2-1 விதியை க் கடைப்பிடிங்க — உங்க டேட்டாவுக்கு மூணு நகல்கள், ரெண்டு வெவ்வேறு சேமிப்பு சாதனங்கள்ல, அதுல ஒரு நகல் கடைக் கட்டிடத்துக்கு வெளியில. CB POS இதை ரொம்பச் சுலபமாக்குது:

- ஒரே கடை பேக்அப் பாஸ்வேர்ட் அமைக்கவும்: அமைப்புகள் → தரவு பாதுகாப்பு → பேக்அப் ல பலமான, ஞாபகம் வச்சிக்கக்கூடிய ஒரு பாஸ்வேர்ட் போடுங்க. அந்த ஒரே பாஸ்வேர்ட் தான் கைமுறை பேக்அப் , மூடும்போது ஆட்டோ-பேக்அப் , ரீஸ்டோருக்கு முந்தைய பாதுகாப்பு ஸ்நேப்ஷாட் எல்லாத்தையும் என்க்ரிப்ட் பண்ணும். அதை எழுதிப் பூட்டிய பெட்டகத்துல வைங்க — அது இல்லாம CeyByte-ஆல கூட என்க்ரிப்ட் பேக்அப்பைத் திறக்க முடியாது.

- மூடும்போது ஆட்டோ-பேக்அப் ஆன்ல வச்சுக்கோங்க: அமைப்புகள் → சிஸ்டம் → பேக்அப் ல மூடும்போது ஆட்டோவா பேக்அப் பண்ணுங்க டிக் பண்ணி, 14–30 காப்புப்பிரதிகள் வச்சுக்கோங்க. பேக்அப் ஃபோல்டரை Google Drive அல்லது OneDrive ஃபோல்டரா அமைச்சா, ஒவ்வொரு சாயந்திரமும் வெளி நகல் தானா சேமிக்கப்படும்.

- வாராவாரம் பென்-டிரைவ் நகல் வீட்டுக்கு எடுத்துட்டுப் போங்க: ஒவ்வொரு ஞாயிற்றுக்கிழமை இரவும் இப்பவே பேக்அப் எடுங்க அழுத்தி, லேபிள் போட்ட USB டிரைவ்ல காபி பண்ணி வீட்டுல வைங்க — கவுன்டர் பக்கத்துல ஒட்டி வைக்காதீங்க.

- ரீஸ்டோர் முன்னாடி சரிபாருங்க: புது பிசி அமைக்கிறீங்களா? CB POS நிறுவி, அமைப்புகள் → தரவு பாதுகாப்பு → ரீஸ்டோர் ல பேக்அப் கோப்பைத் தேர்ந்தெடுத்து முதல்ல பேக்அப்பை சரிபார் அழுத்தி கோப்பும் பாஸ்வேர்டும் சரியா இருக்கானு உறுதிப்படுத்துங்க. அதுக்கப்புறம் தான் பேக்அப்பை ரீஸ்டோர் பண்ணுங்க அழுத்துங்க. எதையும் மாத்தும் முன்னாடி CB POS இப்ப இருக்கிற டேட்டாவுக்கு ஒரு பாதுகாப்பு நகல் எடுத்து வச்சுக்கும்.

- மாதாமாதம் பராமரிப்பு பண்ணுங்க: மாசத்துக்கு ஒருமுறை பராமரிப்பு தாவல்ல டேட்டாபேஸ் அளவைப் பார்த்து, ஒருமைப்பாட்டைச் செக் பண்ணுங்க ஓட்டி (சேதம் இல்லைனு உறுதிப்படுத்த), டேட்டாபேஸை ஆப்டிமைஸ் பண்ணுங்க ( VACUUM ) கிளிக் பண்ணுங்க — தேடல் எப்பவும் வேகமா இருக்கும்.

மின்வெட்டுல நிம்மதி: அமைப்புகள் → அம்சங்கள் ல மின்வெட்டு தானியங்கி சேமிப்பு ஆன்லயே வச்சுக்கோங்க (எல்லா 8 கடை வகைகளிலும் இயல்பா ஆன்ல இருக்கும்). வண்டியில 25 பொருட்கள் இருக்கும்போது கரண்ட் போனா, கணினியைத் திரும்ப ஆன் பண்ணி CB POS திறங்க — முடிக்காத பில் நீங்க விட்ட இடத்திலயே இருக்கும். மெயின் பிசிக்கு ஒரு சின்ன 650VA–1000VA UPS போட்டா ஹார்ட்வேரும் பாதுகாப்பா இருக்கும்.', '/pos/ta-43_settings_data_safety.png', 'கணினி பழுதானால் உங்கள் காப்புப் பிரதி மிஞ்சுமா?', '["guides"]', 'published', '2', '1798426980000', '1798426980000', '1798426980000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-profit-and-stock-value-ta', 'profit-and-stock-value', 'ta', 'profit-and-stock-value', 'அலமாரியிலுள்ள சரக்கின் மதிப்பும் இலாபமும் ஏன் வேறு?', 'ரூ. 80 வீதம் வாங்கிய பத்து பொருட்களை ரூ. 100 வீதம் விற்க வைத்திருக்கிறீர்கள். இப்போது இலாபம் எவ்வளவு?', '## விற்பனைக்கு முன்

**Reports → Inventory Valuation** இல் அடக்க விலை ரூ. 800. சில்லறை மதிப்பு ரூ. 1,000. வித்தியாசமான ரூ. 200 இன்னும் கிடைக்கவில்லை.

## மூன்று விற்றபின்

விற்பனை ரூ. 300. அந்த மூன்றின் செலவு ரூ. 240. மற்ற செலவுகளுக்கு முன் மொத்த இலாபம் ரூ. 60. மீதமுள்ள ஏழின் அடக்க விலை ரூ. 560. அறிக்கைகளை ஒப்பிடும்போது ஒரே தேதியைத் தேர்ந்தெடுங்கள்.', '/pos/ta-35_reports_hub.png', 'அலமாரியிலுள்ள சரக்கின் மதிப்பும் இலாபமும் ஏன் வேறு?', '["guides"]', 'published', '1', '1798427040000', '1798427040000', '1798427040000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-scanner-and-printer-ta', 'scanner-and-printer', 'ta', 'scanner-and-printer', 'கடை திறக்கும் முன் ஸ்கேனரையும் அச்சுப்பொறியையும் சோதியுங்கள்', 'பழக்கமான ஒரு பொருளும் சோதனை ரசீதும் இருந்தால் கோளாறு எங்கே எனக் கண்டுபிடிக்கலாம்.', '## முதலில் ஸ்கேனர்

வெற்றுப் பில்லில் ஒரு பொருளை ஸ்கேன் செய்யுங்கள். பெயர், விலை, அளவைப் பாருங்கள். எண் மட்டும் தெரிந்தால் ஸ்கேனரின் Enter அமைப்பைச் சரிபாருங்கள்.

## அச்சுப்பொறியைத் தேர்ந்தெடுங்கள்

Windows இயக்கிக்கு **Windows / System Spooler**, வலையமைப்புக்கு **Network IP**, பொருந்தும் USB சாதனத்துக்கு **Direct USB** தேர்ந்தெடுத்து சோதனை அச்சு எடுங்கள்.

## 14.5 பக்கம் 4 · ஹார்ட்வேர் (பிரிண்டர், லாச்சி & எடை இயந்திரம்)

உங்க கவுன்டருக்குப் பொருத்தமான வழியில தெர்மல் பிரிண்டரை இணைங்க: Windows பிரிண்டர் (டிரைவரோட ரொம்ப சுலபம்), நெட்வொர்க் பிரிண்டர் (IP முகவரி) , அல்லது நேரடி USB . VAT வரி விலைப்பட்டியல்களுக்கும் அறிக்கைகளுக்கும் தனி A4 பிரிண்டர் தேர்வு பண்ணுங்க. 80mm அல்லது 58mm அகலம், ஆட்டோ-பிரிண்ட், காபிகள் (1–5) அமைச்சுட்டு, CB POS திறந்த பிறகு USB கேபிள் போட்டீங்கன்னா பிரிண்டர் லிஸ்ட்டை ரீஃப்ரெஷ் பண்ணுங்க அழுத்துங்க.

வெட்டுதல் & லாச்சி தாவல்ல பாதி/முழு ஆட்டோ-வெட்டு, கூடுதல் வெறும் வரிகள், காசு பணத்துக்கு மட்டும் லாச்சி திறப்பு, லாச்சி பின் ( Pin 2 அல்லது Pin 5 ) அமைக்கலாம். எடைபோடும் இயந்திரம் தாவல்ல 2 இலக்க பார்கோட் முன்னொட்டு மற்றும் தசம இடங்களைப் போட்டா, எடை ஸ்டிக்கர்கள் துல்லியமான கிராம், விலையோட வண்டிக்கு வரும். கடையைத் திறக்கும் முன்னாடி டெஸ்ட் பிரிண்ட் மற்றும் லாச்சியைத் திற அழுத்திச் சரிபாருங்க.', '/pos/ta-41_settings_hardware.png', 'கடை திறக்கும் முன் ஸ்கேனரையும் அச்சுப்பொறியையும் சோதியுங்கள்', '["guides"]', 'published', '1', '1798427100000', '1798427100000', '1798427100000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-pharmacy-batch-setup-ta', 'pharmacy-batch-setup', 'ta', 'pharmacy-batch-setup', 'மருந்தகத்தில் தொகுதி எண்களும் காலாவதித் தேதிகளும்', 'ஒரே பார்கோட் கொண்ட இரண்டு பெட்டிகளின் காலாவதித் தேதிகள் வேறாக இருக்கலாம்.', '## சரக்கு வரும்போது

பொருளுக்குத் தொகுதி கண்காணிப்பை இயக்குங்கள். சரக்கு வரவுச் சீட்டில் ஒவ்வொரு தொகுதியின் எண், தேதி, அளவைத் தனியே இடுங்கள். விற்கும்போது திரையில் உள்ள எண்ணையும் கையிலுள்ள பெட்டியையும் ஒப்பிடுங்கள்.

## விரைவில் காலாவதியாகும் சரக்கு

30 நாள் வடிகட்டியில் தொடங்குங்கள். அலமாரியில் எண்களையும் அளவையும் சரிபார்த்து 60, 90 நாள் பட்டியல்களை வைத்து வழங்குநரிடம் பேசுங்கள். காலாவதியானவற்றை மருந்தக நடைமுறையின்படி தனியே கையாளுங்கள்.

## 6.4 தொகுதி கண்காணிப்பு, FEFO தேர்வு & காலாவதி பாதுகாப்பு

மருந்தகங்கள், பலசரக்கு கடைகள், அழகுசாதனங்கள் மற்றும் பாக்கெட் உணவுகளுக்கு CB POS ஒவ்வொரு ஸ்டாக் தொகுதியையும் தொகுதி எண் , காலாவதி தேதி ( MM/YY எனப் போடுவீங்க, அந்த மாச கடைசி நாளா சேமிப்பாகும்), மற்றும் தேவையானால் அந்த தொகுதிக்கான MRP விவரத்தோட கண்காணிக்குது. விற்பனையின்போது CB POS FEFO (First-Expiry-First-Out) வரிசையைப் பயன்படுத்துது: சீக்கிரம் காலாவதியாகுற தொகுதி முதல்ல வரும், அப்புறம் பழைய சரக்கு வரும். அதனால புதுசா வந்த பொருட்கள் பழைய பாக்கெட்களுக்கு முன்னாடி தங்கிப் போகாது.', '/pos/ta-20_expiring_batches.png', 'மருந்தகத்தில் தொகுதி எண்களும் காலாவதித் தேதிகளும்', '["guides"]', 'published', '1', '1798427160000', '1798427160000', '1798427160000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-why-i-built-cb-pos-ta', 'why-i-built-cb-pos', 'ta', 'why-i-built-cb-pos', 'நான் ஏன் CB POS உருவாக்கினேன்?', 'நான் ஆகாஷ் ஹசேந்திர. இலங்கையில் புதிதாகக் கடை திறப்பவருக்கு நல்ல விற்பனை மென்பொருளை இலவசமாகக் கொடுப்பது எப்படி என்று இரண்டு ஆண்டுகளுக்கு முன்பு யோசிக்கத் தொடங்கினேன்.', 'முதல் விற்பனைக்கு முன்பே வாடகை, சரக்கு, கணினி எனப் பல செலவுகள் இருக்கின்றன. பில் போடவும் சரக்கைப் பார்க்கவும் கடன் புத்தகம் வைக்கவும் இன்னொரு மாதக் கட்டணம் ஏன் என்று தோன்றியது.

## சிறிய கடைக்கும் நல்ல கருவிகள்

பெரிய அங்காடியைப் போலவே கிராமத்துக் கடைக்கும் நாள் முடிவில் சரியான கணக்கு தேவை. அதற்காகத் தனியாக CB POS உருவாக்கினேன். இலங்கை முழுவதும் வணிகர்கள் தங்கள் மொழியில் கணக்குகளை மின்னணு முறையில் வைத்திருக்க வழி செய்வதே என் நோக்கம்.

## நிலையான பதிப்பு வந்துவிட்டது

CB POS 1.5.0 இணையம் இல்லாமலும் Windows இல் தமிழ், சிங்களம், ஆங்கிலத்தில் இயங்கும். [பதிவிறக்குங்கள்](/ta/download/). எதிர்காலப் புதுப்பிப்புகளையும் இலவசமாக வழங்குவேன் என்பது என் உறுதி.

## உங்கள் கடையில் என்ன நடக்கிறது என்று சொல்லுங்கள்

வரிசை நீளும்போது எந்தப் படியில் தாமதமாகிறது? நீங்கள் செய்ததையும் எதிர்பார்த்த முடிவையும் [எனக்கு எழுதுங்கள்](/ta/feedback/). தனிப்பட்ட விவரங்களை நீக்கிவிடுங்கள். உங்கள் அனுபவம் இன்னொரு கடைக்கும் உதவும்.', '/pos/ta-04_pos_checkout.png', 'நான் ஏன் CB POS உருவாக்கினேன்?', '["stories"]', 'published', '1', '1798390800000', '1798390800000', '1798390800000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-close-a-cash-drawer-ta', 'close-a-cash-drawer', 'ta', 'close-a-cash-drawer', 'ஷிப்ட் முடிவில் பணப்பெட்டியில் உள்ள வேறுபாட்டைக் கண்டுபிடிப்போம்', 'திரையில் ரூ. 23,000. பெட்டியில் ரூ. 21,800. பாண் கொண்டுவந்த ஓட்டுநருக்கு யாராவது பணம் கொடுத்தார்களா?', '## பணம் எங்கு சென்றது?

ஆரம்பச் சில்லறை ரூ. 5,000. பண விற்பனை ரூ. 18,000. அட்டையில் வந்த ரூ. 4,000 பெட்டியில் சேராது. பாணுக்கு ரூ. 1,200 கொடுத்ததும் மீதி ரூ. 21,800.

கொடுக்கும்போதே **Cash Out** இல் காரணத்தை எழுதுங்கள். கூடுதல் சில்லறையை **Cash In** இல் இடுங்கள். **End Shift** தேர்ந்து எண்ணிய தொகையைப் பதிவிடுங்கள். வித்தியாசம் இருந்தால் ரசீதுகளையும் நாணயத் தட்டின் கீழும் பாருங்கள். காரணத்தை எழுதி **Close Shift & Print** தேர்ந்து காப்பெடுங்கள்.

## ரெண்டு அமைதியான படிகள்ல நாளை முடிப்பது

- ஷிப்ட் திரையைத் திறந்து ஷிப்ட்டை முடிங்க கிளிக் பண்ணுங்க.

- படி 1: பணத்தை எண்ணுங்க (கண்மூடி எண்ணிக்கை): சிஸ்டம் எதிர்பார்க்கிற தொகையை முதல்ல பார்க்காமலே — ஆரம்ப காசோட சேர்த்து — பெட்டியில இருக்கிற ஒவ்வொரு உண்மையான நோட்டையும் சில்லறை காசையும் எண்ணுங்க. இந்த கண்மூடி எண்ணிக்கை குருட்டாம்போக்கான அனுமானத்தைத் தடுத்து, நேர்மையான பொறுப்புணர்வை வளர்க்கும். அடுத்து கிளிக் பண்ணுங்க.

- படி 2: பரிசீலனை & மூடு: CB POS பக்கத்துல பக்கத்துல எதிர்பார்த்தது , உண்மையானது , வித்தியாசம் ஆகியவற்றைக் காட்டும். வித்தியாசம் 0.00 இல்லாம வேற எதுவா இருந்தாலும், காரண வகையைத் தேர்ந்தெடுத்து ( காசு பெட்டி பிழை , தவறாக எண்ணப்பட்டது , விளக்க முடியாத பற்றாக்குறை , அல்லது மற்றவை ), வித்தியாசத்துக்கான காரணம் கட்டத்துல தெளிவான குறிப்பை டைப் பண்ணுங்க.

- Z-அறிக்கை பிரிண்ட் & பேக்அப்: ஷிப்ட்டை மூடு & பிரிண்ட் செய் கிளிக் பண்ணுங்க. பிரிண்டர் ஆஃப்ல இருந்தாலோ பேப்பர் தீர்ந்திருந்தாலோ, ஷிப்ட் பாதுகாப்பா மூடியாச்சுன்னு CB POS சொல்லிட்டு மறுபடி முயற்சி அல்லது பிரிண்ட் பண்ணாம தொடருங்க ன்னு வாய்ப்பு தரும். உடனே USB டிரைவ் அல்லது வேற ஃபோல்டர்ல பாதுகாப்பான பேக்அப் எடுக்கச் சொல்லும் அறிவிப்பை ஏற்றுக்கங்க.

Rs. 200 பற்றாக்குறையை அமைதியா கையாளுறது: திருட்டுன்னு உடனே கவலைப்படுறதுக்கு முன்னாடி மூணு சாதாரண காரணங்களைப் பாருங்க: டெலிவரி பையனுக்கு கொடுத்து பதிய மறந்த காசு எடுங்க , சில்லறை தட்டுக்கு அடியில நழுவின நோட்டு, இல்லேன்னா வாடிக்கையாளருக்குத் தப்பா கொடுத்த மீதி. உண்மையான எண்ணிக்கையை நேர்மையா பதிஞ்சு குறிப்பு எழுதுங்க — ஒரு வாரத்துல, ஷிப்ட் வித்தியாச அறிக்கை (அத். 12) அது ஒருமுறை நடந்த தப்பா இல்ல தொடர் பழக்கமான்னு காட்டிடும்.

கண்டி மளிகைக் கடையோட அருமையான பழக்கம்: ஒரு சின்ன Rs. 5,000 சில்லறை பெட்டியைத் தனியா வச்சுக்கங்க. கடை மூடும்போது நாளைக்கான ஆரம்ப Rs. 5,000-ஐ முதல்ல அந்த பெட்டியில எடுத்து வச்சிட்டு, மீதி பணத்தை Z-அறிக்கை நிகர தொகையோட ஒப்பிட்டு கவர்ல வைங்க. அடுத்த நாள் காலை திறக்குறது ஒரு நிமிஷத்துக்குக் கூட ஆகாது.

இணைப்பு: கட்டண மொத்தங்களை POS பில்லிங் (அத். 3) -ல இருந்து எடுக்கும் · பாதுகாப்பான பேக்அப் (அத். 15) -ஐ தூண்டும் · வித்தியாசம் & பண நகர்வு வரலாறு அறிக்கைகள் (அத். 12) மற்றும் தணிக்கை பதிவுகள் (அத். 13) -க்குப் போகும்.', '/pos/ta-07_pos_shift_close.png', 'ஷிப்ட் முடிவில் பணப்பெட்டியில் உள்ள வேறுபாட்டைக் கண்டுபிடிப்போம்', '["guides"]', 'published', '2', '1798387200000', '1798387200000', '1798387200000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-buy-by-the-carton-sell-by-the-piece-ta', 'buy-by-the-carton-sell-by-the-piece', 'ta', 'buy-by-the-carton-sell-by-the-piece', 'பெட்டியாக வாங்கி ஒவ்வொன்றாக விற்பது எப்படி?', 'ஐந்து பெட்டிகளில் 120 சவர்க்காரக் கட்டிகள். சரக்கில் எப்படிச் சேர்ப்பது?', '## அலகுகளை அமைக்கவும்

**Product Editor** இல் விற்பனை அலகாகக் கட்டியையும் **Purchase Unit** ஆகப் பெட்டியையும் தேர்ந்தெடுங்கள். பெட்டிக்கு 24 கட்டிகள் என்றால் **Conversion Factor** மதிப்பு 24.

## நான்கு பெட்டிகள் மட்டுமே வந்தால்?

**Purchasing → Goods Received → New GRN** இல் கிடைத்த நான்கு பெட்டிகளை உள்ளிடுங்கள். 96 கட்டிகள் சேரும். பெட்டி எண்ணிக்கையில் 96 போட்டால் மீண்டும் 24 ஆல் பெருக்கப்படும். விலைப்பட்டியலை ஒப்பிட்டு உறுதிசெய்யுங்கள். மீதி வரும் வரை ஆர்டர் **Partly Received** என இருக்கும்.', '/pos/ta-23_purchasing_grn.png', 'பெட்டியாக வாங்கி ஒவ்வொன்றாக விற்பது எப்படி?', '["guides"]', 'published', '1', '1798387200000', '1798387200000', '1798387200000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-recover-an-unfinished-bill-ta', 'recover-an-unfinished-bill', 'ta', 'recover-an-unfinished-bill', 'மின்சாரம் போனபின் பாதியில் நின்ற பில்லை மீட்பது எப்படி?', 'மீண்டும் ஸ்கேன் செய்வதற்கு முன் அதே கணினியில் சேமித்த பில்லைப் பாருங்கள்.', '## விற்பனையைத் தொடருங்கள்

**Unfinished Bill Found** திரையில் நேரம், பொருள் எண்ணிக்கை, மொத்தத்தை ஒப்பிடுங்கள். **Continue** அல்லது **Enter** அழுத்தி கடைசிப் பொருட்களைக் கூடையுடன் ஒப்பிட்டு விடுபட்டவற்றை மட்டும் சேருங்கள்.

அட்டைக் கட்டணம் வெற்றி பெற்றதா என்பதை இந்தத் திரை காட்டாது. மீண்டும் வசூலிக்கும் முன் கட்டண இயந்திரத்தில் சரிபாருங்கள்.

## எப்போது நீக்கலாம்?

பில் யாருக்கும் தேவையில்லை என்பதை உறுதிசெய்த பிறகே **Discard** தேர்ந்தெடுங்கள். அது நிரந்தரமாக நீங்கும். **Autosave temporarily unavailable** தெரிந்தால் தரவுத்தள இணைப்பைப் பாருங்கள். அதுவரை தனியாகக் குறித்துவையுங்கள்.', '/pos/ta-recovery.png', 'மின்சாரம் போனபின் பாதியில் நின்ற பில்லை மீட்பது எப்படி?', '["guides", "releases"]', 'published', '1', '1798329600000', '1798329600000', '1798329600000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-daily-price-board-ta', 'daily-price-board', 'ta', 'daily-price-board', 'இன்றைய விலைகளை மாற்றி சீட்டுகளை அச்சிடுவது எப்படி?', 'வெங்காய விலை மாறினால் அலமாரியிலும் பில்லிலும் ஒரே விலை தெரிய வேண்டும்.', '## காலை விலைப்பட்டியல்

அடிக்கடி விலை மாறும் பொருட்களுக்கு **Product Editor → Price Changes Often** இயக்கிச் சேமியுங்கள். **F11** அழுத்தி இன்றைய விலைகளை உள்ளிடுங்கள். மாற்றிய பொருட்களின் எண்ணிக்கையைப் பாருங்கள்.

**Save Prices** அல்லது **Enter** மூலம் சேமியுங்கள். சீட்டுகள் தேவைப்பட்டால் **Save & Print Labels** தேர்ந்தெடுங்கள். பழைய சீட்டுகளை மாற்றி ஒவ்வொரு பொதியையும் ஸ்கேன் செய்யுங்கள். வேறு மேசையில் விலை மாறியிருந்தால் பட்டியலை மீண்டும் திறந்து காசாளருடன் உறுதிசெய்யுங்கள்.

## 9.2 30 நொடியில காலை விலை மாற்றம் — தினசரி விலைப் பலகை ( F11 )

காய்கறி, முட்டை, மீன், கேஸ், சிமென்ட் மாதிரி தினமும் மாறுற பொருட்களை பொருள் திருத்தப் பக்கத்துல (அத்தி. 5) அடிக்கடி விலை மாறும் (விலைப் பலகை) டிக் பண்ணி வைங்க. தினமும் காலையில POS கவுண்டரிலிருந்து F11 அழுத்தினா ஒரே நிம்மதியான விலை-மாற்ற அட்டவணை திறக்கும் ( அமைப்புகள் → அம்சங்கள் -ல ஆன் பண்ணி, திருத்த அனுமதியுள்ள டெர்மினல்கள்ல கிடைக்கும்).', '/pos/ta-28_price_board.png', 'இன்றைய விலைகளை மாற்றி சீட்டுகளை அச்சிடுவது எப்படி?', '["guides", "releases"]', 'published', '1', '1798329600000', '1798329600000', '1798329600000') ON CONFLICT DO NOTHING;
INSERT INTO blog_posts (id, translation_key, locale, slug, title, excerpt, body_md, cover_image_key, cover_alt, tags, status, reading_minutes, published_at, created_at, updated_at) VALUES ('guide-expiry-order-at-checkout-ta', 'expiry-order-at-checkout', 'ta', 'expiry-order-at-checkout', 'எந்தப் பால் பொதியை முதலில் விற்க வேண்டும்?', 'திங்கட்கிழமை வந்த ஆறு பொதிகள் ஜனவரி 18 இலும் வியாழன் வந்த நான்கு ஜனவரி 12 இலும் காலாவதியாகும். எதை முன் வைப்பது?', '## அருகிலுள்ள தேதி முதலில்

முதலில் காலாவதியாகும் பொருளை முதலில் வழங்கும் **FEFO** முறையில் வியாழன் வந்த நான்கை முன் வையுங்கள். தொகுதி கண்காணிப்பை இயக்கி வரவுச் சீட்டில் தொகுதி எண், அளவு மற்றும் தேதியைத் தனியே பதியுங்கள்.

தேதி ஒன்றாக இருந்தால் முதலில் வந்த தொகுதி முன்னே வரும். தேதி இல்லாதவை கடைசியில் வரும். ஐந்து விற்றபின் அலமாரியில் ஐந்து இருந்தாலும் ஜனவரி 12 தேதியுள்ள ஒன்று மீதமிருந்தால் தொகுதிப் பதிவைப் பாருங்கள்.

## 6.4 தொகுதி கண்காணிப்பு, FEFO தேர்வு & காலாவதி பாதுகாப்பு

மருந்தகங்கள், பலசரக்கு கடைகள், அழகுசாதனங்கள் மற்றும் பாக்கெட் உணவுகளுக்கு CB POS ஒவ்வொரு ஸ்டாக் தொகுதியையும் தொகுதி எண் , காலாவதி தேதி ( MM/YY எனப் போடுவீங்க, அந்த மாச கடைசி நாளா சேமிப்பாகும்), மற்றும் தேவையானால் அந்த தொகுதிக்கான MRP விவரத்தோட கண்காணிக்குது. விற்பனையின்போது CB POS FEFO (First-Expiry-First-Out) வரிசையைப் பயன்படுத்துது: சீக்கிரம் காலாவதியாகுற தொகுதி முதல்ல வரும், அப்புறம் பழைய சரக்கு வரும். அதனால புதுசா வந்த பொருட்கள் பழைய பாக்கெட்களுக்கு முன்னாடி தங்கிப் போகாது.', '/pos/ta-20_expiring_batches.png', 'எந்தப் பால் பொதியை முதலில் விற்க வேண்டும்?', '["guides", "releases"]', 'published', '1', '1798329600000', '1798329600000', '1798329600000') ON CONFLICT DO NOTHING;
