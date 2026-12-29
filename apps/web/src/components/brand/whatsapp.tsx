export const WHATSAPP_COMMUNITY_URL = "https://chat.whatsapp.com/BS73D23VD74BbseKuoC1BM";
export function WhatsAppInvite({ label }: { label: string }) {
  return (
    <a
      href={WHATSAPP_COMMUNITY_URL}
      target="_blank"
      rel="noopener noreferrer"
      className="whatsapp-invite flex min-h-14 items-center justify-center gap-3 rounded-xl px-4 py-3 text-center text-base leading-snug font-semibold transition-colors"
    >
      <svg viewBox="0 0 32 32" className="size-7 shrink-0" aria-hidden="true" fill="currentColor">
        <path
          fillRule="evenodd"
          d="M16 1.5a14.4 14.4 0 0 0-12.5 21.6L1.4 31l8-2.1A14.4 14.4 0 1 0 16 1.5Zm0 2.5a11.9 11.9 0 1 1-6.3 22l-4.8 1.3 1.3-4.7A11.9 11.9 0 0 1 16 4Z"
        />
        <path d="M12.5 9.3c-.3-.7-.7-.7-1.5-.7-1.1 0-2.6 1.9-2.6 3.8 0 3.1 4.6 9.2 10.5 10.7 2.4.6 4.8-.8 5-2.6.1-.7.1-1-.3-1.2l-3.5-1.7c-.5-.2-.7-.2-1 .2l-1.4 1.7c-.3.3-.6.3-1 .1a12 12 0 0 1-5-4.5c-.2-.4-.1-.6.2-.9l1.1-1.4c.2-.4.2-.6.1-1Z" />
      </svg>
      <span>{label}</span>
    </a>
  );
}
