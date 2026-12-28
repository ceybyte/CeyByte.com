export const shops = {
  grocery: {
    image: "28_price_board",
    guides: ["products-inventory/pricing", "cashiering/checkout", "cashiering/shifts"],
    post: "daily-price-board",
    en: [
      "Grocery stores",
      "When the price of rice changes, update the price board before opening. Check the new price on a bill, then use the shift report to reconcile cash at closing.",
    ],
    si: [
      "සිල්ලර වෙළෙඳසල්",
      "කඩය අරින්න පෙර සහල් මිල වෙනස් කරන්න. බිලේ මිල පරීක්ෂා කර දවස අවසානයේ මුදල් ගණන් බලන්න.",
    ],
    ta: [
      "மளிகைக் கடைகள்",
      "கடையைத் திறக்கும் முன் அரிசி விலையை மாற்றவும். பில்லில் விலையைச் சரிபார்த்து, நாள் முடிவில் பணத்தைச் சரிபார்க்கவும்.",
    ],
  },
  pharmacy: {
    image: "20_expiring_batches",
    guides: [
      "products-inventory/product-catalog",
      "purchasing/purchase-orders",
      "products-inventory/stock-control",
    ],
    post: "pharmacy-batch-setup",
    en: [
      "Pharmacies",
      "Two batches can carry the same barcode. Record each delivery separately, compare expiry dates and match the batch on the pack to the one selected at checkout.",
    ],
    si: [
      "ඔසුසල්",
      "එකම තීරු කේතය ඇති තොග වෙන්ව සටහන් කරන්න. කල් ඉකුත් වන දිනය හා ඇසුරුමේ කාණ්ඩ අංකය බිල් කිරීමේදී බලන්න.",
    ],
    ta: [
      "மருந்தகங்கள்",
      "ஒரே பார்கோடு கொண்ட தொகுதிகளைத் தனித்தனியாகப் பதிவு செய்யுங்கள். பில் போடும்போது காலாவதி தேதியையும் தொகுதி எண்ணையும் சரிபார்க்கவும்.",
    ],
  },
  hardware: {
    image: "04_pos_checkout",
    guides: [
      "purchasing/purchase-orders",
      "products-inventory/product-catalog",
      "customers/credit-and-loyalty",
    ],
    post: "buy-by-the-carton-sell-by-the-piece",
    en: [
      "Hardware shops",
      "Receive screws by the box and sell them individually. Set the conversion when receiving stock, then check the customer’s balance before extending credit.",
    ],
    si: [
      "ගොඩනැගිලි ද්‍රව්‍ය වෙළෙඳසල්",
      "පෙට්ටි ලෙස ලැබෙන ඉස්කුරුප්පු එක බැගින් විකුණන්න. තොග ලැබෙන විට ඒකක සකසන්න. ණයට දීමට පෙර ගනුදෙනුකරුගේ ශේෂය බලන්න.",
    ],
    ta: [
      "கட்டுமானப் பொருள் கடைகள்",
      "பெட்டியாக வாங்கிய திருகுகளைத் தனித்தனியாக விற்கலாம். சரக்கு வரும்போது அலகுகளை அமைக்கவும். கடன் வழங்கும் முன் வாடிக்கையாளரின் நிலுவையைப் பார்க்கவும்.",
    ],
  },
  electronics: {
    image: "32_warranty_claims",
    guides: ["products-inventory/product-catalog", "warranty/warranty-claims", "receipts/invoices"],
    post: "supplier-warranty-returns",
    en: [
      "Electronics shops",
      "Record a serial number at sale. When the customer returns, match the device to its invoice and follow the repair from intake to supplier handover.",
    ],
    si: [
      "ඉලෙක්ට්‍රොනික භාණ්ඩ වෙළෙඳසල්",
      "විකිණීමේදී අනුක්‍රමික අංකය සටහන් කරන්න. ආපසු ලැබෙන උපකරණයේ අංකය බිල සමඟ සසඳා අලුත්වැඩියා තත්ත්වය බලන්න.",
    ],
    ta: [
      "மின்னணுப் பொருள் கடைகள்",
      "விற்பனையில் வரிசை எண்ணைப் பதிவு செய்யுங்கள். சாதனம் திரும்பும்போது ரசீதுடன் ஒப்பிட்டு பழுதுபார்க்கும் நிலையைப் பின்தொடருங்கள்.",
    ],
  },
} as const;
export const shopKeys = Object.keys(shops) as (keyof typeof shops)[];
export function language(locale: string) {
  return locale === "ta" || locale === "si" ? locale : "en";
}
export const demoTitle = {
  en: "Try a sample checkout",
  si: "බිල් කිරීම අත්හදා බලන්න",
  ta: "மாதிரி பில் போட்டுப் பாருங்கள்",
};
