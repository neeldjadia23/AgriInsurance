const { chromium } = require('playwright');
const path = require('path');
const jwt = process.argv[2];
(async () => {

  const browser = await chromium.launch({
    headless: true
  });

  const page = await browser.newPage({
    viewport: {
      width: 1400,
      height: 2000
    }
  });

  await page.addInitScript((token) => {
    localStorage.setItem(
        'agrisompo.access_token',
        token.replace('Bearer ', '')
    );
    }, jwt);
    console.log("JWT RECEIVED:");
    console.log(jwt);
 await page.goto(
  'http://localhost:3000',
  {
    waitUntil: 'networkidle'
  }
);

console.log(await page.url());

await page.reload();

await page.goto(
  'http://localhost:3000/dashboard/gis',
  {
    waitUntil: 'networkidle'
  }
);

  await page.waitForTimeout(3000);

  const screenshotPath = path.join(
    __dirname,
    '..',
    'screenshots',
    'dashboard.png'
  );

  await page.screenshot({
    path: screenshotPath,
    fullPage: true
  });

  await browser.close();

})();