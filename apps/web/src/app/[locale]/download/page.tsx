import { Suspense } from "react";
import type { Metadata } from "next";
import { setRequestLocale } from "next-intl/server";
import { routing } from "@/i18n/routing";
import { buildMetadata } from "@/lib/metadata";

import { DownloadView } from "./download-view";

export function generateStaticParams() {
  return routing.locales.map((locale) => ({ locale }));
}

function downloadCopy(locale: string) {
  const copy = {
    en: {
      title: "Download CB POS for Windows",
      description:
        "Get the free offline POS installer for Windows 10 or later. Sign in and choose personal or business use to download CB POS.",
    },
    si: {
      title: "Windows සඳහා CB POS බාගන්න",
      description:
        "Windows 10 හෝ ඊට පසු අනුවාදයක් සඳහා CB POS නොමිලේ බාගන්න. ගිණුමට පිවිස පුද්ගලික හෝ ව්‍යාපාරික භාවිතය තෝරන්න.",
    },
    ta: {
      title: "Windows கணினிக்கு CB POS பதிவிறக்கம்",
      description:
        "Windows 10 அல்லது அதற்குப் பிந்தைய பதிப்புகளுக்கு CB POS ஐ இலவசமாகப் பதிவிறக்கலாம். உள்நுழைந்து தனிப்பட்ட பயன்பாடா வணிகப் பயன்பாடா என்பதைத் தேர்ந்தெடுக்கவும்.",
    },
  };
  return copy[locale as keyof typeof copy] ?? copy.en;
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ locale: string }>;
}): Promise<Metadata> {
  const { locale } = await params;
  return buildMetadata({
    locale,
    path: "/download",
    ...downloadCopy(locale),
  });
}

type Props = {
  params: Promise<{ locale: string }>;
};

export default async function DownloadPage({ params }: Props) {
  const { locale } = await params;
  setRequestLocale(locale);

  return (
    <div className="bg-canvas min-h-[calc(100vh-var(--header-h))] px-4 py-6 sm:px-6 sm:py-10 lg:px-8">
      <div className="mx-auto max-w-2xl">
        <Suspense
          fallback={
            <div role="status">
              <h1 className="text-2xl font-bold">{downloadCopy(locale).title}</h1>
              <p>{downloadCopy(locale).description}</p>
            </div>
          }
        >
          <DownloadView locale={locale} />
        </Suspense>
      </div>
    </div>
  );
}
