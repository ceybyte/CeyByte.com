"use client";

import type { Map as GeoMap, Marker } from "maplibre-gl";
import "maplibre-gl/dist/maplibre-gl.css";
import React, { useRef, useState, useCallback, useEffect } from "react";
import { useTranslations } from "next-intl";
import { Locate, AlertCircle } from "lucide-react";
import { SRI_LANKA_BOUNDS } from "@cbpos/shared/enums";
import type { LocationSource } from "@cbpos/shared/enums";
import { Button } from "@/components/ui/button";

export const DISTRICT_CENTROIDS: Record<string, { lat: number; lng: number }> = {
  ampara: { lat: 7.28, lng: 81.67 },
  anuradhapura: { lat: 8.31, lng: 80.4 },
  badulla: { lat: 6.99, lng: 81.05 },
  batticaloa: { lat: 7.71, lng: 81.7 },
  colombo: { lat: 6.9271, lng: 79.8612 },
  galle: { lat: 6.0535, lng: 80.221 },
  gampaha: { lat: 7.09, lng: 79.99 },
  hambantota: { lat: 6.12, lng: 81.12 },
  jaffna: { lat: 9.66, lng: 80.02 },
  kalutara: { lat: 6.58, lng: 79.96 },
  kandy: { lat: 7.2906, lng: 80.6337 },
  kegalle: { lat: 7.25, lng: 80.34 },
  kilinochchi: { lat: 9.38, lng: 80.4 },
  kurunegala: { lat: 7.48, lng: 80.36 },
  mannar: { lat: 8.98, lng: 79.9 },
  matale: { lat: 7.47, lng: 80.62 },
  matara: { lat: 5.95, lng: 80.53 },
  monaragala: { lat: 6.87, lng: 81.35 },
  mullaitivu: { lat: 9.26, lng: 80.81 },
  "nuwara-eliya": { lat: 6.97, lng: 80.78 },
  polonnaruwa: { lat: 7.94, lng: 81.0 },
  puttalam: { lat: 8.03, lng: 79.82 },
  ratnapura: { lat: 6.68, lng: 80.4 },
  trincomalee: { lat: 8.58, lng: 81.23 },
  vavuniya: { lat: 8.75, lng: 80.5 },
};

interface MiniMapProps {
  lat: number;
  lng: number;
  onChange: (coords: { lat: number; lng: number; source: LocationSource }) => void;
  error?: string;
}

export function MiniMap({ lat, lng, onChange, error }: MiniMapProps) {
  const t = useTranslations("gate");
  const containerRef = useRef<HTMLDivElement>(null);
  const [detectStatus, setDetectStatus] = useState<"idle" | "loading" | "denied" | "approx">("idle");

  const { minLat, maxLat, minLng, maxLng } = SRI_LANKA_BOUNDS;

  const active = useRef<{ map: GeoMap; marker: Marker } | null>(null);
  const current = useRef({ lat, lng, onChange });
  const [failed, setFailed] = useState(false);
  useEffect(() => {
    current.current = { lat, lng, onChange };
    if (!active.current) return;
    const { marker, map } = active.current;
    marker.setLngLat([lng, lat]);
    if (!map.getBounds().contains([lng, lat])) map.jumpTo({ center: [lng, lat] });
  }, [lat, lng, onChange]);

  useEffect(() => {
    let cancelled = false;
    async function start() {
      const [lib, { buildBasemapStyle }] = await Promise.all([import("maplibre-gl"), import("../map/style")]);
      if (cancelled || !containerRef.current) return;
      const point: [number, number] = [current.current.lng, current.current.lat];
      lib.setWorkerUrl(window.location.origin + "/maplibre-gl-worker.js");
      const map = new lib.Map({
        container: containerRef.current,
        style: buildBasemapStyle("light", ""),
        center: point,
        zoom: 9,
        maxZoom: 17,
        minZoom: 5,
        renderWorldCopies: false,
        dragRotate: false,
        scrollZoom: false,
      });
      const marker = new lib.Marker({ draggable: true }).setLngLat(point).addTo(map);
      active.current = { map, marker };
      map.addControl(new lib.NavigationControl({ showCompass: false }));
      const place = ({ lat, lng }: { lat: number; lng: number }) => {
        if (lat < minLat || lat > maxLat || lng < minLng || lng > maxLng) {
          marker.setLngLat([current.current.lng, current.current.lat]);
          setDetectStatus("approx");
          return;
        }
        setDetectStatus("idle");
        current.current.onChange({ lat: +lat.toFixed(6), lng: +lng.toFixed(6), source: "pin" });
      };
      map.on("click", (e) => place(e.lngLat));
      marker.on("dragend", () => place(marker.getLngLat()));
      map.on("error", (e) => {
        if (!cancelled && "sourceId" in e && e.sourceId === "districts") setFailed(true);
      });
    }
    start().catch(() => {
      if (!cancelled) setFailed(true);
    });
    return () => {
      cancelled = true;
      active.current?.map.remove();
      active.current = null;
    };
  }, [minLat, maxLat, minLng, maxLng]);

  const handleDetectLocation = useCallback(() => {
    if (!navigator.geolocation) {
      setDetectStatus("denied");
      return;
    }

    setDetectStatus("loading");
    navigator.geolocation.getCurrentPosition(
      (pos) => {
        const uLat = pos.coords.latitude;
        const uLng = pos.coords.longitude;

        if (uLat >= minLat && uLat <= maxLat && uLng >= minLng && uLng <= maxLng) {
          onChange({
            lat: Number(uLat.toFixed(5)),
            lng: Number(uLng.toFixed(5)),
            source: "gps",
          });
          setDetectStatus("idle");
        } else {
          setDetectStatus("approx");
        }
      },
      () => {
        setDetectStatus("denied");
      },
      { enableHighAccuracy: true, timeout: 10000, maximumAge: 60000 },
    );
  }, [minLat, maxLat, minLng, maxLng, onChange]);

  return (
    <div className="flex flex-col gap-2">
      {/* Detect location secondary button */}
      <div className="flex flex-wrap items-center justify-between gap-2">
        <span className="text-text-muted text-xs">{t("pin.help")}</span>
        <Button
          type="button"
          variant="secondary"
          size="sm"
          className="text-xs"
          onClick={handleDetectLocation}
          loading={detectStatus === "loading"}
        >
          <Locate className="size-3.5" />
          <span>{t("detect.cta")}</span>
        </Button>
      </div>

      {/* Geolocation feedback note */}
      {detectStatus === "denied" && (
        <div className="border-warning/30 bg-surface-elevated flex items-start gap-2 rounded-sm border p-2 text-xs">
          <AlertCircle className="text-warning mt-0.5 size-4 shrink-0" />
          <span className="text-text-muted">{t("detect.denied")}</span>
        </div>
      )}

      {detectStatus === "approx" && (
        <div className="border-warning/30 bg-surface-elevated flex items-start gap-2 rounded-sm border p-2 text-xs">
          <AlertCircle className="text-warning mt-0.5 size-4 shrink-0" />
          <span className="text-text-muted">{t("detect.approx")}</span>
        </div>
      )}

      <div
        ref={containerRef}
        hidden={failed}
        aria-label={t("pin.help")}
        className="border-hairline h-72 w-full overflow-hidden rounded-md border"
      />
      {failed && (
        <p role="status" className="text-sm">
          {t("pin.unavailable")}
        </p>
      )}
      <div className="grid grid-cols-2 gap-3">
        {(["lat", "lng"] as const).map((axis) => {
          const value = axis === "lat" ? lat : lng;
          return (
            <label key={axis} className="text-text-muted min-w-0 text-xs">
              {t("pin." + axis)}
              <input
                onKeyDown={(event) => {
                  if (event.key === "Enter") {
                    event.preventDefault();
                    event.currentTarget.blur();
                  }
                }}
                key={value}
                type="number"
                inputMode="decimal"
                required
                step="any"
                min={axis === "lat" ? minLat : minLng}
                max={axis === "lat" ? maxLat : maxLng}
                defaultValue={value}
                className="border-hairline bg-canvas text-text mt-1 h-11 w-full rounded border px-2 text-base"
                onBlur={(e) => {
                  if (e.target.validity.valid && e.target.valueAsNumber !== value)
                    onChange({ lat, lng, [axis]: e.target.valueAsNumber, source: "pin" });
                }}
              />
            </label>
          );
        })}
      </div>

      {error && <span className="text-error text-xs">{error}</span>}
    </div>
  );
}
