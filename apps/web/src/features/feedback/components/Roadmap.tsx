"use client";
import { useEffect, useState } from "react";
import Link from "next/link";
import { fetchFeedbackList } from "../api";
import { FeedbackCard } from "./FeedbackCard";

const labels = {
  en: [
    "Development roadmap",
    "Suggest a feature",
    "Planned",
    "In progress",
    "Released",
    "No entries yet.",
    "Try again",
    "Previous",
    "Next",
    "Unable to load updates.",
  ],
  si: [
    "සංවර්ධන සැලැස්ම",
    "යෝජනාවක් කරන්න",
    "සැලසුම් කළ",
    "සකස් කරමින් පවතී",
    "නිකුත් කළ",
    "තවම කිසිවක් නැත.",
    "නැවත උත්සාහ කරන්න",
    "පෙර",
    "ඊළඟ",
    "දත්ත ලබා ගත නොහැක.",
  ],
  ta: [
    "மேம்பாட்டுத் திட்டம்",
    "அம்சத்தைப் பரிந்துரைக்கவும்",
    "திட்டமிட்டவை",
    "நடைபெறுபவை",
    "வெளியிடப்பட்டவை",
    "இன்னும் பதிவுகள் இல்லை.",
    "மீண்டும் முயலவும்",
    "முந்தையது",
    "அடுத்து",
    "தரவை ஏற்ற முடியவில்லை.",
  ],
} as const;
function Lane({ locale, status, index }: { locale: string; status: string; index: number }) {
  const t = labels[locale as keyof typeof labels] ?? labels.en;
  const [page, setPage] = useState(1);
  const [retry, setRetry] = useState(0);
  const [result, setResult] = useState<Awaited<ReturnType<typeof fetchFeedbackList>> | null>();
  useEffect(() => {
    let active = true;
    setResult(undefined);
    fetchFeedbackList({ status, page, pageSize: 5, sort: "votes" })
      .then((r) => {
        if (active) setResult(r);
      })
      .catch(() => {
        if (active) setResult(null);
      });
    return () => {
      active = false;
    };
  }, [status, page, retry]);
  return (
    <section className="border-hairline mt-10 border-t pt-5">
      <h2 className="mb-3 text-xl font-semibold">
        {t[index + 2]} {result && `(${result.total})`}
      </h2>
      {result === undefined ? (
        <p role="status">…</p>
      ) : result === null ? (
        <p role="alert">
          {t[9]}{" "}
          <button className="min-h-11 underline" onClick={() => setRetry(retry + 1)}>
            {t[6]}
          </button>
        </p>
      ) : (
        <>
          {!result.items.length && <p>{t[5]}</p>}
          {result.items.map((ticket) => (
            <FeedbackCard key={ticket.id} ticket={ticket} locale={locale} />
          ))}
          {result.totalPages > 1 && (
            <div className="flex items-center gap-5">
              <button
                className="min-h-11 disabled:opacity-40"
                disabled={page === 1}
                onClick={() => setPage(page - 1)}
              >
                {t[7]}
              </button>
              {page}/{result.totalPages}
              <button
                className="min-h-11 disabled:opacity-40"
                disabled={page >= result.totalPages}
                onClick={() => setPage(page + 1)}
              >
                {t[8]}
              </button>
            </div>
          )}
        </>
      )}
    </section>
  );
}
export function Roadmap({ locale }: { locale: string }) {
  const t = labels[locale as keyof typeof labels] ?? labels.en;
  return (
    <div className="mx-auto max-w-4xl px-5 py-16">
      <h1 className="mb-5 text-4xl font-semibold">{t[0]}</h1>
      <Link className="underline" href={`/${locale}/feedback/new/?type=feature`}>
        {t[1]}
      </Link>
      {["planned", "in_progress", "shipped"].map((status, index) => (
        <Lane key={status} status={status} index={index} locale={locale} />
      ))}
    </div>
  );
}
