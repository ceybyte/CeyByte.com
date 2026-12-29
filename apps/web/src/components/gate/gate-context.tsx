"use client";

import React, { createContext, useCallback, useContext, useEffect, useState, type ReactNode } from "react";
import { useSearchParams } from "next/navigation";
import type { Step1ShopData } from "@cbpos/shared/schemas/download-gate";

export type GateStep = 1 | 2 | "done";

export interface GateReleaseData {
  version: string;
  exe_name: string;
  exe_size: number;
  exe_sha256: string;
  notes_md?: string;
}

export interface GateDownloadResult {
  downloadUrl: string;
  claimToken: string;
  release: GateReleaseData | null;
}

interface GateContextValue {
  isOpen: boolean;
  step: GateStep;
  openGate: (step?: GateStep) => void;
  closeGate: () => void;
  setStep: (step: GateStep) => void;
  step1Draft: Partial<Step1ShopData> | null;
  setStep1Draft: (draft: Partial<Step1ShopData> | null) => void;
  downloadResult: GateDownloadResult | null;
  setDownloadResult: (res: GateDownloadResult | null) => void;
}

const GateContext = createContext<GateContextValue | null>(null);

function SearchParamsSync({ onDownloadParam }: { onDownloadParam: () => void }) {
  const searchParams = useSearchParams();
  useEffect(() => {
    if (searchParams.get("download") === "1") {
      onDownloadParam();
    }
  }, [searchParams, onDownloadParam]);
  return null;
}

export function GateProvider({ children }: { children: ReactNode }) {
  const [isOpen, setIsOpen] = useState(false);
  const [step, setStep] = useState<GateStep>(1);
  const [step1Draft, setStep1DraftState] = useState<Partial<Step1ShopData> | null>(null);
  const [downloadResult, setDownloadResult] = useState<GateDownloadResult | null>(null);

  // Keep contact details in memory only while the form is active.
  const setStep1Draft = setStep1DraftState;
  const openGate = useCallback((targetStep?: GateStep) => {
    setStep(targetStep ?? 1);
    setDownloadResult(null);
    setIsOpen(true);
  }, []);

  const closeGate = useCallback(() => {
    setIsOpen(false);
    setStep1DraftState(null);
    // Remove ?download=1 query param if present
    if (typeof window !== "undefined") {
      const url = new URL(window.location.href);
      if (url.searchParams.has("download")) {
        url.searchParams.delete("download");
        window.history.replaceState({}, "", url.pathname + url.search);
      }
    }
  }, []);

  // Pause Lenis smooth scroll while gate modal is open
  useEffect(() => {
    if (typeof window === "undefined") return;
    if (isOpen) {
      window.dispatchEvent(new Event("lenis:stop"));
    } else {
      window.dispatchEvent(new Event("lenis:start"));
    }
    return () => {
      window.dispatchEvent(new Event("lenis:start"));
    };
  }, [isOpen]);

  return (
    <GateContext.Provider
      value={{
        isOpen,
        step,
        openGate,
        closeGate,
        setStep,
        step1Draft,
        setStep1Draft,
        downloadResult,
        setDownloadResult,
      }}
    >
      <React.Suspense fallback={null}>
        <SearchParamsSync onDownloadParam={openGate} />
      </React.Suspense>
      {children}
    </GateContext.Provider>
  );
}

export function useGate() {
  const ctx = useContext(GateContext);
  if (!ctx) {
    throw new Error("useGate must be used within a GateProvider");
  }
  return ctx;
}
