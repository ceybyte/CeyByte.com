"use client";

import { useTranslations } from "next-intl";
import React, { useEffect, useRef, useState } from "react";

interface TurnstileWidgetProps {
  onToken: (token: string) => void;
  action?: string;
}

declare global {
  interface Window {
    turnstile?: {
      render: (
        container: string | HTMLElement,
        options: {
          sitekey: string;
          action?: string;
          callback: (token: string) => void;
          "error-callback"?: () => void;
          "expired-callback"?: () => void;
          theme?: "dark" | "light" | "auto";
          size?: "normal" | "compact";
        },
      ) => string;
      reset: (widgetId: string) => void;
      remove: (widgetId: string) => void;
    };
    onloadTurnstileCallback?: () => void;
  }
}

const SITE_KEY =
  process.env.NEXT_PUBLIC_TURNSTILE_SITE_KEY ||
  (process.env.NODE_ENV === "production" ? "0x4AAAAAAFgO5u6onY8WbtL9" : "1x00000000000000000000AA");

export function TurnstileWidget({ onToken, action = "gate" }: TurnstileWidgetProps) {
  const t = useTranslations("errors");
  const [failed, setFailed] = useState(false);
  const containerRef = useRef<HTMLDivElement>(null);
  const widgetIdRef = useRef<string | null>(null);

  useEffect(() => {
    let isMounted = true;

    const isLocalhost =
      typeof window !== "undefined" &&
      (window.location.hostname === "localhost" ||
        window.location.hostname === "127.0.0.1" ||
        window.location.hostname === "");

    if (process.env.NODE_ENV !== "production" || isLocalhost) {
      onToken("1x00000000000000000000AA");
      return;
    }

    const renderWidget = () => {
      if (!isMounted || !containerRef.current || !window.turnstile) return;
      if (widgetIdRef.current) return;
      onToken("");

      try {
        widgetIdRef.current = window.turnstile.render(containerRef.current, {
          sitekey: SITE_KEY,
          action,
          theme: "dark",
          size:
            containerRef.current.parentElement && containerRef.current.parentElement.clientWidth < 300
              ? "compact"
              : "normal",
          callback: (token: string) => {
            if (isMounted) {
              setFailed(false);
              onToken(token);
            }
          },
          "expired-callback": () => {
            if (isMounted) onToken("");
          },
          "error-callback": () => {
            if (isMounted) {
              setFailed(true);
              onToken("");
            }
          },
        });
      } catch {
        setFailed(true);
      }
    };

    let interval: ReturnType<typeof setInterval> | undefined;
    if (window.turnstile) {
      renderWidget();
    } else {
      const existingScript = document.querySelector('script[src*="turnstile/v0/api.js"]');
      if (!existingScript) {
        window.onloadTurnstileCallback = () => {
          renderWidget();
        };
        const script = document.createElement("script");
        script.src =
          "https://challenges.cloudflare.com/turnstile/v0/api.js?onload=onloadTurnstileCallback&render=explicit";
        script.onerror = () => {
          if (isMounted) setFailed(true);
        };
        script.async = true;
        script.defer = true;
        document.head.appendChild(script);
      } else {
        interval = setInterval(() => {
          if (window.turnstile) {
            clearInterval(interval);
            renderWidget();
          }
        }, 100);
      }
    }

    return () => {
      isMounted = false;
      clearInterval(interval);
      if (widgetIdRef.current && window.turnstile) {
        try {
          window.turnstile.remove(widgetIdRef.current);
          widgetIdRef.current = null;
        } catch {
          // ignore cleanup errors
        }
      }
    };
  }, [action, onToken]);

  return (
    <div className="my-2 flex flex-col items-center">
      {failed && <p role="alert">{t("TURNSTILE_FAILED")}</p>}
      <div ref={containerRef} className="min-h-[65px]" />
    </div>
  );
}
