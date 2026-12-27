import releases from "../../.content/releases.json";
import { APP_VERSION_OPTIONS as previous } from "@cbpos/shared/version";
export const release = releases.find(
  (item) => item.is_latest && item.channel === "stable" && !item.is_yanked,
)!;
export const LATEST_APP_VERSION = release.version;
export const APP_VERSION_OPTIONS = [
  { value: release.version, label: "v" + release.version + " (Latest)" },
  ...previous
    .filter((item) => item.value !== release.version)
    .map((item) => ({ ...item, label: item.label.replace(" (Latest)", "") })),
];
