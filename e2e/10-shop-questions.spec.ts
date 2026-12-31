import { test, expect } from "@playwright/test";

test.use({ javaScriptEnabled: false });

for (const locale of ["en", "si", "ta"]) {
  test(`shop answers and guide links work without JavaScript (${locale})`, async ({ page }) => {
    await page.goto(`/${locale}/`);
    const entries = page.locator("#faq details");
    await expect(entries).toHaveCount(10);
    for (const entry of await entries.all()) {
      await entry.locator("summary").click();
      await expect(entry.locator("p")).toBeVisible();
      await expect(entry.getByRole("link")).toHaveAttribute("href", new RegExp(`^/${locale}/`));
      expect(await entry.evaluate((el) => el.scrollWidth <= el.clientWidth)).toBe(true);
    }
  });
}
