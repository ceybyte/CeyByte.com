"use client";
import { useState } from "react";
import { Link } from "@/i18n/routing";
const copy = {
  en: [
    "Practice with sample prices. No sale is saved or payment collected.",
    "Tea",
    "Rice",
    "Soap",
    "Total",
    "Cash received",
    "Change",
    "Finish sample sale",
    "Sample receipt",
    "Start over",
    "Download CB POS",
    "Still due",
  ],
  si: [
    "ආදර්ශ මිල ගණන් සමඟ පුහුණු වන්න. මුදල් අය කිරීමක් හෝ විකිණීම සුරැකීමක් සිදු නොවේ.",
    "තේ",
    "හාල්",
    "සබන්",
    "එකතුව",
    "ලැබුණු මුදල",
    "ඉතිරිය",
    "බිල අවසන් කරන්න",
    "ආදර්ශ බිල්පත",
    "නැවත අරඹන්න",
    "CB POS බාගන්න",
    "ගෙවීමට ඉතිරි",
  ],
  ta: [
    "மாதிரி விலைகளுடன் பயிற்சி செய்யுங்கள். விற்பனை சேமிக்கப்படாது. பணம் பெறப்படாது.",
    "தேநீர்",
    "அரிசி",
    "சோப்பு",
    "மொத்தம்",
    "பெற்ற பணம்",
    "மீதி",
    "மாதிரி விற்பனையை முடிக்கவும்",
    "மாதிரி ரசீது",
    "மீண்டும் தொடங்கவும்",
    "CB POS பதிவிறக்கம்",
    "செலுத்த வேண்டியது",
  ],
} as const;
const prices = [350, 240, 120];
export function Checkout({ lang }: { lang: keyof typeof copy }) {
  const t = copy[lang];
  const [qty, setQty] = useState([0, 0, 0]);
  const [cash, setCash] = useState("");
  const [paid, setPaid] = useState(false);
  const total = prices.reduce((sum, p, i) => sum + p * qty[i]!, 0);
  const balance = Number(cash) - total;
  function change(i: number, d: number) {
    setQty((old) => old.map((n, j) => (i === j ? n + d : n)));
  }
  return (
    <>
      <p className="mt-4">{t[0]}</p>
      <div className="mt-8 grid items-start gap-10 md:grid-cols-2">
        <div className="divide-hairline divide-y">
          {paid && (
            <h2 role="status" className="pb-4 text-xl font-semibold">
              {t[8]}
            </h2>
          )}
          {prices.map((price, i) =>
            paid && !qty[i] ? null : (
              <div key={price} className="flex flex-wrap items-center justify-between gap-2 py-4">
                <div>
                  {t[i + 1]}
                  <br />
                  <span className="text-muted text-sm">Rs. {price}</span>
                </div>
                <div className="flex items-center gap-3 tabular-nums">
                  {!paid && (
                    <button
                      aria-label={"− " + t[i + 1]}
                      className="size-12 rounded border text-xl disabled:opacity-40"
                      disabled={!qty[i]}
                      onClick={() => change(i, -1)}
                    >
                      −
                    </button>
                  )}
                  {qty[i]}
                  {!paid ? (
                    <button
                      className="size-12 rounded border text-xl"
                      aria-label={"+ " + t[i + 1]}
                      disabled={qty[i] === 99}
                      onClick={() => change(i, 1)}
                    >
                      +
                    </button>
                  ) : (
                    <span> / Rs. {qty[i]! * price}</span>
                  )}
                </div>
              </div>
            ),
          )}
        </div>
        <div className="bg-surface border-hairline space-y-5 rounded-lg border p-5">
          <p className="text-xl font-semibold" aria-live="polite">
            {t[4]} Rs. {total}
          </p>
          {paid ? (
            <p>
              {t[5]} Rs. {cash}
            </p>
          ) : (
            <label className="block">
              {t[5]} (Rs.)
              <input
                inputMode="numeric"
                className="border-hairline mt-2 block min-h-12 w-full rounded border px-3 text-base"
                value={cash}
                onChange={(e) => {
                  if (/^\d{0,7}$/.test(e.target.value)) setCash(e.target.value);
                }}
              />
            </label>
          )}
          <p aria-live="polite">
            {balance < 0 ? t[11] : t[6]} Rs. {Math.abs(balance)}
          </p>
          {!paid && (
            <button
              className="bg-text text-canvas min-h-12 w-full rounded px-2 font-semibold disabled:opacity-40"
              disabled={!total || balance < 0}
              onClick={() => setPaid(true)}
            >
              {t[7]}
            </button>
          )}
          <button
            className="min-h-11 underline"
            onClick={() => {
              setQty([0, 0, 0]);
              setCash("");
              setPaid(false);
            }}
          >
            {t[9]}
          </button>
        </div>
      </div>
      <Link className="mt-8 inline-block py-3 underline" href="/download">
        {t[10]}
      </Link>
    </>
  );
}
