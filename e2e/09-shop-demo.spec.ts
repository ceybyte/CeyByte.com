import { test, expect } from "@playwright/test";
test("sample till checks payment, shows change and clears a completed sale", async ({ page }) => {
  await page.setViewportSize({ width: 360, height: 740 });
  await page.goto("/en/features/grocery/");
  await page.getByRole("link", { name: "Try a sample checkout" }).click();
  await page.getByRole("button", { name: "+ Tea", exact: true }).click();
  await page.getByRole("button", { name: "+ Soap", exact: true }).click();
  const finish = page.getByRole("button", { name: "Finish sample sale" });
  await page.getByLabel(/Cash received/).fill("400");
  await expect(finish).toBeDisabled();
  await page.getByLabel(/Cash received/).fill("500");
  await finish.click();
  await expect(page.getByText("Change Rs. 30", { exact: true })).toBeVisible();
  await page.getByRole("button", { name: "Start over" }).click();
  await expect(page.getByText("Total Rs. 0", { exact: true })).toBeVisible();
});
