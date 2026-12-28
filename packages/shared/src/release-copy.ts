type Release = {
  version: string;
  download_url: string;
  exe_size: number;
  sha256: string;
  release_date: string;
  min_os?: string;
};
export const releaseFields = [
  "installer",
  "version",
  "download_url",
  "download_size",
  "sha256",
  "release_date",
  "minimum_os",
] as const;
export function releaseCopy(text: string, r: Release, guide = true) {
  const fields: Record<string, string> = {
    installer: new URL(r.download_url, "https://ceybyte.com").pathname.split("/").pop() || "CB POS installer",
    version: r.version,
    download_url: r.download_url,
    download_size: (r.exe_size / 1048576).toFixed(1) + " MiB",
    sha256: r.sha256,
    release_date: r.release_date,
    minimum_os: r.min_os || "Windows 10 or later",
  };
  const source = guide
    ? text
        .replace(
          /https:\/\/github\.com\/ceybyte\/cbpos-releases\/releases\/download\/v[\d.]+\/CBPOSSetup-[\d.]+\.exe/gi,
          "{{download_url}}",
        )
        .replace(/CBPOSSetup-\d+\.\d+\.\d+\.exe/gi, "{{installer}}")
        .replace(/ *(?:\[[A-Z]\d+\])+(?!\()/g, "")
    : text;
  return source.replace(/\{\{([a-z0-9_]+)\}\}/g, (token, key: string) =>
    Object.hasOwn(fields, key) ? (fields[key] ?? token) : token,
  );
}
