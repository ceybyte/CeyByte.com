import { test, expect } from "@playwright/test";

for (const locale of ["en", "si", "ta"]) {
  test(`estimate the cost of a shop setup in ${locale}`, async ({ page }) => {
    await page.goto(`/${locale}/features/`);
    const link = page.locator('a[href$="#setup-cost"]');
    await expect(link).toHaveAttribute("href", `/${locale}/blog/pos-cost-sri-lanka/#setup-cost`);
    await link.click();
    const section = page.locator("#setup-cost");
    await expect(section).toBeVisible();
    const inputs = section.locator("input");
    const totals = section.locator("dd");
    await inputs.nth(0).fill("35,000");
    await inputs.nth(1).fill("5000");
    await inputs.nth(2).fill("1500");
    await expect(totals.first()).toContainText("58,000");
    await expect(totals.last()).toContainText("18,000");
    await inputs.nth(3).fill("200");
    await expect(totals.first()).toContainText("60,400");
    await expect(totals.last()).toContainText("20,400");
    await section.getByRole("button").click();
    await expect(totals).toHaveText(["—", "—"]);
    expect(await section.evaluate((el) => el.scrollWidth <= el.clientWidth)).toBe(true);
  });
}
