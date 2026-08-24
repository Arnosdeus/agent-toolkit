import { defineConfig } from '@playwright/test';
export default defineConfig({ testDir: './tests', webServer: { command: 'node server.mjs', port: 4173, reuseExistingServer: true }, use: { baseURL: 'http://127.0.0.1:4173', headless: true, screenshot: 'only-on-failure' } });
