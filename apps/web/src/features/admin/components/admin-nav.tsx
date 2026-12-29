"use client";

import React from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import {
  LayoutDashboard,
  Store,
  HeartHandshake,
  MessageSquare,
  BookOpen,
  Newspaper,
  Tag,
  Download,
  Users,
  ShieldCheck,
} from "lucide-react";

interface NavItem {
  label: string;
  href: string;
  icon: React.ComponentType<{ className?: string }>;
  badge?: number | string;
}

interface AdminNavProps {
  counts?: {
    merchants?: number;
    donations?: number;
    feedback?: number;
    docs?: number;
    blog?: number;
  };
}

export function AdminNav({ counts }: AdminNavProps) {
  const pathname = usePathname();

  const NAV_ITEMS: NavItem[] = [
    { label: "Overview", href: "/admin", icon: LayoutDashboard },
    { label: "Merchants", href: "/admin/merchants", icon: Store, badge: counts?.merchants },
    { label: "Donations", href: "/admin/donations", icon: HeartHandshake, badge: counts?.donations ?? "—" },
    { label: "Feedback", href: "/admin/feedback", icon: MessageSquare, badge: counts?.feedback ?? "—" },
    { label: "Docs", href: "/admin/docs", icon: BookOpen, badge: counts?.docs },
    { label: "Blog", href: "/admin/blog", icon: Newspaper, badge: counts?.blog },
    { label: "Releases", href: "/admin/releases", icon: Tag },
    { label: "Downloads", href: "/admin/downloads", icon: Download },
    { label: "Users", href: "/admin/users", icon: Users },
    { label: "Audit", href: "/admin/audit", icon: ShieldCheck },
  ];

  return (
    <aside className="border-hairline bg-surface w-full overflow-x-auto md:w-56 md:shrink-0 md:border-r">
      <nav className="flex gap-1 p-2 md:flex-col md:p-3">
        {NAV_ITEMS.map((item) => {
          const isActive =
            item.href === "/admin"
              ? pathname.replace(/\/$/, "") === "/admin"
              : pathname.startsWith(item.href);
          const Icon = item.icon;

          return (
            <Link
              key={item.href}
              href={item.href}
              aria-current={isActive ? "page" : undefined}
              className={`flex min-h-11 shrink-0 items-center justify-between gap-2 rounded-md px-3 py-2 text-sm font-medium transition-colors ${
                isActive
                  ? "bg-surface-elevated text-text-primary font-semibold"
                  : "text-text-muted hover:bg-surface-elevated/50 hover:text-text-primary"
              }`}
            >
              <div className="flex items-center gap-2.5">
                <Icon className={`h-4 w-4 ${isActive ? "text-azure" : "text-text-muted"}`} />
                <span>{item.label}</span>
              </div>
              {item.badge !== undefined && (
                <span className="bg-canvas text-text-muted rounded px-1.5 py-0.5 font-mono text-[10px]">
                  {item.badge}
                </span>
              )}
            </Link>
          );
        })}
      </nav>
    </aside>
  );
}
