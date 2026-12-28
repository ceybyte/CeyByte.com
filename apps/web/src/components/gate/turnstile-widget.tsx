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
          size?: "normal" | "compact" | "flexible";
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
  const [attempt, retry] = useState(0);
  const [compact, setCompact] = useState<boolean>();
  const [theme, setTheme] = useState<"light" | "dark">("dark");
  useEffect(() => {
    const update = () => setTheme(document.documentElement.dataset.theme === "light" ? "light" : "dark");
    const observer = new MutationObserver(update);
    observer.observe(document.documentElement, { attributes: true, attributeFilter: ["data-theme"] });
    update();
    const resize = new ResizeObserver(([entry]) => {
      if (entry?.contentRect.width) setCompact(entry.contentRect.width < 300);
    });
    resize.observe(containerRef.current!.parentElement!);
    return () => {
      resize.disconnect();
      observer.disconnect();
    };
  }, []);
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

    if (compact === undefined) return;
    const renderWidget = () => {
      if (!isMounted || !containerRef.current || !window.turnstile) return;
      if (widgetIdRef.current) return;
      onToken("");

      try {
        widgetIdRef.current = window.turnstile.render(containerRef.current, {
          sitekey: SITE_KEY,
          action,
          theme,
          size: compact ? "compact" : "flexible",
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

    const timeout = setTimeout(() => {
      if (!widgetIdRef.current) setFailed(true);
    }, 15000);
    return () => {
      clearTimeout(timeout);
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
  }, [action, onToken, theme, compact, attempt]);

  return (
    <div className="my-2 flex w-full min-w-0 flex-col items-center">
      {failed && (
        <p role="alert">
          {t("TURNSTILE_FAILED")}{" "}
          <button
            type="button"
            className="min-h-11 underline"
            onClick={() => {
              if (!window.turnstile) document.querySelector('script[src*="turnstile/v0/api.js"]')?.remove();
              setFailed(false);
              retry((n) => n + 1);
            }}
          >
            Retry
          </button>
        </p>
      )}
      <div ref={containerRef} className={compact ? "min-h-[140px]" : "min-h-[65px] w-full"} />
    </div>
  );
}
