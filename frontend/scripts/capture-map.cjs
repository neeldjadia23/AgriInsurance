const { chromium } = require('playwright');
const path = require('path');
(async () => {

  const browser = await chromium.launch({
    headless: true
  });

  const page = await browser.newPage({
    viewport: {
      width: 1200,
      height: 800
    }
  });

const district = encodeURIComponent(process.argv[2] || "");
const crop = encodeURIComponent(process.argv[3] || "");
const farmer = encodeURIComponent(process.argv[4] || "");

const url =
  `http://localhost:3000/report-map?district=${district}&crop=${crop}&farmer=${farmer}`;

await page.goto(url, {
  waitUntil: "networkidle"
});;
await page.waitForTimeout(3000);
  const screenshotPath = path.join(
  __dirname,
  '..',
  'screenshots',
  'filtered-report.png'
);

await page.screenshot({
  path: screenshotPath,
  fullPage: true
});

  await page.screenshot({
    path: screenshotPath,
    fullPage: true
  });

  await browser.close();

})();