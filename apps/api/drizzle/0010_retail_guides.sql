-- Retail guides. Preserve matching drafts, translations and edited posts.
INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-choose-free-pos-en','choose-free-pos','choose-free-pos','en','How to choose free POS software for a Sri Lankan shop','Take a difficult sale to the demo. A tidy screen with one item tells you very little about the queue on a Saturday.','## Try your own basket

Pick a packet with a barcode, a loose item and a product sold on credit. Ask the person who normally works the counter to make a bill, remove a mistaken item and find the customer. Note every step that needs help.

## Test the part after the sale

On a trial installation, print a receipt in the language your customers use. Find the bill again and check the remaining stock. Ask how you would move the records to another PC. A free licence is useful only if you can live with the answers.

[Try the CB POS sample checkout](/en/demo/)','/pos/en-04_pos_checkout.png','Checkout basket','published',1,'["guides"]',unixepoch() * 1000 - 0,unixepoch() * 1000 - 0,unixepoch() * 1000 - 0)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-choose-free-pos-si','choose-free-pos','choose-free-pos','si','කඩේට ගැළපෙන නොමිලේ POS එකක් තෝරන්නේ කොහොමද?','එක බඩුවක් බිලට දාලා පෙන්නුවට සෙනසුරාදා පෝලිම හැදෙන වෙලාවට වැඩේ ලේසිද කියලා තේරෙන්නේ නැහැ.','## කඩේ නිතර වෙන ගනුදෙනුවක් අරන් යන්න

බාර්කෝඩ් තියෙන පැකට් එකක්, කිරලා දෙන බඩුවක්, ණයට ගන්න කෙනෙක් තෝරගන්න. හැමදාම බිල් දාන කෙනාටම බිල හදන්න දෙන්න. වැරදිලා දෙපාරක් වැටුණු බඩුවක් අයින් කරගන්න පුළුවන්ද බලන්න.

## බිල දුන්නට පස්සේ වැඩත් තියෙනවා

කඩේ අයට කියවන්න පුළුවන් භාෂාවෙන් බිලක් මුද්‍රණය කරන්න. ආයෙත් ඒ බිල හොයලා ඉතුරු තොගය බලන්න. පරිගණකය මාරු කළොත් පරණ ගිණුම් ගෙනියන හැටිත් අහගන්න.

[බිලක් හදලා බලන්න](/si/demo/)','/pos/si-04_pos_checkout.png','බිලට එකතු කළ බඩු','published',1,'["guides"]',unixepoch() * 1000 - 0,unixepoch() * 1000 - 0,unixepoch() * 1000 - 0)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-choose-free-pos-ta','choose-free-pos','choose-free-pos','ta','கடைக்கு இலவச POS தெரிவு செய்வது எப்படி?','ஒரு பொருளுக்குப் பில் போடுவது இலகு. சனிக்கிழமை கூட்ட நேரத்தில் நடக்கும் விற்பனை ஒன்றை வைத்துச் சோதித்துப் பாருங்கள்.','## கடையில் வேலை செய்பவரிடம் கொடுத்துப் பாருங்கள்

பார்கோட் உள்ள பக்கற் ஒன்று, நிறுத்து விற்கும் பொருள் ஒன்று, கடனுக்கு வாங்கும் வாடிக்கையாளர் ஒருவர். வழக்கமாகப் பில் போடுபவரே இந்தக் கணக்கைப் போடட்டும். ஒரே பொருள் இருமுறை வந்தால் ஒன்றை நீக்க முடியுமா?

## பில் கொடுத்த பிறகும் வேலை இருக்கிறது

வாடிக்கையாளரின் மொழியில் ரசீது அச்சிட்டுப் பாருங்கள். அந்த பில்லை மீண்டும் தேடி இருப்பைச் சரிபாருங்கள். கணினியை மாற்ற நேர்ந்தால் பழைய கணக்கை எப்படி எடுத்துச் செல்வது என்பதையும் கேட்டறியுங்கள்.

[மாதிரி விற்பனை செய்து பார்க்க](/ta/demo/)','/pos/ta-04_pos_checkout.png','பில்லில் சேர்த்த பொருட்கள்','published',1,'["guides"]',unixepoch() * 1000 - 0,unixepoch() * 1000 - 0,unixepoch() * 1000 - 0)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-pos-cost-sri-lanka-en','pos-cost-sri-lanka','pos-cost-sri-lanka','en','How much does a POS system cost in Sri Lanka?','Two quotes can look thousands of rupees apart because only one includes the printer. Put both on the same footing before comparing.','## Work out the first year

Suppose equipment costs Rs. 35,000, setup costs Rs. 5,000 and support costs Rs. 1,500 a month. That is Rs. 58,000 in year one before paper. These are example figures, not market prices. Cross out equipment you already own only after testing it.

## Price the second year separately

Ask which fees recur, whether visits cost extra and who replaces faulty equipment. CB POS charges no software subscription. That removes one line from the quote, while paper, hardware and any technician you hire still cost money.

[Check a printer before buying](/en/docs/hardware/receipt-printer/)','/pos/en-41_settings_hardware.png','Printer and hardware settings','published',1,'["guides"]',unixepoch() * 1000 - 1,unixepoch() * 1000 - 1,unixepoch() * 1000 - 1)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-pos-cost-sri-lanka-si','pos-cost-sri-lanka','pos-cost-sri-lanka','si','කඩේට POS එකක් දාන්න ඇත්තටම කීයක් යයිද?','ගණන් දෙකක් අරන් බලද්දී එකක ප්‍රින්ටරයත් ඇතුළත්. අනිකේ තියෙන්නේ වැඩසටහනේ ගාණ විතරයි. මුලින් දෙකේම අඩංගු දේ ලියමු.','## පළමු අවුරුද්ද හදලා බලමු

උදාහරණයකට උපකරණ රු. 35,000යි. සවි කරන්න රු. 5,000යි. නඩත්තුව මාසෙට රු. 1,500 නම් අවුරුද්දට රු. 18,000යි. එකතුව රු. 58,000යි. බිල් රෝල් තවම එකතු කරලා නැහැ. මේ ගණන් උදාහරණයක් විතරයි.

## ලබන අවුරුද්දෙත් ගෙවන්නේ මොනවටද?

කඩේට ඇවිත් බලන්න වෙනම අය කරනවද අහන්න. CB POS එකට මාසික ගාස්තුවක් නැහැ. ඒත් උපකරණ, කඩදාසි සහ පිටතින් ගන්න සේවාවලට යන ගාණ වෙන් කරගන්න.

[ප්‍රින්ටරය සෝදිසි කරන හැටි](/si/docs/hardware/receipt-printer/)','/pos/si-41_settings_hardware.png','ප්‍රින්ටරය ඇතුළු උපකරණ සැකසුම්','published',1,'["guides"]',unixepoch() * 1000 - 1,unixepoch() * 1000 - 1,unixepoch() * 1000 - 1)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-pos-cost-sri-lanka-ta','pos-cost-sri-lanka','pos-cost-sri-lanka','ta','கடைக்கு POS போட மொத்தம் எவ்வளவு செலவாகும்?','ஒருவர் பிரிண்டரையும் சேர்த்து விலை சொல்கிறார். மற்றவர் மென்பொருளுக்கு மட்டும் விலை சொல்கிறார். இரண்டு விலைகளையும் நேரே ஒப்பிட முடியுமா?','## முதல் வருடக் கணக்கு

உதாரணத்துக்கு உபகரணங்கள் ரூ. 35,000, பொருத்தும் கூலி ரூ. 5,000, மாதப் பராமரிப்பு ரூ. 1,500 என வைப்போம். பன்னிரண்டு மாதங்களுக்கும் சேர்த்து ரூ. 58,000 வரும். பில் ரோல் செலவு இதில் இல்லை. இவை சந்தை விலைகள் அல்ல.

## அடுத்த வருடம் எதற்குக் காசு கட்ட வேண்டும்?

கடைக்கு வந்து பார்க்கத் தனிக் கட்டணமா என்று கேளுங்கள். CB POS மென்பொருளுக்கு மாதச் சந்தா இல்லை. பிரிண்டர், பில் ரோல், வெளியிலிருந்து பெறும் தொழில்நுட்ப உதவி ஆகியவற்றுக்குத் தனியே கணக்கிடுங்கள்.

[பிரிண்டரைச் சோதிக்க](/ta/docs/hardware/receipt-printer/)','/pos/ta-41_settings_hardware.png','பிரிண்டரும் ஏனைய கருவிகளும்','published',1,'["guides"]',unixepoch() * 1000 - 1,unixepoch() * 1000 - 1,unixepoch() * 1000 - 1)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-free-or-paid-pos-en','free-or-paid-pos','free-or-paid-pos','en','Free or paid POS software? Compare the support you actually need','Imagine the printer stops at six on Friday evening. Who can get a receipt out before the next customer leaves?','## Write down the jobs you can cover

If someone in the shop can install software, make backups and test a spare printer, a self-managed setup may work well. Have that person show a second member of staff where the backup lives.

## Ask for a specific promise

If you need weekend call-outs, ask a supplier for hours, response times and charges in writing. A monthly fee alone guarantees none of these. Try the same sale in both systems and compare the effort to fix a mistake.

[Explore features by shop type](/en/features/)','/pos/en-reports.png','Shop reports','published',1,'["guides"]',unixepoch() * 1000 - 2,unixepoch() * 1000 - 2,unixepoch() * 1000 - 2)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-free-or-paid-pos-si','free-or-paid-pos','free-or-paid-pos','si','නොමිලේ POS එකක් ඇතිද? සල්ලි දීලා එකක් ගන්න ඕනද?','සිකුරාදා හවස හයට ප්‍රින්ටරය නතර වුණා කියමු. එතකොට කාටද කතා කරන්නේ?','## කඩේම කරගන්න පුළුවන් වැඩ

වැඩසටහන දාගන්න, බැකප් ගන්න, වෙන ප්‍රින්ටරයක් සම්බන්ධ කරන්න දන්න කෙනෙක් ඉන්නවා නම් තමන්ම වැඩ ටික කරගන්න පුළුවන්. ඒ කෙනා නිවාඩු දවසට බැකප් එක හොයාගන්න තව කෙනෙකුටත් පෙන්වන්න.

## ගාස්තුවට ලැබෙන සේවය අහගන්න

සති අන්තයේ කඩේට එනවද, එන්න කොච්චර වෙලා යනවද, ඒකටත් ගෙවන්න ඕනද කියලා ලියලා ගන්න. මාසික ගාස්තුවක් ගෙව්ව පමණින් සේවා ඔක්කොම ලැබෙනවා කියලා කියන්න බැහැ.

[කඩේ හැටියට පහසුකම් බලන්න](/si/features/)','/pos/si-35_reports_hub.png','කඩේ වාර්තා','published',1,'["guides"]',unixepoch() * 1000 - 2,unixepoch() * 1000 - 2,unixepoch() * 1000 - 2)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-free-or-paid-pos-ta','free-or-paid-pos','free-or-paid-pos','ta','இலவச POS போதுமா, காசு கொடுத்து வாங்க வேண்டுமா?','வெள்ளிக்கிழமை மாலை ஆறு மணிக்குப் பிரிண்டர் நின்றுவிட்டால் யாரைக் கூப்பிடுவீர்கள்? அந்தப் பதிலில் தான் தெரிவின் ஒரு பகுதி இருக்கிறது.','## நீங்களே செய்யக்கூடிய வேலைகள்

மென்பொருளை நிறுவவும் காப்புப் பிரதி எடுக்கவும் மாற்றுப் பிரிண்டரைப் பொருத்தவும் கடையில் ஒருவருக்குத் தெரிந்தால் நீங்களே பராமரிக்கலாம். அவர் இல்லாத நாளிலும் காப்புப் பிரதி எங்கிருக்கிறது என்று இன்னொருவருக்குத் தெரிய வேண்டும்.

## சேவைக்கு என்ன நிபந்தனை?

சனி, ஞாயிறு கடைக்கு வருவார்களா, எவ்வளவு நேரம் எடுக்கும், பயணச் செலவு தனியா என்று எழுத்தில் கேளுங்கள். மாதக் கட்டணம் கட்டுவதால் மட்டும் இவை எல்லாம் கிடைக்கும் எனக் கொள்ள முடியாது.

[கடை வகைக்கு ஏற்ற வசதிகள்](/ta/features/)','/pos/ta-35_reports_hub.png','கடை அறிக்கைகள்','published',1,'["guides"]',unixepoch() * 1000 - 2,unixepoch() * 1000 - 2,unixepoch() * 1000 - 2)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-move-credit-book-en','move-credit-book','move-credit-book','en','Moving a handwritten credit book without counting debts twice','A customer’s page shows three purchases and two repayments. The figure to carry over is the balance on the day you switch.','## Agree on a closing figure

Mark the last paper entry with the date. Add purchases of Rs. 1,200, Rs. 800 and Rs. 500. Subtract payments of Rs. 700 and Rs. 300. The balance is Rs. 1,500. Confirm it with the customer and keep the page.

## Check the first repayment

Use the opening balance procedure for your installation. Do not ring old purchases through checkout again. If the customer pays Rs. 500 the next day, the ledger should show Rs. 1,000. Resolve a difference before moving the next account.

[Record a part payment](/en/blog/customer-credit/)','/pos/en-credit.png','Customer credit ledger','published',1,'["guides"]',unixepoch() * 1000 - 3,unixepoch() * 1000 - 3,unixepoch() * 1000 - 3)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-move-credit-book-si','move-credit-book','move-credit-book','si','ණය පොතෙන් පරිගණකයට මාරු වෙද්දී ණය දෙපාරක් වැටෙන්නේ ඇයි?','පොතේ පිටුව පුරාම තියෙන ගනුදෙනුයි අන්තිමට ඉතුරු ගාණයි දෙකම දැම්මොත් ගාණ වරදිනවා.','## පොතේ ඉරක් ඇඳලා දිනය දාන්න

රු. 1,200ට, 800ට, 500ට බඩු අරන්. දෙපාරකට රු. 700කුයි 300කුයි ගෙවලා. ඉතිරි රු. 1,500යි. පාරිභෝගිකයා එක්ක ගාණ බලලා පරණ පිටුවත් තියාගන්න.

## පළමු ගෙවීම බලන්න

ආරම්භක ශේෂය ඇතුළත් කරන ක්‍රමය තහවුරු කරගෙන ඒ ගාණ විතරක් ගන්න. පරණ බඩුවලට ආයෙ බිල් දාන්න එපා. පහුවදා රු. 500ක් දුන්නොත් ඉතුරු රු. 1,000යි. ඒක හරි නම් ඊළඟ ගිණුමට යන්න.

[ණයෙන් කොටසක් ගෙවූ විට](/si/blog/customer-credit/)','/pos/si-25_customers_credit.png','පාරිභෝගික ණය පොත','published',1,'["guides"]',unixepoch() * 1000 - 3,unixepoch() * 1000 - 3,unixepoch() * 1000 - 3)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-move-credit-book-ta','move-credit-book','move-credit-book','ta','கடன் கொப்பியிலிருந்து கணினிக்கு மாறும்போது ஒரே கடன் இருமுறை வராமல் இருக்க','கொப்பியில் எழுதிய ஒவ்வொரு விற்பனையையும் இன்றைய மீதியையும் சேர்த்துப் பதிந்தால் கணக்கு கூடிவிடும்.','## ஒரு திகதியில் கணக்கை முடிக்கவும்

ரூ. 1,200, 800, 500 என மூன்று தடவை சாமான் வாங்கியவர் ரூ. 700, 300 என இரண்டு தடவை தந்திருக்கிறார். தரவேண்டிய மீதி ரூ. 1,500. அவருடன் சரிபார்த்து அந்த இடத்தில் திகதியிட்டு ஒரு கோடு கீறுங்கள். கொப்பியை வைத்திருங்கள்.

## அடுத்த கொடுப்பனவைப் பாருங்கள்

ஆரம்ப மீதியைப் பதியும் முறையை உறுதிசெய்து அந்தத் தொகையை மட்டும் எடுங்கள். பழைய சாமானுக்கு மீண்டும் பில் போட வேண்டாம். மறுநாள் ரூ. 500 தந்தால் மீதி ரூ. 1,000 ஆக வேண்டும்.

[கடனில் ஒரு பகுதியைச் செலுத்தும்போது](/ta/blog/customer-credit/)','/pos/ta-25_customers_credit.png','வாடிக்கையாளர் கடன் கணக்கு','published',1,'["guides"]',unixepoch() * 1000 - 3,unixepoch() * 1000 - 3,unixepoch() * 1000 - 3)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-grocery-existing-pc-en','grocery-existing-pc','grocery-existing-pc','en','Set up a grocery counter on the PC you already own','Before ordering a touch screen, give the shop computer a short trial with five products you sell every day.','## Check Windows first

Open Settings, System, About. Check for 64-bit Windows 10 version 1809 or later, or Windows 11. Check the full installation requirements as well. Back up existing business files before changing the machine.

## Build a small trial basket

Use a packet of tea, two sizes of soap, a kilo of rice and a loose egg. Check the two soap prices separately. Weigh half a kilo of rice and confirm the line is half the kilo price. Clear the test bill and keep a list of hardware that actually failed.

[See the grocery example](/en/features/grocery/)','/pos/en-28_price_board.png','Daily price board','published',1,'["guides"]',unixepoch() * 1000 - 4,unixepoch() * 1000 - 4,unixepoch() * 1000 - 4)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-grocery-existing-pc-si','grocery-existing-pc','grocery-existing-pc','si','කඩේ තියෙන කොම්පියුටරයෙන්ම බිල් දාන්න පටන් ගන්න පුළුවන්ද?','ටච් ස්ක්‍රීන් එකක් ගන්න කලින් හැමදාම විකුණන බඩු වර්ග පහක් දාලා තියෙන පරිගණකයෙන් වැඩේ කරලා බලන්න.','## Windows අනුවාදය බලන්න

Settings ඇතුළේ System, ඊළඟට About බලන්න. 64-bit Windows 10 නම් 1809 හෝ ඊට පසු අනුවාදයක් ඕන. Windows 11ත් පුළුවන්. අනෙක් අවශ්‍යතා බලලා පරණ ලිපිගොනු පිටපත් කරගන්න.

## බිලක් හදමු

තේ පැකට් එකක්, පොඩි සබන් කැටයක්, ලොකු එකක්, හාල් සහ බිත්තරයක් ගන්න. සබන් දෙකේ මිල වෙන වෙනම බලන්න. හාල් ග්‍රෑම් 500ට කිලෝවේ මිලෙන් බාගයක් වැටුණද? බිල හිස් කරලා අලුතින් ගන්න අවශ්‍ය දේ විතරක් ලියන්න.

[සිල්ලර කඩේ උදාහරණය](/si/features/grocery/)','/pos/si-28_price_board.png','දවසේ මිල පුවරුව','published',1,'["guides"]',unixepoch() * 1000 - 4,unixepoch() * 1000 - 4,unixepoch() * 1000 - 4)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-grocery-existing-pc-ta','grocery-existing-pc','grocery-existing-pc','ta','கடையிலுள்ள கணினியிலேயே மளிகை பில் போடலாமா?','புதிய தொடுதிரை வாங்கும் முன் நாளாந்தம் விற்கும் ஐந்து சாமான்களை வைத்து பழைய கணினியைச் சோதியுங்கள்.','## Windows விபரம் எங்கே?

Settings இல் System வழியாக About செல்லுங்கள். 64-bit Windows 10 என்றால் பதிப்பு 1809 அல்லது அதற்குப் பிந்தையதாக இருக்க வேண்டும். Windows 11 இலும் பயன்படுத்தலாம். ஏனைய தேவைகளைப் பார்த்து பழைய கோப்புகளைப் பிரதி எடுங்கள்.

## ஒரு சின்ன பில்

தேயிலைப் பக்கற், சிறிய சவர்க்காரம், பெரிய சவர்க்காரம், அரிசி, முட்டை என ஐந்து சாமான்களை எடுங்கள். இரண்டு சவர்க்காரங்களுக்கும் உரிய விலை வருகிறதா? அரைக் கிலோ அரிசிக்கு கிலோ விலையில் பாதி வந்ததா? சோதனை பில்லை நீக்கிவிட்டுத் தேவையான கருவிகளை மட்டும் குறியுங்கள்.

[மளிகைக் கடை உதாரணம்](/ta/features/grocery/)','/pos/ta-28_price_board.png','இன்றைய விலைப் பலகை','published',1,'["guides"]',unixepoch() * 1000 - 4,unixepoch() * 1000 - 4,unixepoch() * 1000 - 4)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-choose-receipt-hardware-en','choose-receipt-hardware','choose-receipt-hardware','en','Choosing a thermal printer and barcode scanner for a small shop','Take a long product name and a faded barcode to the seller. A perfect test page rarely exposes the problem you will meet at the counter.','## Compare two prints

Ask for the same bill on 58 mm and 80 mm ESC/POS printers. Include a long Sinhala or Tamil name, a discount and a total. Look for missing letters and amounts pushed onto another line. Check the price and availability of replacement rolls.

## Scan your own stock

In Notepad, scan a packet with a leading zero and compare every digit. Then try the faded label. Check how the scanner connects to the shop PC and whether you need a spare USB port for the printer. Keep the successful test receipt with the model number.

[Run a counter test](/en/blog/scanner-and-printer/)','/pos/en-41_settings_hardware.png','Printer and hardware settings','published',1,'["guides"]',unixepoch() * 1000 - 5,unixepoch() * 1000 - 5,unixepoch() * 1000 - 5)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-choose-receipt-hardware-si','choose-receipt-hardware','choose-receipt-hardware','si','බිල් ප්‍රින්ටරයක් ගන්න යද්දී බඩු පැකට් දෙකක් අරන් යන්න','එකක නම දිග වෙන්න ඕන. අනිකේ බාර්කෝඩ් එක ටිකක් මැකිලා තිබුණොත් හොඳයි. කඩේදී අමාරු වෙන්නෙ ඔය දෙකයි.','## රෝල් දෙකෙන් බිල් දෙකක්

මි.මී. 58 සහ 80 ESC/POS ප්‍රින්ටර් දෙකෙන් එකම බිල ගහලා බලන්න. දිග සිංහල හෝ දෙමළ නමක්, වට්ටමක්, එකතුවක් දාන්න. අකුරු කැපෙනවද? ගාණ වෙන පේළියකට පනිනවද? රෝල් හොයාගන්න තියෙනවද?

## ස්කෑනරයත් අත්හදා බලන්න

බින්දුවෙන් පටන් ගන්න බාර්කෝඩ් එකක් Notepad එකට ස්කෑන් කරලා අංක ගළපන්න. මැකුණු එකත් බලන්න. දෙකටම පරිගණකයේ ඉඩ තියෙනවද බලලා හරි ගිය බිලේ ප්‍රින්ටර් මාදිලිය ලියාගන්න.

[කඩේදී පරීක්ෂා කරන හැටි](/si/blog/scanner-and-printer/)','/pos/si-41_settings_hardware.png','ප්‍රින්ටරය ඇතුළු උපකරණ සැකසුම්','published',1,'["guides"]',unixepoch() * 1000 - 5,unixepoch() * 1000 - 5,unixepoch() * 1000 - 5)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-choose-receipt-hardware-ta','choose-receipt-hardware','choose-receipt-hardware','ta','பில் பிரிண்டரும் பார்கோட் ஸ்கானரும் வாங்கப் போகிறீர்களா?','நீளமான பெயருள்ள சாமான் ஒன்றையும் பார்கோட் மங்கிய பக்கற் ஒன்றையும் எடுத்துச் செல்லுங்கள். கடையில் சிரமம் தருவது இவைதான்.','## இரண்டு அகலத்தில் ஒரே பில்

58 மி.மீ., 80 மி.மீ. ESC/POS பிரிண்டர்களில் ஒரே பில்லை அச்சிடச் சொல்லுங்கள். தமிழில் நீண்ட பெயர், விலைக் கழிவு, மொத்தம் சேர்க்கவும். எழுத்து வெட்டுப்படுகிறதா? தொகை அடுத்த வரிக்குப் போகிறதா? ரோல் உள்ளூரில் கிடைக்குமா?

## உங்கள் பார்கோடையே வாசியுங்கள்

பூச்சியத்தில் தொடங்கும் இலக்கத்தை Notepad இல் வாசித்து ஒப்பிடுங்கள். மங்கியதையும் முயலுங்கள். இரு கருவிகளுக்கும் கணினியில் இணைப்புகள் உண்டா எனப் பாருங்கள். நன்றாக வந்த பில்லில் பிரிண்டர் மாடலை எழுதிவையுங்கள்.

[கருவிகளைச் சோதிக்கும் முறை](/ta/blog/scanner-and-printer/)','/pos/ta-41_settings_hardware.png','பிரிண்டரும் ஏனைய கருவிகளும்','published',1,'["guides"]',unixepoch() * 1000 - 5,unixepoch() * 1000 - 5,unixepoch() * 1000 - 5)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-offline-vs-cloud-pos-en','offline-vs-cloud-pos','offline-vs-cloud-pos','en','Offline or cloud POS? Ask what stops when the connection drops','One shop needs to keep billing through an outage. Another needs yesterday’s totals from three towns. Those are separate requirements.','## Test a quiet counter

On a trial PC with sample data, disconnect internet access while keeping the local network available. Look up an item, make a sale and find its receipt. CB POS keeps the shop database locally. The bank terminal and online services may still need a connection.

## Test the owner’s routine

Ask how a branch sends reports, what happens if two people edit a price and who restores a failed computer. A second till on the same LAN is different from a second branch. Ask any cloud provider to show its offline queue and what happens when it reconnects.

[Read about multi-till setups](/en/docs/multiple-tills/lan-sync-or-network-mode/)','/pos/en-network.png','Local network settings','published',1,'["guides"]',unixepoch() * 1000 - 6,unixepoch() * 1000 - 6,unixepoch() * 1000 - 6)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-offline-vs-cloud-pos-si','offline-vs-cloud-pos','offline-vs-cloud-pos','si','ඉන්ටර්නෙට් ගිය දවසට කඩේ මොන වැඩද නවතින්නේ?','පෝලිමට බිල් දාන එකයි පිට නගරයක කඩේ ඊයේ විකුණුම් බලන එකයි අවශ්‍යතා දෙකක්. POS එක තෝරන්න කලින් ඒ දෙක වෙන් කරගන්න.','## නිදහස් වෙලාවක බලමු

අත්හදා බලන පරිගණකයේ කඩේ ඇතුළේ ජාලය තියාගෙන ඉන්ටර්නෙට් විතරක් නවත්වන්න. බඩුවක් හොයලා බිලක් දාලා ආයෙත් ඒක හොයන්න. CB POS දත්ත කඩේම තියෙනවා. බැංකුවේ කාඩ් මැෂින් එකට වෙනම සම්බන්ධතාවක් ඕන වෙන්න පුළුවන්.

## අයිතිකරුගේ පැත්තෙන්

ශාඛාවෙන් වාර්තා එවන්නේ කොහොමද? මිල දෙතැනකින් වෙනස් කළොත් මොකද වෙන්නේ? ක්ලවුඩ් සේවාවක් ගන්නවා නම් සම්බන්ධතාව ආවම පරණ බිල් එකතු වෙන හැටි පෙන්නන්න කියන්න.

[කවුන්ටර් දෙකක් සම්බන්ධ කිරීම](/si/docs/multiple-tills/lan-sync-or-network-mode/)','/pos/si-42_settings_network.png','කඩේ ජාල සැකසුම්','published',1,'["guides"]',unixepoch() * 1000 - 6,unixepoch() * 1000 - 6,unixepoch() * 1000 - 6)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-offline-vs-cloud-pos-ta','offline-vs-cloud-pos','offline-vs-cloud-pos','ta','இணையம் போனால் கடையில் எந்த வேலை நிற்கும்?','வாடிக்கையாளருக்குத் தொடர்ந்து பில் போட வேண்டும். அதே நேரம் வேறு ஊரிலுள்ள கிளையின் நேற்றைய கணக்கும் வேண்டும். இவை வெவ்வேறு தேவைகள்.','## விற்பனையைச் சோதியுங்கள்

சோதனைக் கணினியில் கடையின் உள்ளக வலையமைப்பை வைத்துக்கொண்டு இணையத்தை மட்டும் துண்டியுங்கள். பொருளைத் தேடி பில் போட்டு மீண்டும் அந்த பில்லை எடுங்கள். CB POS கணக்குகள் கடைக் கணினியில் இருக்கும். வங்கி இயந்திரத்துக்குத் தனி இணைப்பு தேவைப்படலாம்.

## உரிமையாளருக்கு வேண்டிய விபரம்

கிளை அறிக்கையை எப்படி அனுப்புவது? இருவர் விலையை மாற்றினால் எது பதிவாகும்? கிளவுட் சேவை என்றால் இணைப்பு மீண்டும் வந்ததும் இடையில் போட்ட பில்கள் எப்படிச் சேரும் என்று காட்டச் சொல்லுங்கள்.

[ஒரே கடையில் பல கவுண்டர்கள்](/ta/docs/multiple-tills/lan-sync-or-network-mode/)','/pos/ta-42_settings_network.png','உள்ளக வலையமைப்பு','published',1,'["guides"]',unixepoch() * 1000 - 6,unixepoch() * 1000 - 6,unixepoch() * 1000 - 6)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-check-excel-import-en','check-excel-import','check-excel-import','en','Check five rows before importing your whole Excel stock list','An item code like 00124 can turn into 124 before the file even reaches your POS. Keep an untouched copy of the supplier’s file.','## Pick five awkward rows

Include a leading zero, a long name, two pack sizes of one brand and an item bought by the box. Download the CB POS import template. Format barcode cells as text before pasting. Compare the displayed digits with the physical packet.

## Close and reopen the file

Verify those digits again. Import the sample into a test database and scan both pack sizes. Compare quantities and selling prices. If they pass, back up your live database and import once. Avoid loading the test rows twice.

[Open the product import guide](/en/docs/products-inventory/product-catalog/)','/pos/en-28_price_board.png','Daily price board','published',1,'["guides"]',unixepoch() * 1000 - 7,unixepoch() * 1000 - 7,unixepoch() * 1000 - 7)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-check-excel-import-si','check-excel-import','check-excel-import','si','Excel ලැයිස්තුවේ මුලට තිබුණු බින්දුව කෝ?','පැකට් එකේ 00124 කියලා තිබුණත් Excel එකේ පේන්නේ 124 වෙන්න පුළුවන්. සැපයුම්කරු දුන්න ගොනුව වෙනම තියාගන්න.','## මුලින් පේළි පහයි

බින්දුවෙන් පටන් ගන්න එකක්, දිග නමක්, එකම වර්ගයේ ප්‍රමාණ දෙකක් සහ පෙට්ටි පිටින් ගන්න බඩුවක් තෝරන්න. CB POS ආකෘතිය බාගෙන බාර්කෝඩ් තීරුව Text කරලා පස්සේ අංක පිටපත් කරන්න.

## ගොනුව වහලා ආයෙත් අරින්න

අංක වෙනස් වෙලා නැත්නම් අත්හදා බලන දත්ත ගොනුවකට පේළි පහ දාන්න. පැකට් දෙකම ස්කෑන් කරලා මිලයි ප්‍රමාණයයි බලන්න. පරණ දත්තවල බැකප් එකක් ගෙන අන්තිම ලැයිස්තුව එක පාරක් විතරක් ඇතුළත් කරන්න.

[බඩු ලැයිස්තුව ඇතුළත් කරන හැටි](/si/docs/products-inventory/product-catalog/)','/pos/si-28_price_board.png','දවසේ මිල පුවරුව','published',1,'["guides"]',unixepoch() * 1000 - 7,unixepoch() * 1000 - 7,unixepoch() * 1000 - 7)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-check-excel-import-ta','check-excel-import','check-excel-import','ta','Excel இல் பார்கோட்டின் முதல் பூச்சியம் எங்கே போனது?','பக்கற்றில் 00124 என்று இருக்கும்போது Excel இல் 124 என வரலாம். விநியோகஸ்தர் தந்த பழைய கோப்பை மாற்றாமல் தனியே வையுங்கள்.','## முதலில் ஐந்து வரிகள்

பூச்சியத்தில் தொடங்கும் குறியீடு, நீண்ட பெயர், ஒரே வகையில் இரண்டு அளவுகள், பெட்டியாக வாங்கும் ஒரு பொருள் ஆகியவற்றை எடுங்கள். CB POS மாதிரிக் கோப்பில் பார்கோட் நிரலை Text ஆக மாற்றிய பின் இலக்கங்களை ஒட்டுங்கள்.

## மூடித் திறந்து பாருங்கள்

இலக்கங்கள் மாறவில்லையா? சோதனைக் கணக்கில் ஐந்து வரிகளையும் ஏற்றி இரண்டு அளவுகளையும் ஸ்கான் செய்யுங்கள். விலை, அளவு சரியெனில் கடைக் கணக்கைக் காப்புப் பிரதி எடுத்த பின் இறுதிப் பட்டியலை ஒருமுறை மட்டும் ஏற்றுங்கள்.

[பொருட்களைப் பதிவேற்றும் வழிகாட்டி](/ta/docs/products-inventory/product-catalog/)','/pos/ta-28_price_board.png','இன்றைய விலைப் பலகை','published',1,'["guides"]',unixepoch() * 1000 - 7,unixepoch() * 1000 - 7,unixepoch() * 1000 - 7)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-reorder-before-delivery-en','reorder-before-delivery','reorder-before-delivery','en','Set a reorder point around your supplier’s next visit','If the van comes on Thursday, an alert on Friday is a week too late. Start with the time between ordering and delivery.','## Count packs, not invoices

Suppose you sell four tea packets a day and delivery takes three days. That is twelve packets while waiting. Allow four more for a busy day and try a reorder point of sixteen. Use your own sales for the next calculation.

## Review the list before ordering

At sixteen or below, check the shelf, unopened cartons and any order already placed. The threshold tells you when to look, not how many to buy. After two deliveries, note whether the last packet sold too early or stock sat untouched.

[Review low stock](/en/docs/products-inventory/stock-control/)','/pos/en-goods-received.png','Goods received note','published',1,'["guides"]',unixepoch() * 1000 - 8,unixepoch() * 1000 - 8,unixepoch() * 1000 - 8)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-reorder-before-delivery-si','reorder-before-delivery','reorder-before-delivery','si','ලොරිය එන්න කලින් තේ පැකට් ඉවර වෙනවද?','බ්‍රහස්පතින්දා ලොරිය ගියාට පස්සේ සිකුරාදා තොගය අඩුයි කියලා දැනගත්තට වැඩක් නැහැ. ඇණවුම දීලා බඩු ලැබෙනකම් දවස් ගණන බලමු.','## දවසට පැකට් හතරක් නම්

දවස් තුනකට පැකට් දොළහයි. සෙනඟ වැඩි දවසකට තව හතරක් තියාගෙන Reorder Point එකට 16 දාලා බලන්න. කඩේ විකුණුම් අනුව මේ ගාණ වෙනස් කරන්න.

## ලැයිස්තුවට ආවම

රාක්කයයි කඩේ පිටිපස්සේ නොකඩපු පෙට්ටියි ගණන් කරන්න. කලින් දීපු ඇණවුමකුත් තියෙනවද බලන්න. 16 කියන්නේ ගෙන්නන්න ඕන ගාණ නෙවෙයි. ආයෙත් බලන්න ඕන වෙලාවයි.

[තොගය අඩු බඩු හොයන්න](/si/docs/products-inventory/stock-control/)','/pos/si-23_purchasing_grn.png','තොග ලැබීම් සටහන','published',1,'["guides"]',unixepoch() * 1000 - 8,unixepoch() * 1000 - 8,unixepoch() * 1000 - 8)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-reorder-before-delivery-ta','reorder-before-delivery','reorder-before-delivery','ta','வான் வருவதற்குள் தேயிலை தீர்ந்துவிடுகிறதா?','வியாழக்கிழமை வான் போன பிறகு வெள்ளிக்கிழமை சரக்கு குறைந்திருப்பது தெரிந்தால் ஒரு வாரம் காத்திருக்க வேண்டி வரும்.','## நாளுக்கு நான்கு பக்கற் என்றால்

ஓடர் கொடுத்து மூன்று நாளில் சரக்கு வந்தால் இடையில் பன்னிரண்டு பக்கற் விற்கும். கூட்டமான நாளுக்கு மேலும் நான்கு சேர்த்து Reorder Point இல் 16 என முயலுங்கள். உங்கள் விற்பனைக்கேற்ப மாற்றுங்கள்.

## பட்டியலில் வந்ததும்

தட்டிலும் பிரிக்காத பெட்டிகளிலும் எத்தனை இருக்கின்றன என்று எண்ணுங்கள். முன்பே ஓடர் கொடுத்தீர்களா என்றும் பாருங்கள். 16 என்பது வாங்க வேண்டிய தொகையல்ல. இருப்பை மீண்டும் பார்க்க வேண்டிய எல்லை.

[குறைந்த இருப்பைப் பார்க்க](/ta/docs/products-inventory/stock-control/)','/pos/ta-23_purchasing_grn.png','பொருள் வரவுக் குறிப்பு','published',1,'["guides"]',unixepoch() * 1000 - 8,unixepoch() * 1000 - 8,unixepoch() * 1000 - 8)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-cash-card-one-bill-en','cash-card-one-bill','cash-card-one-bill','en','One bill, two payments and a card slip','A shopper hands over Rs. 1,500 and wants the rest of a Rs. 4,500 bill on a card. The till and bank terminal each have a job.','## Keep one basket open

Confirm the remaining Rs. 3,000 with the customer. Wait for approval on the bank terminal. In the payment screen add the approved amount as Card and the notes received as Cash. Check that the unpaid amount is zero before completing the sale.

## When the slip is unclear

Recording Card does not charge the account. If the terminal times out, check its transaction history or ask the bank before trying again. At closing, compare the card total to the terminal report and count only the notes in the drawer.

[See the payment screen](/en/docs/cashiering/checkout/)','/pos/en-05_pos_payment.png','Checkout payments','published',1,'["guides"]',unixepoch() * 1000 - 9,unixepoch() * 1000 - 9,unixepoch() * 1000 - 9)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-cash-card-one-bill-si','cash-card-one-bill','cash-card-one-bill','si','කෑෂ් රු. 1,500යි. ඉතුරු ටික කාඩ් එකෙන් ගන්න පුළුවන්ද?','බිල රු. 4,500යි. අතට රු. 1,500ක් ලැබුණා. ඉතුරු රු. 3,000ට වෙනම බිලක් ඕන නැහැ.','## එකම බිලේ ගෙවීම් දෙක

කාඩ් එකෙන් ගන්න ගාණ පාරිභෝගිකයාට කියන්න. බැංකු මැෂින් එකෙන් අනුමැතිය ලැබුණාම Card යටතේ රු. 3,000ත් Cash යටතේ රු. 1,500ත් දාන්න. ගෙවන්න ඉතුරු බින්දුවද බලලා බිල අවසන් කරන්න.

## ස්ලිප් එක ආවේ නැත්නම්

Card තේරුවාට බැංකුවෙන් මුදල් කැපෙන්නේ නැහැ. මැෂින් එක නතර වුණොත් ආයෙත් කාඩ් එක ගන්න කලින් අවසන් ගනුදෙනුව බලන්න. සැක නම් බැංකුවෙන් අහන්න. හවසට කාඩ් එකතුව වෙනම ගළපන්න.

[ගෙවීම් තිරය බලන්න](/si/docs/cashiering/checkout/)','/pos/si-05_pos_payment.png','බිලට මුදල් ලැබුණු ආකාරය','published',1,'["guides"]',unixepoch() * 1000 - 9,unixepoch() * 1000 - 9,unixepoch() * 1000 - 9)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-cash-card-one-bill-ta','cash-card-one-bill','cash-card-one-bill','ta','ரூ. 1,500 காசு, மீதி கார்டில் கொடுக்கலாமா?','ரூ. 4,500 பில்லுக்கு வாடிக்கையாளர் ரூ. 1,500 கையில் தருகிறார். மீதி ரூ. 3,000க்கு இன்னொரு பில் தேவையில்லை.','## ஒரே பில்லில் இரு பதிவுகள்

கார்டில் எடுக்க வேண்டிய தொகையைச் சொல்லி உறுதிசெய்யுங்கள். வங்கி இயந்திரம் அனுமதித்ததும் ரூ. 3,000 ஐ Card ஆகவும் கிடைத்த ரூ. 1,500 ஐ Cash ஆகவும் பதியுங்கள். மீதி பூச்சியம் என்று பார்த்து விற்பனையை முடிக்கவும்.

## சீட்டு வராவிட்டால்

Card தெரிவு செய்வது கணக்குப் பதிவு மட்டுமே. இயந்திரம் பதிலளிக்காவிட்டால் மீண்டும் முயலும் முன் அதில் கடைசிக் கொடுப்பனவைப் பாருங்கள். சந்தேகமிருந்தால் வங்கியைக் கேளுங்கள். மாலையில் கார்ட் மொத்தத்தைத் தனியே ஒப்பிடுங்கள்.

[கொடுப்பனவுத் திரையைப் பார்க்க](/ta/docs/cashiering/checkout/)','/pos/ta-05_pos_payment.png','பில்லுக்கான கொடுப்பனவுகள்','published',1,'["guides"]',unixepoch() * 1000 - 9,unixepoch() * 1000 - 9,unixepoch() * 1000 - 9)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-first-shift-permissions-en','first-shift-permissions','first-shift-permissions','en','What should a new cashier be able to do on day one?','A shared manager login makes a refund hard to trace. Start with the tasks a new cashier will actually do on the first shift.','## Practise an ordinary sale

Create an individual account with the cashier role. On a training setup, have the cashier scan a product, correct its quantity and issue a receipt. Lock the screen and make sure the next person signs in separately.

## Practise an exception

Choose a restricted action under your shop policy. Check that the cashier needs approval and that a manager can authorise the action without sharing a password. Review the audit log together. If a staff member leaves, disable their access and keep the old records.

[Review staff roles and overrides](/en/docs/administration/users-and-roles/)','/pos/en-shift-count.png','Closing a shift','published',1,'["guides"]',unixepoch() * 1000 - 10,unixepoch() * 1000 - 10,unixepoch() * 1000 - 10)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-first-shift-permissions-si','first-shift-permissions','first-shift-permissions','si','අලුත් කැෂියර් කෙනෙකුට පළමු දවසේ දෙන්න ඕන අවසර මොනවද?','හැමෝම පාවිච්චි කරන්නේ එකම කළමනාකරුගේ ගිණුම නම් ඊයේ මුදල් ආපහු දුන්නේ කවුද කියලා හොයන්න අමාරුයි.','## සාමාන්‍ය බිලකින් පටන් ගමු

කැෂියර්ට තමන්ගේ නමින් ගිණුමක් දෙන්න. පුහුණුවේදී බඩුවක් ස්කෑන් කරලා ප්‍රමාණය වෙනස් කරලා බිලක් දෙන්න කියන්න. වැඩ මුරය මාරු වෙද්දී තිරය අගුළු දාලා ඊළඟ කෙනා තමන්ගේ ගිණුමෙන් එනවද බලන්න.

## අවසර ඉල්ලන වැඩක්

කළමනාකරුගේ අනුමැතිය ඕන වැඩක් තෝරන්න. මුරපදය කියලා දෙන්නේ නැතිව කළමනාකරුම අනුමත කරන්න. පස්සේ ඒ වැඩේ වාර්තාවේ පේන්නේ කොහොමද කියලා දෙන්නම බලන්න.

[සේවක අවසර සකස් කරන හැටි](/si/docs/administration/users-and-roles/)','/pos/si-07_pos_shift_close.png','වැඩ මුරය අවසන් කිරීම','published',1,'["guides"]',unixepoch() * 1000 - 10,unixepoch() * 1000 - 10,unixepoch() * 1000 - 10)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-first-shift-permissions-ta','first-shift-permissions','first-shift-permissions','ta','புதிய காசாளருக்கு முதல் நாள் என்னென்ன அனுமதி கொடுக்கலாம்?','எல்லாரும் முகாமையாளரின் கணக்கில் வேலை செய்தால் நேற்றுப் பணத்தைத் திருப்பிக் கொடுத்தவர் யாரெனக் கண்டுபிடிப்பது கடினம்.','## சாதாரண விற்பனை ஒன்று

காசாளருக்குத் தனிக் கணக்கு கொடுங்கள். பயிற்சியில் ஒரு பொருளை ஸ்கான் செய்து எண்ணிக்கையை மாற்றி பில் போடச் சொல்லுங்கள். வேலை நேரம் முடிந்ததும் திரையைப் பூட்டி அடுத்தவர் தனியே உள்நுழைகிறாரா எனப் பாருங்கள்.

## அனுமதி தேவைப்படும் வேலை

முகாமையாளரின் ஒப்புதல் தேவைப்படும் செயலை முயலுங்கள். கடவுச்சொல்லைச் சொல்லாமல் முகாமையாளரே ஒப்புதல் வழங்கட்டும். பின்னர் அந்தச் செயல் பதிவில் யார் பெயரில் இருக்கிறது என்று இருவரும் பாருங்கள்.

[ஊழியர் அனுமதிகளைப் பார்க்க](/ta/docs/administration/users-and-roles/)','/pos/ta-07_pos_shift_close.png','வேலை நேர முடிவுக் கணக்கு','published',1,'["guides"]',unixepoch() * 1000 - 10,unixepoch() * 1000 - 10,unixepoch() * 1000 - 10)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-short-delivery-check-en','short-delivery-check','short-delivery-check','en','The invoice says ten cartons but only nine arrived','A delivery shortage is easiest to explain while the driver is still there. Keep the order, the supplier’s invoice and your count separate.','## Count the units you received

Ten cartons of twelve would give 120 packets. If only nine arrive, count 108. Check for a loose bundle before marking twelve short. Record the actual quantity received in the goods received note and keep the supplier’s invoice reference.

## Close the difference once

Ask whether the supplier will deliver the missing carton or revise the invoice. If it comes later, record that delivery against the outstanding quantity. Review both stock and the supplier balance before paying. Do not enter ten today and another one tomorrow.

[Check a delivery against an order](/en/docs/purchasing/purchase-orders/)','/pos/en-goods-received.png','Goods received note','published',1,'["guides"]',unixepoch() * 1000 - 11,unixepoch() * 1000 - 11,unixepoch() * 1000 - 11)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-short-delivery-check-si','short-delivery-check','short-delivery-check','si','බිලේ පෙට්ටි දහයයි. බාලා බැලුවම නවයයි','ලොරිය යන්න කලින් ඇණවුමයි සැපයුම්කරුගේ බිලයි ඇත්තටම බාපු බඩු ටිකයි වෙන වෙනම බලන්න.','## ඇතුළේ පැකට් කීයද?

පෙට්ටියට දොළහ ගානේ දහයට පැකට් 120යි. නවයක් නම් 108යි. වෙනම බණ්ඩලයක් බෑවද බලලා අඩුව ලියන්න. තොග ලැබීම් සටහනට දාන්නෙ ලැබුණු ගාණයි. සැපයුම්කරුගේ බිල් අංකයත් තියාගන්න.

## ඉතුරු පෙට්ටියට මොකද වෙන්නේ?

ඊළඟ වතාවේ ගේනවද, බිල හදනවද අහන්න. පස්සේ ලැබුණොත් ඒ පෙට්ටිය විතරක් ඇතුළත් කරන්න. අද දහයම දාලා හෙට තව එකක් දැම්මොත් ගණන වැඩි වෙනවා. ගෙවන්න කලින් සැපයුම්කරුගේ ශේෂයත් බලන්න.

[ලැබුණු බඩු ගළපන හැටි](/si/docs/purchasing/purchase-orders/)','/pos/si-23_purchasing_grn.png','තොග ලැබීම් සටහන','published',1,'["guides"]',unixepoch() * 1000 - 11,unixepoch() * 1000 - 11,unixepoch() * 1000 - 11)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-short-delivery-check-ta','short-delivery-check','short-delivery-check','ta','பில்லில் பத்துப் பெட்டி. இறக்கியது ஒன்பதுதான்','வான் புறப்படுவதற்கு முன்னரே ஓடர், விநியோகஸ்தரின் பில், இறக்கிய சரக்கு மூன்றையும் தனித்தனியே பாருங்கள்.','## பக்கற்றாக எண்ணிப் பார்ப்போம்

பெட்டிக்கு பன்னிரண்டு வீதம் பத்துப் பெட்டியில் 120 வர வேண்டும். ஒன்பதுதான் வந்தால் 108. தனியாகக் கட்டொன்று இறக்கியிருக்கிறார்களா எனப் பாருங்கள். பொருள் வரவுப் பதிவில் கிடைத்த அளவை மட்டும் பதிந்து பில் இலக்கத்தையும் வைத்திருங்கள்.

## மீதிப் பெட்டியின் கணக்கு

அடுத்த தடவை தருவார்களா அல்லது பில்லைத் திருத்துவார்களா எனக் கேளுங்கள். பின்னர் கிடைத்தால் மீதியை மட்டும் வரவு வையுங்கள். இன்று பத்தும் நாளை ஒன்றும் பதிந்தால் இருப்பு பிழைக்கும். பணம் கொடுக்க முன் விநியோகஸ்தரின் மீதியையும் பாருங்கள்.

[ஓடருடன் வரவை ஒப்பிட](/ta/docs/purchasing/purchase-orders/)','/pos/ta-23_purchasing_grn.png','பொருள் வரவுக் குறிப்பு','published',1,'["guides"]',unixepoch() * 1000 - 11,unixepoch() * 1000 - 11,unixepoch() * 1000 - 11)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-find-old-receipt-en','find-old-receipt','find-old-receipt','en','Find an old receipt when the customer remembers only the amount','Two people spent Rs. 2,350 on the same afternoon. The total narrows the search but it does not identify the right sale.','## Ask for one more detail

Ask roughly when the customer came in, which item they bought or how they paid. In the document browser, start with that date. Open the likely bills and compare the items and payment method before showing anything to the customer.

## Use the existing sale

Once the details match, use the reprint option for that document. Do not ring up another sale to produce a piece of paper. Check that the invoice reference matches the original. Keep unrelated customer records off the counter screen.

[Find and reprint an invoice](/en/docs/receipts/invoices/)','/pos/en-40_settings_receipt.png','Receipt settings','published',1,'["guides"]',unixepoch() * 1000 - 12,unixepoch() * 1000 - 12,unixepoch() * 1000 - 12)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-find-old-receipt-si','find-old-receipt','find-old-receipt','si','බිල නැතිවෙලා. ගාණ විතරයි මතක නම්?','එකම හවස රු. 2,350 ගාණේ දෙන්නෙක් බඩු අරන්. එකතුව බැලුවට විතරක් හරි බිල හොයාගන්න බැහැ.','## තව එක විස්තරයක් අහන්න

ආවේ කීයට විතරද? ගත්ත බඩුවක් මතකද? කාඩ් එකෙන්ද ගෙව්වේ? අදාළ දවසේ බිල් ඇරලා බඩු ටිකයි ගෙවපු විදිහයි ගළපන්න. වෙන අයගේ බිල් තිරයෙන් පෙන්නන්න එපා.

## පරණ බිලේ පිටපතක්

විස්තර හරි නම් ඒ බිලම ආයෙත් මුද්‍රණය කරන්න. කඩදාසියක් දෙන්න කියලා බඩු ටිකට අලුතින් බිලක් දාන්න එපා. පිටපතේ අංකය පරණ බිලේ අංකයමද බලන්න.

[පරණ බිලක් හොයන හැටි](/si/docs/receipts/invoices/)','/pos/si-40_settings_receipt.png','රිසිට්පත් සැකසුම්','published',1,'["guides"]',unixepoch() * 1000 - 12,unixepoch() * 1000 - 12,unixepoch() * 1000 - 12)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-find-old-receipt-ta','find-old-receipt','find-old-receipt','ta','பில் தொலைந்துவிட்டது. தொகை மட்டும் நினைவில் இருந்தால்?','ஒரே பிற்பகலில் இருவர் தலா ரூ. 2,350க்குச் சாமான் வாங்கியிருக்கிறார்கள். தொகையை மட்டும் கொண்டு யாருடைய பில் என்று சொல்ல முடியாது.','## இன்னொரு விபரம் கேளுங்கள்

எத்தனை மணியளவில் வந்தார்? என்ன சாமான் வாங்கினார்? கார்டில் கொடுத்தாரா? அந்தத் திகதியில் உள்ள பில்களை எடுத்து பொருட்களையும் கொடுப்பனவு முறையையும் ஒப்பிடுங்கள். மற்றவர்களின் விபரங்களைக் காட்ட வேண்டாம்.

## அதே பில்லின் பிரதி

விபரம் சரியென்றால் பழைய பில்லையே மீண்டும் அச்சிடுங்கள். பிரதி கொடுப்பதற்காக விற்பனையை மறுபடியும் பதிய வேண்டாம். பிரதியில் உள்ள இலக்கமும் பழைய பில் இலக்கமும் ஒன்றா என்று பாருங்கள்.

[பழைய பில்லைத் தேட](/ta/docs/receipts/invoices/)','/pos/ta-40_settings_receipt.png','ரசீது அமைப்புகள்','published',1,'["guides"]',unixepoch() * 1000 - 12,unixepoch() * 1000 - 12,unixepoch() * 1000 - 12)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-count-a-shelf-en','count-a-shelf','count-a-shelf','en','The screen says eighteen bottles. The shelf has eleven.','Before writing off seven bottles, decide which bottles you are counting. A second shelf, a damaged pack or a sale during the count can explain the gap.','## Pause one product at a time

Choose a quiet moment. Check the barcode and bottle size. Count eleven on display, six in the storeroom and one set aside because it leaks. You have found eighteen bottles, but only seventeen are fit to sell.

## Leave a reason for the next shift

Check whether the damaged bottle has already been recorded. If it has not, use the shop’s authorised damage adjustment and note the reason. Recheck the available quantity. A second person should be able to explain the new figure without asking you.

[Use stock counts and adjustments](/en/docs/products-inventory/stock-control/)','/pos/en-reports.png','Shop reports','published',1,'["guides"]',unixepoch() * 1000 - 13,unixepoch() * 1000 - 13,unixepoch() * 1000 - 13)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-count-a-shelf-si','count-a-shelf','count-a-shelf','si','තිරයේ බෝතල් 18යි. රාක්කේ 11යි. හතක් නැතිවෙලාද?','තොගයෙන් හතක් අඩු කරන්න කලින් එකම ප්‍රමාණයේ බෝතල්ද ගණන් කළේ කියලා බලන්න. ගණන් කරන අතරෙත් විකිණෙන්න පුළුවන්.','## එක වර්ගයක් අරන් බලමු

සෙනඟ අඩු වෙලාවක බාර්කෝඩ් එක බලන්න. රාක්කේ 11යි, ගබඩාවේ 6යි, කාන්දු වෙන නිසා අයින් කළ එකයි. ඔක්කොම 18යි. විකුණන්න තියෙන්නේ 17යි.

## හේතුවත් ලියන්න

හානි වුණු එක කලින් අඩු කළාද සටහන් බලන්න. නැත්නම් අවසර තියෙන කෙනෙක් ලවා හානිය සටහන් කරලා තොගය ගළපන්න. හෙට වෙන කෙනෙක් බැලුවත් එකක් අඩු වුණේ ඇයි කියලා තේරෙන්න ඕන.

[තොගය ගණන් කර ගළපන්න](/si/docs/products-inventory/stock-control/)','/pos/si-35_reports_hub.png','කඩේ වාර්තා','published',1,'["guides"]',unixepoch() * 1000 - 13,unixepoch() * 1000 - 13,unixepoch() * 1000 - 13)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-count-a-shelf-ta','count-a-shelf','count-a-shelf','ta','கணினியில் 18 போத்தல். தட்டில் 11 தான். ஏழு எங்கே?','ஏழையும் கழிக்கும் முன் ஒரே அளவுப் போத்தல்களைத்தான் எண்ணினீர்களா எனப் பாருங்கள். எண்ணும்போதே விற்பனை நடந்திருக்கலாம்.','## ஒரு வகையை மட்டும் எடுங்கள்

கூட்டம் குறைந்த நேரத்தில் பார்கோடைச் சரிபாருங்கள். தட்டில் 11, களஞ்சியத்தில் 6, ஒழுகுவதால் ஒதுக்கிவைத்தது ஒன்று. மொத்தம் 18 இருக்கிறது. விற்கக்கூடியது 17 தான்.

## காரணத்தையும் பதியுங்கள்

சேதமான போத்தலை ஏற்கெனவே கழித்தார்களா என்று பாருங்கள். இல்லையெனில் அனுமதியுள்ளவர் சேதத்துக்கான காரணத்தைப் பதிந்து இருப்பைத் திருத்தட்டும். அடுத்த வேலை நேரத்தில் வருபவருக்கும் ஒன்று குறைந்த விபரம் தெரிய வேண்டும்.

[இருப்பை எண்ணித் திருத்த](/ta/docs/products-inventory/stock-control/)','/pos/ta-35_reports_hub.png','கடை அறிக்கைகள்','published',1,'["guides"]',unixepoch() * 1000 - 13,unixepoch() * 1000 - 13,unixepoch() * 1000 - 13)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-two-price-lists-en','two-price-lists','two-price-lists','en','Check wholesale and retail prices without changing the shelf price','A wholesaler asks for the agreed price on a packet that also sells over the counter. Changing the normal price can affect the very next customer.','## Use one product for the test

Suppose a packet sells for Rs. 120 at retail and Rs. 105 on a wholesale list. Find the exact pack in Price Lists and check its entry. With the wholesale list selected, ten packets should total Rs. 1,050 before other discounts.

## Check the next bill too

Clear the test basket and start a retail sale. One packet should show Rs. 120. If it shows Rs. 105, check the active list and customer before editing the product. Agree with staff who can use the wholesale price.

[Read the pricing guide](/en/docs/products-inventory/pricing/)','/pos/en-27_pricelists.png','Price list editor','published',1,'["guides"]',unixepoch() * 1000 - 14,unixepoch() * 1000 - 14,unixepoch() * 1000 - 14)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-two-price-lists-si','two-price-lists','two-price-lists','si','තොග මිල දුන්නාම ඊළඟ බිලටත් ඒ ගාණම වැටෙනවද?','කඩේ සිල්ලරට විකුණන පැකට් එකම තොග ගනුදෙනුකරුත් ගන්නවා. ඒ වෙලාවට සාමාන්‍ය මිල වෙනස් කළොත් ඊළඟ කෙනාගේ බිලත් වෙනස් වෙන්න පුළුවන්.','## පැකට් දහයකින් බලමු

සිල්ලර මිල රු. 120යි. තොග මිල රු. 105යි. Price Lists ඇතුළේ හරි ප්‍රමාණයේ පැකට් එක තෝරලා මිල බලන්න. තොග ලැයිස්තුවෙන් දහයකට වෙනත් වට්ටම් නැතුව රු. 1,050යි.

## ඊළඟ බිලත් බලන්න

අත්හදා බැලූ බිල හිස් කරලා සිල්ලර බිලක් අරඹන්න. එකකට රු. 120 වෙන්න ඕන. 105 නම් බඩුවේ මිල හදන්න කලින් තේරුණු ලැයිස්තුවයි පාරිභෝගිකයායි බලන්න.

[මිල ලැයිස්තු ගැන කියවන්න](/si/docs/products-inventory/pricing/)','/pos/si-27_pricelists.png','මිල ලැයිස්තු සැකසුම්','published',1,'["guides"]',unixepoch() * 1000 - 14,unixepoch() * 1000 - 14,unixepoch() * 1000 - 14)
ON CONFLICT DO NOTHING;

INSERT INTO blog_posts (id,translation_key,slug,locale,title,excerpt,body_md,cover_image_key,cover_alt,status,reading_minutes,tags,published_at,created_at,updated_at)
VALUES ('retail-two-price-lists-ta','two-price-lists','two-price-lists','ta','மொத்த விலை கொடுத்ததும் அடுத்த பில்லிலும் அதே விலையா?','சில்லறைக்கும் மொத்தமாகவும் ஒரே பக்கற்றை விற்கிறீர்கள். ஒருவருக்காக வழக்கமான விலையை மாற்றினால் அடுத்து வருபவரின் பில்லும் மாறலாம்.','## பத்துப் பக்கற்றை எடுத்துப் பார்ப்போம்

சில்லறை ரூ. 120, மொத்த விலை ரூ. 105 என வைப்போம். Price Lists இல் சரியான அளவுக்குரிய விலையைப் பாருங்கள். மொத்த விலைப்பட்டியலில் வேறு கழிவுகள் இல்லாமல் பத்துக்கு ரூ. 1,050 வர வேண்டும்.

## அடுத்த பில்லையும் பாருங்கள்

சோதனை பில்லை நீக்கி சில்லறை விற்பனையை ஆரம்பியுங்கள். ஒன்றுக்கு ரூ. 120 வர வேண்டும். ரூ. 105 வந்தால் பொருளின் விலையை மாற்றும் முன் தெரிவான பட்டியலையும் வாடிக்கையாளரையும் பாருங்கள்.

[விலைப்பட்டியல் வழிகாட்டி](/ta/docs/products-inventory/pricing/)','/pos/ta-27_pricelists.png','விலைப்பட்டியல் திருத்தம்','published',1,'["guides"]',unixepoch() * 1000 - 14,unixepoch() * 1000 - 14,unixepoch() * 1000 - 14)
ON CONFLICT DO NOTHING;
