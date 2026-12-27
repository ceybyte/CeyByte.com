"use client";

import React, { useRef, useEffect, useState } from "react";
import Link from "next/link";
import { Search, HelpCircle, RefreshCw, ExternalLink } from "lucide-react";
import { AdminShortcutsModal } from "./admin-shortcuts-modal";
import { triggerRebuild } from "../api";
import { toast } from "sonner";

interface AdminTopbarProps {
  onSearch?: (query: string) => void;
}

export function AdminTopbar({ onSearch }: AdminTopbarProps) {
  const [shortcutsOpen, setShortcutsOpen] = useState(false);
  const [searchVal, setSearchVal] = useState("");
  const [isRebuilding, setIsRebuilding] = useState(false);
  const searchInputRef = useRef<HTMLInputElement>(null);

  useEffect(() => {
    function handleKeyDown(e: KeyboardEvent) {
      const activeEl = document.activeElement;
      const isInput = activeEl?.tagName === "INPUT" || activeEl?.tagName === "TEXTAREA";

      if (e.key === "/" && !isInput) {
        e.preventDefault();
        searchInputRef.current?.focus();
      } else if (e.key === "?" && !isInput) {
        e.preventDefault();
        setShortcutsOpen((prev) => !prev);
      }
    }

    window.addEventListener("keydown", handleKeyDown);
    return () => window.removeEventListener("keydown", handleKeyDown);
  }, []);

  async function handleRebuild() {
    setIsRebuilding(true);
    try {
      await triggerRebuild("admin_topbar_manual");
      toast.success("Site rebuild triggered successfully");
    } catch (err: unknown) {
      const msg = err instanceof Error ? err.message : "Failed to trigger rebuild";
      toast.error(msg);
    } finally {
      setIsRebuilding(false);
    }
  }

  function handleSearchChange(e: React.ChangeEvent<HTMLInputElement>) {
    setSearchVal(e.target.value);
    onSearch?.(e.target.value);
  }

  return (
    <>
      <header className="border-hairline bg-surface sticky top-0 z-30 flex min-h-14 w-full flex-wrap items-center justify-between gap-2 border-b px-4 py-2">
        {/* Left: Brand + Env */}
        <div className="flex items-center gap-3">
          <Link href="/admin" className="flex items-center gap-2">
            <span className="text-text-primary font-mono text-sm font-bold tracking-tight">
              CB<span className="text-azure">.</span>POS
            </span>
            <span className="bg-surface-elevated text-text-muted rounded px-1.5 py-0.5 text-[10px] font-semibold">
              ADMIN
            </span>
          </Link>
        </div>

        {/* Center: Search */}
        <div className="order-last flex w-full items-center md:order-none md:max-w-md md:flex-1 md:px-4">
          <form action="/admin/merchants/" role="search" className="relative w-full">
            <Search className="text-text-muted absolute top-1/2 left-3 h-3.5 w-3.5 -translate-y-1/2" />
            <input
              ref={searchInputRef}
              type="search"
              name="q"
              aria-label="Search merchants"
              value={searchVal}
              onChange={handleSearchChange}
              placeholder="Search merchants"
              className="border-hairline bg-canvas text-text-primary placeholder:text-text-muted focus:border-azure focus:ring-azure h-11 w-full rounded-md border pr-8 pl-9 text-base focus:ring-1 focus:outline-none md:h-9 md:text-sm"
            />
            <kbd className="border-hairline bg-surface text-text-muted absolute top-1/2 right-2.5 -translate-y-1/2 rounded border px-1.5 py-0.5 font-mono text-[10px]">
              /
            </kbd>
          </form>
        </div>

        {/* Right: Actions */}
        <div className="flex items-center gap-2">
          <button
            type="button"
            onClick={handleRebuild}
            disabled={isRebuilding}
            title="Trigger static rebuild on GitHub Actions"
            className="border-hairline bg-surface-elevated text-text-muted hover:border-azure/40 hover:text-text-primary hidden items-center gap-1.5 rounded-md border px-2.5 py-1.5 text-xs font-medium sm:inline-flex"
          >
            <RefreshCw className={`h-3 w-3 ${isRebuilding ? "text-azure animate-spin" : ""}`} />
            <span>Rebuild</span>
          </button>

          <button
            type="button"
            onClick={() => setShortcutsOpen(true)}
            aria-label="Keyboard shortcuts"
            className="border-hairline bg-surface-elevated text-text-muted hover:text-text-primary flex h-8 w-8 items-center justify-center rounded-md border"
          >
            <HelpCircle className="h-4 w-4" />
          </button>

          <Link
            href="/en"
            target="_blank"
            rel="noopener noreferrer"
            title="Open public website"
            className="border-hairline bg-surface-elevated text-text-muted hover:text-text-primary flex h-8 w-8 items-center justify-center rounded-md border"
          >
            <ExternalLink className="h-3.5 w-3.5" />
          </Link>
        </div>
      </header>

      <AdminShortcutsModal open={shortcutsOpen} onClose={() => setShortcutsOpen(false)} />
    </>
  );
}
