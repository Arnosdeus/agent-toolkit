import { test, expect } from '@playwright/test';
test('loads, submits, and captures a screenshot', async ({ page }) => {
  const errors = []; page.on('console', m => { if (m.type() === 'error') errors.push(m.text()); });
  await page.goto('/'); await expect(page.getByRole('heading', {name: 'Toolkit test'})).toBeVisible();
  await page.getByLabel('Name').fill('Codex'); await page.getByRole('button', {name: 'Continue'}).click();
  await expect(page.getByRole('status')).toHaveText('Ready'); await page.screenshot({path: 'artifacts/smoke.png', fullPage: true});
  expect(errors).toEqual([]);
});
