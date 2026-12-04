// avoid-ai-design-tells render check. Paste into the rendered page (javascript_tool /
// Playwright evaluate) after load, at desktop and at 375px. Returns a JSON report.
// Covers the tells grep can't see. Numbers are leads: look at the flagged elements.
(() => {
  const vis = (el) => {
    const r = el.getBoundingClientRect();
    const cs = getComputedStyle(el);
    return r.width > 0 && r.height > 0 && cs.visibility !== "hidden" && cs.display !== "none";
  };
  const textEls = [...document.querySelectorAll("h1,h2,h3,h4,p,li,a,span,button,label,dd,dt,td")]
    .filter((el) => vis(el) && [...el.childNodes].some((n) => n.nodeType === 3 && n.textContent.trim().length > 2));
  const sel = (el) => el.tagName.toLowerCase() + (el.id ? "#" + el.id : "") +
    (el.className && typeof el.className === "string" ? "." + el.className.trim().split(/\s+/).slice(0, 2).join(".") : "");

  // Colour parsing + WCAG contrast against the nearest opaque background.
  const rgb = (s) => (s.match(/[\d.]+/g) || []).map(Number);
  const lum = ([r, g, b]) => {
    const f = (c) => ((c /= 255) <= 0.03928 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4);
    return 0.2126 * f(r) + 0.7152 * f(g) + 0.0722 * f(b);
  };
  const bgOf = (el) => {
    for (let e = el; e; e = e.parentElement) {
      const c = rgb(getComputedStyle(e).backgroundColor);
      if (c.length >= 3 && (c[3] === undefined || c[3] > 0.9)) return c;
      if (getComputedStyle(e).backgroundImage !== "none") return null; // image/gradient: unknown
    }
    return [255, 255, 255];
  };
  const contrast = (a, b) => { const [x, y] = [lum(a), lum(b)].sort((m, n) => n - m); return (x + 0.05) / (y + 0.05); };

  // 1. Centred share, body contrast, dark ground.
  let centred = 0, chars = 0, low = [];
  for (const el of textEls) {
    const cs = getComputedStyle(el), n = el.textContent.trim().length;
    chars += n;
    if (cs.textAlign === "center") centred += n;
    if (parseFloat(cs.fontSize) <= 18) {
      const bg = bgOf(el);
      if (bg) { const c = contrast(rgb(cs.color), bg); if (c < 4.5) low.push([sel(el), c.toFixed(2)]); }
    }
  }
  const bodyBg = bgOf(document.body) || [255, 255, 255];

  // 2. Type scale: distinct sizes on headings and body text, ratios between steps.
  const sizes = [...new Set(textEls.map((el) => Math.round(parseFloat(getComputedStyle(el).fontSize))))].filter((s) => s > 0).sort((a, b) => a - b);
  const ratios = sizes.slice(1).map((s, i) => +(s / sizes[i]).toFixed(2));
  // The visible H1 (skip sr-only ones: 1px boxes that exist for screen readers).
  const h1 = [...document.querySelectorAll("h1")].find((el) => vis(el) && el.getBoundingClientRect().width > 2) || null;
  const h1Words = h1 ? h1.textContent.trim().split(/\s+/).length : 0;
  const fams = [...new Set(textEls.map((el) => getComputedStyle(el).fontFamily.split(",")[0].replace(/["']/g, "").trim()))];
  const unloaded = document.fonts ? fams.filter((f) => !/^(system-ui|-apple-system|sans-serif|serif|monospace|ui-)/.test(f) && !document.fonts.check(`16px "${f}"`)) : [];

  // 3. Surfaces: radius/shadow variety, boxed elements in view, nested cards, glass.
  const all = [...document.querySelectorAll("body *")].filter(vis);
  const radii = new Set(), shadows = new Set(); let boxedInView = 0, glass = 0; const boxes = [];
  for (const el of all) {
    const cs = getComputedStyle(el);
    const r = parseFloat(cs.borderTopLeftRadius), sh = cs.boxShadow !== "none";
    if (r > 0 && r < 999) radii.add(Math.round(r));
    if (sh) shadows.add(cs.boxShadow.replace(/rgba?\([^)]*\)/g, "c"));
    if (r >= 8 && (sh || cs.borderTopWidth !== "0px") && el.getBoundingClientRect().width > 120) {
      boxes.push(el);
      const b = el.getBoundingClientRect();
      if (b.top < innerHeight && b.bottom > 0 && sh) boxedInView++;
    }
    if (cs.backdropFilter && cs.backdropFilter !== "none") glass++;
  }
  const nested = boxes.filter((b) => boxes.some((o) => o !== b && o.contains(b))).slice(0, 5).map(sel);

  // 4. Failed reveals: text-bearing elements still invisible after load.
  const hidden = textEls.filter((el) => {
    for (let e = el; e && e !== document.body; e = e.parentElement) if (parseFloat(getComputedStyle(e).opacity) < 0.05) return true;
    return false;
  }).slice(0, 8).map(sel);

  // 5. Buttons: how many look primary (filled, non-transparent background).
  const btns = [...document.querySelectorAll("a,button")].filter(vis).filter((el) => {
    const c = rgb(getComputedStyle(el).backgroundColor); return c.length >= 3 && (c[3] === undefined || c[3] > 0.5) && parseFloat(getComputedStyle(el).paddingLeft) >= 12;
  });

  const flags = [];
  const pct = chars ? Math.round((centred / chars) * 100) : 0;
  if (pct > 70) flags.push(`centred text ${pct}% (>70%)`);
  if (lum(bodyBg) < 0.05 && low.length) flags.push("dark ground with low-contrast body text");
  if (low.length) flags.push(`${low.length} small-text elements under 4.5:1`);
  if (ratios.length && Math.max(...ratios) < 1.25) flags.push("flat type scale (no step >= 1.25x)");
  if (h1Words > 6 && h1 && parseFloat(getComputedStyle(h1).fontSize) > 56) flags.push(`display-size H1 with ${h1Words} words`);
  if (unloaded.length) flags.push(`font named but not loaded: ${unloaded.join(", ")}`);
  if (boxedInView > 4) flags.push(`${boxedInView} rounded shadowed boxes in first view (>4)`);
  if (radii.size <= 1 && boxes.length > 4) flags.push("one radius on everything");
  if (nested.length) flags.push(`nested cards: ${nested.length}+`);
  if (hidden.length) flags.push(`text still at opacity 0: ${hidden.length}+ (failed reveal?)`);
  if (btns.length > 3) flags.push(`${btns.length} filled buttons/links visible (one primary per view?)`);
  if (glass > 2) flags.push(`${glass} backdrop-filter surfaces`);

  return {
    viewport: `${innerWidth}x${innerHeight}`, flags,
    detail: {
      centredPct: pct, bodyBg: bodyBg.join(","), lowContrast: low.slice(0, 8),
      fontSizes: sizes, scaleRatios: ratios, families: fams, h1Words,
      radii: [...radii].sort((a, b) => a - b), shadowKinds: shadows.size, boxedInView, nested,
      hiddenText: hidden, filledButtons: btns.length, glass,
    },
  };
})();
