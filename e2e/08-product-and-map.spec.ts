import { expect, test } from "@playwright/test";

test("the product gallery and download dialog work together", async ({ page }) => {
  await page.goto("/en/");
  await page.getByRole("button", { name: "Daily prices" }).click();
  const image = page.locator('figure > a img[src$="28_price_board.png"]');
  await expect.poll(() => image.evaluate((img: HTMLImageElement) => img.naturalWidth)).toBeGreaterThan(0);
  await page.locator("#hero-cta").click();
  await expect(page.locator("#gate-fullName")).toBeVisible();
  await page.locator("#gate-fullName").fill("Demo Cashier");
  await page.locator("#gate-shopName").fill("Sample shop");
  await page.locator("#gate-category").click();
  await page.getByRole("option").first().click();
  await page.locator("#gate-phone").fill("771234567");
  await page.locator("form:has(#gate-fullName) button[type=submit]").click();
  await expect(page.locator("#gate-public")).toHaveAttribute("aria-checked", "false");
  await expect(page.locator("#gate-city")).toBeVisible();
});

test("a failed directory request can retry and retain a shop deep link without WebGL", async ({ page }) => {
  await page.addInitScript(() =>
    Object.defineProperty(window, "WebGLRenderingContext", { value: undefined }),
  );
  const feature = (shopName: string) => ({
    type: "Feature",
    geometry: { type: "Point", coordinates: [80.6, 7.3] },
    properties: {
      id: shopName,
      shopName,
      district: "kandy",
      city: "Kandy",
      category: "grocery",
      isSupporter: false,
      since: "December 2026",
    },
  });
  let calls = 0;
  await page.route("**/api/merchants/geo", (route) =>
    ++calls === 1
      ? route.fulfill({ status: 503 })
      : route.fulfill({
          json: { type: "FeatureCollection", features: [feature("Demo shop"), feature("Second shop")] },
        }),
  );
  await page.goto("/en/map/?q=Demo");
  await page.getByRole("button", { name: "Try again" }).click();
  await expect(page.getByText("Demo shop", { exact: true })).toBeVisible();
  await expect(page.getByText("Second shop", { exact: true })).toHaveCount(0);
  await page.locator('input[name="search"]:visible').first().fill("");
  await expect(page.getByText("Second shop", { exact: true })).toBeVisible();
});
