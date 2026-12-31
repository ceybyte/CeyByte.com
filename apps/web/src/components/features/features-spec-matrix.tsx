"use client";
import { useLocale } from "next-intl";
import { useState } from "react";
import { demoTitle, language } from "./shops";
import { Link } from "@/i18n/routing";

const copy = {
  en: [
    "What to check before choosing a POS system",
    "Ask each provider",
    "CB POS",
    "Try billing without internet",
    "Compare software costs",
    "Monthly fee per counter (Rs.)",
    "Counters",
    "Years",
    "Subscription total",
    "CB POS licence",
    "Hardware, installation and support costs are excluded.",
  ],
  si: [
    "POS පද්ධතියක් තෝරාගැනීමට පෙර",
    "සැපයුම්කරුගෙන් විමසන්න",
    "CB POS",
    "අන්තර්ජාලය නැතිව බිල් කරන්න",
    "මෘදුකාංග වියදම සසඳන්න",
    "කවුන්ටරයක මාසික ගාස්තුව (රු.)",
    "කවුන්ටර",
    "වසර",
    "දායකත්ව එකතුව",
    "CB POS බලපත්‍රය",
    "උපකරණ, ස්ථාපන සහ සේවා වියදම් ඇතුළත් නැත.",
  ],
  ta: [
    "POS அமைப்பைத் தேர்வு செய்யும் முன்",
    "வழங்குநரிடம் கேளுங்கள்",
    "CB POS",
    "இணையமின்றி பில் போடுங்கள்",
    "மென்பொருள் செலவை ஒப்பிடுங்கள்",
    "ஒரு கவுன்டருக்கான மாதக் கட்டணம் (ரூ.)",
    "கவுன்டர்கள்",
    "ஆண்டுகள்",
    "சந்தா மொத்தம்",
    "CB POS உரிமம்",
    "சாதனங்கள், நிறுவல் மற்றும் ஆதரவு செலவுகள் சேர்க்கப்படவில்லை.",
  ],
} as const;
const rows = [
  [
    "getting-started/install",
    "What do the licence and updates cost?|No licence or subscription fee. Updates are free.",
    "බලපත්‍ර සහ යාවත්කාලීන ගාස්තුව කීයද?|බලපත්‍රය හා යාවත්කාලීන නොමිලේ.",
    "உரிமம் மற்றும் புதுப்பிப்புக் கட்டணம் என்ன?|உரிமமும் புதுப்பிப்புகளும் இலவசம்.",
  ],
  [
    "cashiering/checkout",
    "Can I bill during an internet outage?|Billing runs locally on Windows.",
    "අන්තර්ජාලය නැතිව බිල් කළ හැකිද?|Windows පරිගණකයේ බිල් කළ හැක.",
    "இணையம் இல்லாமல் பில் போடலாமா?|Windows கணினியில் பில் போடலாம்.",
  ],
  [
    "backup-restore/network-and-backup",
    "Can I connect more counters?|LAN sync and PostgreSQL network options",
    "කවුන්ටර එකතු කළ හැකිද?|LAN Sync සහ PostgreSQL",
    "கூடுதல் கவுன்டர்கள் இணைக்கலாமா?|LAN Sync மற்றும் PostgreSQL",
  ],
  [
    "backup-restore/network-and-backup",
    "Can I keep my own backups?|Local data and encrypted backups",
    "දත්ත පිටපත් තබාගත හැකිද?|සංකේතනය කළ උපස්ථ",
    "காப்புப்பிரதி எடுக்கலாமா?|மறையாக்கப்பட்ட காப்புப்பிரதிகள்",
  ],
  [
    "customers/credit-and-loyalty",
    "How do I track customer credit?|Credit ledger, limits and repayments",
    "ණය සටහන් කරන්නේ කෙසේද?|ණය පොත, සීමා සහ ආපසු ගෙවීම්",
    "கடனை எப்படிக் கண்காணிப்பது?|கடன் பேரேடு, வரம்புகள் மற்றும் திருப்பிச் செலுத்துதல்",
  ],
  [
    "products-inventory/stock-control",
    "How do I check expiry dates?|Batch tracking and expiry filters",
    "කල් ඉකුත් වීම බලන්නේ කෙසේද?|කාණ්ඩ හා කල් ඉකුත් වීමේ පෙරහන්",
    "காலாவதியை எப்படிப் பார்ப்பது?|தொகுதி மற்றும் காலாவதி வடிகட்டிகள்",
  ],
  [
    "warranty/warranty-claims",
    "How are repairs tracked?|Serial numbers and supplier claims",
    "අලුත්වැඩියා සටහන් කරන්නේ කෙසේද?|අනුක්‍රමික අංක හා සැපයුම්කරු වෙත ඉල්ලීම්",
    "பழுதுபார்ப்பைப் பின்தொடரலாமா?|வரிசை எண்கள் மற்றும் உத்தரவாதக் கோரிக்கைகள்",
  ],
  [
    "hardware/settings",
    "Can I use my current printer?|Check supported connections and receipt settings",
    "පවතින මුද්‍රණ යන්ත්‍රය ගැළපේද?|සම්බන්ධතා සහ රිසිට් සැකසුම් බලන්න",
    "தற்போதைய அச்சுப்பொறி பொருந்துமா?|இணைப்புகளையும் ரசீது அமைப்புகளையும் பார்க்கவும்",
  ],
  [
    "hardware/settings",
    "Which receipt languages are available?|English, Sinhala and Tamil",
    "රිසිට්පත් භාෂා මොනවාද?|සිංහල, දෙමළ සහ ඉංග්‍රීසි",
    "ரசீது மொழிகள் என்ன?|தமிழ், சிங்களம், ஆங்கிலம்",
  ],
  [
    "troubleshooting/troubleshooting",
    "Where can I get help?|User guides and community feedback",
    "උදව් ලබාගන්නේ කෙසේද?|මාර්ගෝපදේශ සහ ප්‍රජා සහාය",
    "உதவி எங்கே கிடைக்கும்?|வழிகாட்டிகளும் சமூக ஆதரவும்",
  ],
] as const;
export function FeaturesSpecMatrix({ costSlug }: { costSlug?: string }) {
  const lang = language(useLocale()),
    t = copy[lang];
  const [values, setValues] = useState(["", "1", "1"]);
  const total = subscriptionTotal(values);
  return (
    <section className="mx-auto max-w-6xl px-5 py-12">
      <h2 className="mb-7 text-3xl font-semibold">{t[0]}</h2>
      <table className="border-hairline w-full table-fixed border-y text-left text-sm sm:text-base">
        <thead>
          <tr>
            <th className="py-4">{t[1]}</th>
            <th>{t[2]}</th>
          </tr>
        </thead>
        <tbody>
          {rows.map((row) => {
            const [q, a] = row[lang === "en" ? 1 : lang === "si" ? 2 : 3].split("|");
            return (
              <tr key={q} className="border-hairline border-t align-top">
                <th scope="row" className="py-4 pr-3 font-normal">
                  {q}
                </th>
                <td className="py-4">
                  <Link
                    className="text-azure-text underline-offset-4 hover:underline"
                    href={"/docs/" + row[0]}
                  >
                    {a}
                  </Link>
                </td>
              </tr>
            );
          })}
        </tbody>
      </table>
      <h2 className="mt-14 mb-5 text-2xl font-semibold">{t[4]}</h2>
      <div className="grid items-end gap-4 sm:grid-cols-[2fr_1fr_1fr]">
        {values.map((v, i) => (
          <label key={i}>
            {t[i + 5]}
            <input
              type="text"
              inputMode="numeric"
              maxLength={i ? 3 : 8}
              value={v}
              onChange={(e) => {
                if (/^\d*$/.test(e.target.value))
                  setValues(values.map((old, j) => (i === j ? e.target.value : old)));
              }}
              className="border-hairline mt-2 block h-12 w-full rounded-md border px-3"
            />
          </label>
        ))}
      </div>
      <div className="my-5 flex flex-wrap gap-x-10 gap-y-2 text-lg font-medium" aria-live="polite">
        <span>
          {t[8]} {total === null ? "—" : "Rs. " + total.toLocaleString("en-US")}
        </span>
        <span>{t[9]} Rs. 0</span>
      </div>
      <p className="text-muted">{t[10]}</p>
      {costSlug && (
        <Link
          className="text-azure-text mt-4 block w-fit py-3 underline"
          href={`/blog/${costSlug}/#setup-cost`}
        >
          {lang === "si"
            ? "උපකරණත් එක්ක පළමු අවුරුද්දට යන වියදම බලන්න"
            : lang === "ta"
              ? "சாதனங்களுடன் முதல் வருடச் செலவைக் கணித்துப் பாருங்கள்"
              : "Estimate first-year costs including equipment"}
        </Link>
      )}
      <Link className="text-azure-text mt-6 inline-block py-3 underline" href="/demo">
        {demoTitle[lang]}
      </Link>
    </section>
  );
}

import { subscriptionTotal } from "./cost";
