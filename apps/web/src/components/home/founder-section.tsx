import Image from "next/image";
import { Link } from "@/i18n/routing";

const copy = {
  en: [
    "Why I built CB POS",
    "When you open a shop, every rupee you spend on software is a rupee you can’t put into stock. Two years ago I started planning a free billing system for shop owners across Sri Lanka.",
    "I develop CB POS on my own. The software and updates are free. You can help by reporting a problem, checking a translation or contributing towards hosting. Donations are optional.",
    "Read my story",
    "Help fund hosting",
    "Vote on the roadmap",
    "Download a user guide",
  ],
  si: [
    "මම CB POS හැදුවේ ඇයි?",
    "කඩයක් පටන් ගන්නකොට මෘදුකාංගයට වියදම් කරන සෑම රුපියලක්ම බඩු ගන්න තිබුණු මුදලෙන් අඩු වෙනවා. ලංකාව පුරා වෙළෙඳසල් හිමියන්ට නොමිලේ බිල් ලියන්න පුළුවන් පද්ධතියක් මම සැලසුම් කළේ මීට අවුරුදු දෙකකට කලින්.",
    "මම තනිවම CB POS සංවර්ධනය කරනවා. මෘදුකාංගය සහ යාවත්කාලීන නොමිලේ. දෝෂයක් දැනුම් දීලා, පරිවර්තනයක් පරීක්ෂා කරලා හෝ කැමති නම් වෙබ් අඩවියේ වියදමට දායක වෙලා උදව් කරන්න පුළුවන්.",
    "මගේ කතාව කියවන්න",
    "දායක වන්න",
    "ඉදිරි විශේෂාංග සඳහා ඡන්දය දෙන්න",
    "පරිශීලක මාර්ගෝපදේශය බාගන්න",
  ],
  ta: [
    "நான் ஏன் CB POS உருவாக்கினேன்?",
    "கடை தொடங்கும்போது மென்பொருளுக்குச் செலவிடும் பணத்தில் சரக்கு வாங்கலாம். இரண்டு ஆண்டுகளுக்கு முன்பு இலங்கை முழுவதும் உள்ள கடை உரிமையாளர்களுக்காக இலவசமாகப் பில் போடும் அமைப்பைத் திட்டமிட்டேன்.",
    "நான் தனியாக CB POS ஐ உருவாக்குகிறேன். மென்பொருளும் புதுப்பிப்புகளும் இலவசம். பிழைகளைத் தெரிவித்து, மொழிபெயர்ப்பைச் சரிபார்த்து அல்லது விருப்பமிருந்தால் இணையதளச் செலவுக்குப் பங்களித்து உதவலாம்.",
    "என் கதையைப் படிக்கவும்",
    "பங்களிக்கவும்",
    "அடுத்த அம்சங்களுக்கு வாக்களிக்கவும்",
    "பயனர் வழிகாட்டியைப் பதிவிறக்கவும்",
  ],
} as const;
export function FounderSection({ locale }: { locale: string }) {
  const [title, intro, body, story, support, vote, guide] = copy[locale as keyof typeof copy] ?? copy.en;
  return (
    <section className="mx-auto max-w-5xl px-5 py-16 sm:px-8">
      <div className="border-hairline mb-16 flex flex-wrap items-center gap-x-6 border-y py-5">
        <h2 className="mr-auto text-lg font-semibold">{guide}</h2>
        {Object.entries({ en: "English", si: "සිංහල", ta: "தமிழ்" }).map(([code, name]) => (
          <a
            key={code}
            lang={code}
            download
            href={`/guides/${code}.pdf`}
            className="py-3 underline underline-offset-4"
          >
            {name} (PDF)
          </a>
        ))}
      </div>
      <div className="grid gap-8 sm:grid-cols-[12rem_1fr] sm:gap-12">
        <a
          href="https://github.com/HMAHD"
          className="flex items-center gap-4 self-start font-semibold sm:block"
        >
          <Image
            src="/akash-hasendra.jpg"
            width={192}
            height={192}
            alt=""
            unoptimized
            className="size-20 rounded-lg sm:mb-4 sm:size-48"
          />
          Akash Hasendra
        </a>
        <div>
          <h2 className="text-3xl font-semibold tracking-tight">{title}</h2>
          <p className="mt-5 text-xl leading-relaxed">{intro}</p>
          <p className="mt-4 leading-relaxed">{body}</p>
          <div className="mt-5 flex flex-wrap gap-x-6 underline underline-offset-4">
            <Link className="py-3" href="/blog/why-i-built-cb-pos">
              {story}
            </Link>
            <Link className="py-3" href="/roadmap">
              {vote}
            </Link>
            <Link className="py-3" href="/donate">
              {support}
            </Link>
          </div>
        </div>
      </div>
    </section>
  );
}
