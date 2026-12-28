import { expect, test } from "bun:test";
import { releaseCopy } from "./release-copy";
test("current instructions track the signed installer while historical examples stay pinned", () => {
  const r = {
    version: "2.1.0",
    download_url: "https://example.com/CBPOSSetup-2.1.0.exe",
    exe_size: 1048576,
    sha256: "abc",
    release_date: "2027-02-01",
  };
  expect(releaseCopy("v{{version}} [A2][E4] CBPOSSetup-1.3.0.exe /SILENT {{sha256}}", r)).toBe(
    "v2.1.0 CBPOSSetup-2.1.0.exe /SILENT abc",
  );
  expect(releaseCopy("CBPOSSetup-1.3.0.exe {{installer}}", r, false)).toBe(
    "CBPOSSetup-1.3.0.exe CBPOSSetup-2.1.0.exe",
  );
});
