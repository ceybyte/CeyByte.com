"use client";
import { useState } from "react";
import { useLocale } from "next-intl";
import { language } from "@/components/features/shops";

const copy = {
  en: {
    heading: "What will CB POS cost your shop?",
    hint: "Enter your own costs in whole rupees. Leave anything you already have blank. CB POS software and updates are free.",
    fields: ["New equipment", "One-time setup", "Monthly support", "Paper and supplies per month"],
    year: "First year",
    later: "Each year after that",
    rule: "The first year includes equipment, setup and 12 months of running costs. Later years assume the same monthly costs.",
    reset: "Clear amounts",
  },
  si: {
    heading: "CB POS දාගන්න ඔබේ කඩේට කීයක් යයිද?",
    hint: "CB POS මෘදුකාංගයත් යාවත්කාලීන කිරීම්ත් නොමිලේ. දැනටමත් තියෙන දේවල් අතහැරලා ඉතිරි වියදම් රුපියල්වලින් දාන්න. සත ගණන් අවශ්‍ය නැහැ.",
    fields: ["අලුතින් ගන්න උපකරණ", "මුලින් සවි කරන්න යන ගාණ", "මාසෙකට නඩත්තු ගාස්තුව", "මාසෙකට බිල් රෝල් සහ වෙනත් ද්‍රව්‍ය"],
    year: "පළමු අවුරුද්දට",
    later: "ඊළඟ අවුරුද්දේ සිට වසරකට",
    rule: "පළමු අවුරුද්දට උපකරණ සහ සවි කිරීමේ වියදමත් මාස 12ක වියදමත් එකතු වෙනවා. ඊළඟ අවුරුදුවලට ගණන් හදන්නේ මාසික වියදම ඒ විදිහටම තිබුණොත් යන ගාණයි.",
    reset: "ගණන් මකන්න",
  },
  ta: {
    heading: "உங்கள் கடையில் CB POS அமைக்க எவ்வளவு செலவாகும்?",
    hint: "CB POS மென்பொருளும் புதுப்பிப்புகளும் இலவசம். ஏற்கெனவே உள்ள சாதனங்களைத் தவிர்த்து மற்றச் செலவுகளை முழு ரூபாயில் பதியுங்கள்.",
    fields: [
      "புதிதாக வாங்கும் சாதனங்கள்",
      "ஒரு தடவை செலுத்தும் நிறுவல் கட்டணம்",
      "மாதாந்தப் பராமரிப்புக் கட்டணம்",
      "மாதத்துக்கான பில் ரோல்களும் ஏனைய பொருட்களும்",
    ],
    year: "முதல் வருடம்",
    later: "அடுத்தடுத்த வருடங்களில் ஆண்டுக்கு",
    rule: "முதல் வருடச் செலவில் சாதனங்களின் விலை, நிறுவல் கட்டணம், 12 மாதச் செலவு ஆகியவை அடங்கும். அடுத்த வருடங்களுக்கும் அதே மாதச் செலவை வைத்துக் கணித்துள்ளோம்.",
    reset: "தொகைகளை அழிக்கவும்",
  },
};
export function SetupCost() {
  const lang = language(useLocale());
  const t = copy[lang];
  const [values, set] = useState(["", "", "", ""]);
  const [equipment = 0, setup = 0, support = 0, supplies = 0] = values.map(Number);
  const annual = 12 * (support + supplies);
  const money = (n: number) =>
    values.some(Boolean)
      ? (lang === "si" ? "රු. " : lang === "ta" ? "ரூ. " : "Rs. ") + n.toLocaleString("en-US")
      : "—";
  return (
    <section
      id="setup-cost"
      className="border-hairline mb-10 scroll-mt-24 border-y py-7"
      aria-labelledby="estimate"
    >
      <h2 id="estimate" className="text-2xl leading-snug font-semibold">
        {t.heading}
      </h2>
      <p className="text-muted my-4 leading-relaxed">{t.hint}</p>
      <div className="grid items-end gap-4 sm:grid-cols-2">
        {t.fields.map((name, i) => (
          <label key={i} className="min-w-0">
            {name}
            <input
              inputMode="numeric"
              type="text"
              className="border-hairline bg-surface mt-2 block h-12 w-full rounded-md border px-3 tabular-nums"
              value={values[i]}
              onChange={(e) => {
                const next = e.target.value.replace(/,/g, "");
                if (/^\d{0,9}$/.test(next)) set(values.map((v, j) => (j === i ? next : v)));
              }}
            />
          </label>
        ))}
      </div>
      <dl aria-live="polite" className="mt-6 space-y-3">
        {[
          [t.year, money(equipment + setup + annual)],
          [t.later, money(annual)],
        ].map(([label, amount]) => (
          <div key={label} className="flex flex-wrap items-baseline justify-between gap-x-4 gap-y-1">
            <dt>{label}</dt>
            <dd className="text-xl font-semibold tabular-nums">{amount}</dd>
          </div>
        ))}
      </dl>
      <p className="text-muted mt-4 text-sm leading-relaxed">{t.rule}</p>
      <button
        type="button"
        className="text-azure-text mt-2 min-h-11 underline underline-offset-4"
        onClick={() => set(["", "", "", ""])}
      >
        {t.reset}
      </button>
    </section>
  );
}
