// Builds a Playwright runner for the render check across pages and two widths.
// Usage: node make-render-run.js <base-url> <out-dir> /path1 /path2 ...
// Then call the Playwright MCP tool browser_run_code_unsafe with filename=<out-dir>/render-run.js
// (out-dir must sit under an allowed Playwright root, e.g. <repo>/.playwright-mcp).
// It scrolls each page top to bottom first (scroll reveals), then screenshots full-page and runs render-check.js.
const fs = require("fs"), path = require("path");
const [base, out, ...paths] = process.argv.slice(2);
if (!base || !out || !paths.length) { console.error("usage: node make-render-run.js <base-url> <out-dir> /p ..."); process.exit(2); }
fs.mkdirSync(path.join(out, "shots"), { recursive: true });
const SRC = fs.readFileSync(path.join(__dirname, "render-check.js"), "utf8");
const code = `async (page) => {
  const SRC = ${JSON.stringify(SRC)}; const BASE = ${JSON.stringify(base.replace(/\/$/, ""))};
  const PATHS = ${JSON.stringify(paths)}; const OUT = ${JSON.stringify(path.resolve(out, "shots"))}; const res = {};
  for (const [w, h] of [[1440, 900], [375, 812]]) {
    await page.setViewportSize({ width: w, height: h });
    for (const p of PATHS) {
      await page.goto(BASE + p, { waitUntil: "networkidle", timeout: 45000 }).catch(() => {});
      await page.waitForTimeout(1500);
      const first = await page.evaluate(SRC).catch((e) => ({ flags: [String(e)] }));
      const H = await page.evaluate(() => document.body.scrollHeight);
      for (let y = 0; y < H; y += 400) { await page.mouse.wheel(0, 400); await page.waitForTimeout(120); }
      await page.waitForTimeout(1200);
      const name = (p === "/" ? "home" : p.slice(1).split("/").join("_")) + "-" + w;
      await page.screenshot({ path: OUT + "/" + name + ".jpg", fullPage: true, type: "jpeg", quality: 50 }).catch(() => null);
      const r = await page.evaluate(SRC).catch((e) => ({ flags: [String(e)], detail: {} }));
      res[name] = { firstView: first.flags, afterScroll: r.flags, detail: r.detail };
    }
  }
  return JSON.stringify(res);
}`;
fs.writeFileSync(path.join(out, "render-run.js"), code);
console.log("wrote", path.join(out, "render-run.js"));
