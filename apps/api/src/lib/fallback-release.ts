import stable from "../../../../packages/shared/src/stable.json";
export type ReleaseInfo = {
  id: string;
  version: string;
  channel: string;
  release_date: string;
  download_url: string;
  changelog: string;
  min_version: string;
  sha256: string;
  is_latest: boolean;
  published_at: number;
};

export const FALLBACK_RELEASE: ReleaseInfo = stable;
