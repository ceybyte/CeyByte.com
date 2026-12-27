"use client";

import React from "react";
import type { TagItem } from "../types";

export interface TagFilterBarProps {
  activeTag: string;
  onSelectTag: (tag: string) => void;
  tags: TagItem[];
  className?: string;
}

export function TagFilterBar({ activeTag, onSelectTag, tags, className = "" }: TagFilterBarProps) {
  return (
    <div
      role="tablist"
      aria-label="Filter blog posts by category"
      className={`flex flex-wrap items-center gap-x-5 gap-y-1 ${className}`}
    >
      {tags.map((tag) => {
        const isActive = activeTag.toLowerCase() === tag.key.toLowerCase();
        return (
          <button
            key={tag.key}
            role="tab"
            aria-selected={isActive}
            onClick={() => onSelectTag(tag.key)}
            className={`focus-visible:ring-azure min-h-11 border-b-2 text-sm whitespace-nowrap focus:outline-none focus-visible:ring-2 ${
              isActive
                ? "border-azure-text text-azure-text font-semibold"
                : "text-muted hover:text-text border-transparent"
            }`}
          >
            {tag.label}
          </button>
        );
      })}
    </div>
  );
}
