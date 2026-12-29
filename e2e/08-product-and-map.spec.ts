import { expect, test } from "@playwright/test";

test("the product gallery and download dialog work together", async ({ page }) => {
  await page.route("**/api/auth/get-session*", (r) =>
    r.fulfill({
      json: {
        session: { id: "s", userId: "u", expiresAt: "2030-01-01" },
        user: { id: "u", name: "Demo", emailVerified: true, email: "demo@example.com" },
      },
    }),
  );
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

test("a merchant can move the shop pin and enter exact coordinates", async ({ page }) => {
  await page.route("**/api/auth/get-session", (route) =>
    route.fulfill({
      json: {
        session: { id: "demo", userId: "demo", expiresAt: "2030-01-01" },
        user: { id: "demo", name: "Demo", email: "demo@example.com" },
      },
    }),
  );
  await page.route("**/api/me/listing", (route) =>
    route.fulfill({
      json: {
        ok: true,
        data: {
          listing: {
            shopName: "Sample shop",
            city: "Kandy",
            district: "kandy",
            lat: 7.3,
            lng: 80.6,
            phone: "",
            category: "grocery",
            locationSource: "pin",
            isPublicOnMap: true,
            status: "listed",
          },
          latestRelease: { version: "1.5.0" },
        },
      },
    }),
  );
  await page.goto("/en/dashboard/listing/");
  const latitude = page.getByLabel("Latitude", { exact: true });
  await expect(latitude).toHaveValue("7.3");
  const marker = page.locator(".maplibregl-marker");
  if (await page.evaluate(() => Boolean(document.createElement("canvas").getContext("webgl2")))) {
    await marker.scrollIntoViewIfNeeded();
    await expect(marker).toBeVisible();
    await page.locator(".maplibregl-canvas").click({ position: { x: 55, y: 65 } });
    await expect(latitude).not.toHaveValue("7.3");
  }
  await latitude.fill("7.29123");
  await latitude.blur();
  await expect(latitude).toHaveValue("7.29123");
});

test("mobile download actions do not cover fields at short and normal heights", async ({ page }) => {
  await page.setViewportSize({ width: 360, height: 760 });
  await page.route("**/api/auth/get-session*", (r) =>
    r.fulfill({
      json: {
        session: { id: "s", userId: "u", expiresAt: "2030-01-01" },
        user: { id: "u", name: "Demo", emailVerified: true, email: "demo@example.com" },
      },
    }),
  );
  await page.goto("/en/");
  await page.locator("#hero-cta").click();
  const field = page.locator("#gate-phone");
  await field.focus();
  for (const height of [760, 380, 640]) {
    await page.setViewportSize({ width: 360, height });
    await expect
      .poll(() =>
        page.locator(".gate-panel").evaluate((panel) => Math.round(panel.getBoundingClientRect().height)),
      )
      .toBe(height);
    await field.scrollIntoViewIfNeeded();
    await expect(field).toBeInViewport();
    expect(
      await field.evaluate((el) => {
        const r = el.getBoundingClientRect();
        return document.elementFromPoint(r.x + r.width / 2, r.y + r.height / 2) === el;
      }),
    ).toBeTruthy();
    const actions = page.locator(".gate-actions");
    await actions.scrollIntoViewIfNeeded();
    await expect(actions).toBeInViewport();
    expect(
      await actions.evaluate(
        (el) =>
          el.getBoundingClientRect().top >= el.previousElementSibling!.getBoundingClientRect().bottom - 1,
      ),
    ).toBeTruthy();
  }
});

test("personal use requires phone and district without collecting shop or map details", async ({ page }) => {
  await page.route("**/api/auth/get-session*", (r) =>
    r.fulfill({
      json: {
        session: { id: "s", userId: "u", expiresAt: "2030-01-01" },
        user: { id: "u", name: "Demo", emailVerified: true, email: "demo@example.com" },
      },
    }),
  );
  await page.goto("/en/");
  await page.locator("#hero-cta").click();
  await page.locator('input[name="personal"]').check();
  await expect(page.locator("#gate-shopName")).toHaveCount(0);
  await page.locator("#gate-fullName").fill("Sample User");
  const next = page.locator("form:has(#gate-fullName) button[type=submit]");
  await next.click();
  await expect(page.locator("#gate-phone")).toBeVisible();
  await page.locator("#gate-phone").fill("771234567");
  await next.click();
  await expect(page.locator("#gate-district")).toBeVisible();
  await expect(page.locator("#gate-public")).toHaveCount(0);
  await expect(page.locator('input[name="marketingConsent"]')).not.toBeChecked();
  await page.goto("/en/download/");
  await page.locator('input[name="personal"]').check();
  await expect(page.locator("#nojs-shopName")).toHaveCount(0);
  await expect(page.locator("#nojs-phone")).toHaveAttribute("required", "");
});

test("guests see sign-in before personal details and returning users can retry directly", async ({
  page,
}) => {
  await page.route("**/api/auth/get-session*", (r) =>
    r.fulfill({ body: "null", contentType: "application/json" }),
  );
  await page.goto("/en/download/");
  await expect(page.locator("#email-input")).toBeVisible();
  await expect(page.locator('input[name="phone"]')).toHaveCount(0);
  await page.route("**/api/auth/get-session*", (r) =>
    r.fulfill({
      json: {
        session: { id: "s", userId: "u", expiresAt: "2030-01-01" },
        user: { id: "u", email: "demo@example.com", name: "Demo", emailVerified: true },
      },
    }),
  );
  await page.route("**/api/me/downloads*", (r) =>
    r.fulfill({ json: { ok: true, data: { latest: { kind: "personal" }, events: [] } } }),
  );
  await page.reload();
  await expect(page.locator('main a[href="/api/download/latest"]')).toBeVisible();
  await expect(page.locator('input[name="phone"]')).toHaveCount(0);
});

test("tour preview expands, restores focus and respects reduced motion", async ({ page }) => {
  await page.emulateMedia({ reducedMotion: "reduce" });
  await page.goto("/en/");
  const trigger = page.locator('figure > a[aria-haspopup="dialog"]');
  await page.getByRole("button", { name: "Daily prices" }).click();
  await expect(trigger.locator("img")).toHaveCSS("animation-name", "none");
  await trigger.focus();
  await trigger.press("Enter");
  const dialog = page.locator("figure dialog");
  await expect(dialog).toBeVisible();
  await expect(dialog.locator("img")).toHaveAttribute("src", /28_price_board/);
  await page.keyboard.press("Escape");
  await expect(dialog).toBeHidden();
  await expect(trigger).toBeFocused();
});
