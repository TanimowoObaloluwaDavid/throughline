const puppeteer = require('puppeteer-core');
const fs = require('fs');
const path = require('path');

const chrome = 'C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe';
const base = 'http://localhost:8060/';

const routes = [
  ['welcome', ''],
  ['plan', '#/plan'],
  ['map', '#/map'],
  ['alerts', '#/alerts'],
  ['options', '#/options'],
  ['detail', '#/detail'],
  ['navigation', '#/navigate'],
  ['arrival', '#/arrival'],
  ['place', '#/place'],
  ['report', '#/report'],
  ['plus', '#/plus'],
  ['you', '#/you'],
];

(async () => {
  const browser = await puppeteer.launch({
    executablePath: chrome,
    headless: 'new',
    args: ['--no-sandbox', '--disable-gpu', '--hide-scrollbars'],
  });
  const page = await browser.newPage();
  await page.setViewport({
    width: 390,
    height: 844,
    deviceScaleFactor: 2,
    isMobile: true,
    hasTouch: true,
  });

  await page.goto(base, { waitUntil: 'networkidle0', timeout: 60000 });
  await page.evaluate(() => window.localStorage.clear());

  for (const theme of ['light', 'dark']) {
    const outDir = path.resolve(__dirname, '..', 'qa', `flutter-${theme}`);
    fs.mkdirSync(outDir, { recursive: true });
    await page.emulateMediaFeatures([
      { name: 'prefers-color-scheme', value: theme },
    ]);

    for (const [name, route] of routes) {
      await page.goto(base + route, {
        waitUntil: 'networkidle0',
        timeout: 60000,
      });
      await new Promise((resolve) => setTimeout(resolve, 2200));
      const info = await page.evaluate(() => ({
        innerWidth: window.innerWidth,
        innerHeight: window.innerHeight,
        bodyScrollWidth: document.body.scrollWidth,
        dpr: window.devicePixelRatio,
        title: document.title,
      }));
      console.log(theme, name, JSON.stringify(info));
      await page.screenshot({ path: path.join(outDir, `${name}.png`) });
    }
  }

  await browser.close();
})();
