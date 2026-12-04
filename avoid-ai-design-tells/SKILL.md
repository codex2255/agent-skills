---
name: avoid-ai-design-tells
description: Checklist of the visual patterns (type, colour, surfaces, layout, motion, imagery) that make a website or UI read as AI-generated ("AI slop", "vibe coded"), what to do instead, and a runnable audit for Astro, Next.js/Tailwind and plain-CSS codebases. Load BEFORE designing or restyling any client site, product marketing page, demo, mock-up, proposal page or landing page, and run its audit before showing work to anyone. Triggers: building a demo or mock-up, choosing fonts or colours, designing a hero, reviewing a design, "make it look less AI", "this looks generic", "refine the design".
---

# Avoid AI design tells

BSL sells "genuinely considered design, not an AI-generated template" (client_sites/CLAUDE.md, section 1). A client who spots these tells stops believing the pitch. This skill is about **visual design** first. Copy gets a short section at the end.

What the 2026 evidence says, in three points:
- **A tell is a default left untouched.** It might be the model's default, the component kit's, or the latest anti-slop guide's. Named colours and fonts matter less than structure. In Adrian Krebs' automated scan of 1,390 Show HN pages, the commonest patterns were permanent dark mode with grey text (35%), gradients (26%), icon card grids (22%), centred heroes (21%), a pill badge above the H1 (17%), numbered steps (16%), a FAQ accordion (14%) and glassmorphism (14%). Purple was only 5%.
- **Every escape decays.** Geist replaced Inter, then became a tell. Emerald replaced indigo: models picked emerald even after being told "no green". Cream with a serif, editorial/brutalist styling, Bricolage Grotesque and hard offset shadows were each recommended as the cure within the last year, and detectors now flag each one. So never work from a "safe list", this one included. Work from the client's world.
- **One tell proves little.** Count them. 0–1 is clean, 2–3 is mild, 4+ reads as a template (Krebs' bands).

Treat every item below as **off by default**. Use one only when you can say why this client, and nobody else, needs it.

## 1. Before designing: decide, then write it down

Write these down before any layout. Put them in the client's `CLAUDE.md`, or for a product, in its design notes or the project `CLAUDE.md`:

1. **Type.** A display face and a body face, taken from the client's own world: signage, packaging, menu, van, posters, era or trade. Name why. Check that it isn't on the templated list in section 3 and isn't used by another site in `client_sites/*/src/styles/theme.css`.
2. **Colour.** One dominant colour, one accent with a job, and one neutral, each taken from their photos, materials, posters or place. Write down the hex values and a reason for each. Check that the accent isn't the fallback of the moment (emerald, teal, cyan, sage).
3. **Opening screen.** The single most characteristic thing about this business: their real photo, real product data (for an events product, today's real events near the visitor), a real number or their own words. It shouldn't be a mock-up of their product.
4. **Rhythm.** Write each section's shape in a word or two (full-bleed photo, dense list, one sentence, poster wall, form). No three sections in a row share a shape, and not every section is "heading, paragraph, grid".
5. **Surfaces.** How many surface levels exist, and what radius and shadow each one gets. Most content sits unboxed on the page.
6. **The one motion moment.** Name the single place that moves on purpose, and what it looks like under `prefers-reduced-motion`. "Nothing moves" is also a tell; it's what over-correcting leaves behind.
7. **The difference.** What does this site have that a competitor's can't copy? A mark, a face, a photo style, live data. A shared category look (for example the heavy black uppercase headline every nightlife app uses) doesn't count.

Then check it against the last three sites in `client_sites/` (house rule: never share a layout or colour system).

### Approved house styles

Some products have a look the owner has already approved. rallyp0int's public pages are an example: light warm grey, huge heavy black headlines, small uppercase nav, hairlines, with posters supplying the colour. Inside that style, the pieces the owner chose are **declared**, not tells. Don't strip them out without asking, but:
- list them in the audit report as "declared" so they're visible;
- the tells still apply to everything the house style doesn't cover;
- refine inside the style rather than replacing it. Propose changes to the style itself as multiple-choice questions, not by building them.

## 2. Where the difference comes from

Do these instead of the tells:
- **Real imagery and real data first.** Use the client's photos, their posters, their actual product screens shown straight on, and real numbers you can check. If a photo is missing, leave the gap and ask. Never generate one (house rule).
- **For product and event sites, the product is the hero.** Resident Advisor's homepage has no marketing hero at all: it's a list of real events with dates, venues, going counts and a staff-written line. Dice puts a geolocated "Trending in <city>" rail second. Partiful leads with one candid party photo, not a phone.
- **Own one asset nobody else has.** Dice made a mascot ("The Fan"), a bespoke face named after its head of music, and crowd photos shot by local photographers with "no unified style". A small team can do this too: a pin mark that behaves, one custom glyph, a consistent way of cropping hosts' posters.
- **Let hierarchy do the emphasis.** Use size, weight, position and the line break, not colour or italics.
- **Vary scale on purpose.** Put a full-bleed image next to a dense list, a single sentence next to a form. Section widths should differ.

## 3. The tells

Each line gives the tell and the audit ID that detects it (`scripts/audit.sh`).

### Type
- **Serif italic or recoloured accent word** in a headline: "Built for *you*." [T1] This is the strongest headline tell. That includes accent props that recolour chosen words in a statement.
- **Templated faces** [T2]: Instrument Serif, Fraunces, Cormorant, Playfair, Space Grotesk, Geist, Syne, Sora, Cal Sans, Inter Tight, Bricolage Grotesque, Young Serif, Plus Jakarta Sans, DM Serif, Spectral, Crimson Pro, Bodoni Moda. Also any face recommended in an "AI slop fix" guide. Inter, Roboto or a system stack used **alone**, with no display face, is the older form.
- **A flat scale**: steps under 1.25× apart, or Tailwind's stock `text-xs`…`text-7xl` scale left as is. Also a **full-sentence H1 at display size**; keep display size for one to three words. [render]
- **Crushed tracking** on display text (`tracking-tighter`, below about −0.04em) that collides at 375px. [T3]
- **Eyebrow labels**: small all-caps, letter-spaced text over every heading. [T4] Use none, or one that adds information, in sentence case.
- **Monospace as costume**: mono labels, `A · B · C` middle-dot strings, `→` on every link. [T5] Keep mono for real data or code.
- Title Case Headings. Use sentence case.
- A font named in CSS but never loaded. [render]

### Colour
- **Permanent dark mode** with grey body text under 7:1 contrast (the most common tell measured, at 35%). [render] Use dark only if the client's world is dark.
- **Purple or indigo** gradients, gradient headline text, violet buttons. [C1]
- **The post-purple fallbacks**: emerald, teal or cyan as the accent, especially on near-black. [C2]
- **Cream + terracotta** (`#F4F1EA` + `#D97757`), and cream + serif + sage, the new "tasteful default". [C3]
- **Near-black + one acid accent** (lime, vermilion, emerald on `#0B0B0B`–`#111`). [C2]
- **Default kit tokens**: shadcn/Tailwind zinc or slate, `--radius: 0.5rem`, an untouched `bg-card` card, `bg-zinc-950` with `border-white/10`. [C4]
- **Grey text on coloured or dark panels.** Tint the text toward the panel colour instead. [render]
- **A primary and accent within about 20° of hue**, which isn't a real pair. Also five saturated colours with no hierarchy.
- **Glows**: aurora, radial light behind the hero, coloured box-shadows. [S4, B3]
- **A coloured stripe on the edge of cards**, especially a different colour on each. [S5]

### Surfaces and backgrounds
- **One radius and one grey shadow on everything**, `rounded-2xl shadow-lg`. As a threshold, more than four rounded shadowed boxes in one view. [S1]
- **The ghost card**: a hairline border plus a wide soft shadow, repeated across a row. [S2]
- **Cards inside cards.** [render]
- **Hard offset shadows** (zero blur), the neobrutalist kit. [S3]
- **Glassmorphism or `backdrop-filter` used by reflex.** Use it only where layers genuinely overlap: a nav over imagery, a sheet over a map. [S6]
- **Patterned grounds**: grid-line or dot backgrounds, a radial halo or blurred orb behind the hero, repeating stripes, clip-path blobs. Also **gradient-orb placeholders** in place of a missing image. [B1–B4]

### Layout
- **A centred hero with a pill badge** above the H1 ("✨ New"). Also more than about 70% of the page's text centred. [L1, render]
- **Three identical cards with an icon tile** (an icon in a tinted rounded square above each heading). [L2]
- A bento grid as a default, with tile sizes that don't reflect real importance.
- **Decorative numbering** (01 / 02 / 03, `padStart(2, "0")`) and a 1-2-3 "how it works" section. [L3] Number only a real sequence or a real ranking. RA's ranked list is the honest version.
- **A stat strip or hero metric**: two or more big short numbers ("10k+ · 4.9★"), especially count-ups. [L4] Use one checkable number, or none before launch.
- **A FAQ accordion in the lower half** of the page (measured at 14%). [L5] Answer questions where they come up, or use a plain help page.
- **Three-tier pricing with a "Most popular" middle tier.** [L6]
- **The stock page order**: hero, logos, features, how it works, testimonials, stats, pricing, FAQ, CTA, four-column footer with a newsletter box. [L7] Order sections by what this visitor needs in order to decide.
- **The default shell**: `max-w-7xl mx-auto`, with `py-24` on every section. [L8]
- **A giant edge-to-edge wordmark in the footer** over a dark slab, with a three-column link grid above it. This is a 2025–26 Awwwards default: my own observation, not a sourced rule. Keep it only if the wordmark is the brand's own drawn asset and does something.
- **Every button styled as primary.** Use one primary per view.
- **The same section skeleton repeated**: label, big heading, paragraph, grid.
- **Design drift**: the font, radius or nav changes from page to page. Keep one token file, checked on every page.

### Editorial and brutalist costume

This is the current escape, and it is now sold as Framer kits (Brutus, Reform, Swiss "tribute" templates). Its pieces:
- hairlines between every section
- uppercase mono meta over every block
- a numbered index
- a marquee ticker
- zero radius everywhere
- a giant heavy grotesk headline in every section
- newspaper columns

**Keep two at most, each with a reason**, unless they're part of a declared house style. Editorial is earned when real content does the organising (dates, venues, rankings, bylines). It's costume when hairlines and mono labels do the organising. [E1]

### Components and motion
- **Stock effect components** [M1]: Spotlight, BackgroundBeams, Meteors, Marquee, SparklesCore, AuroraBackground, NumberTicker, BorderBeam, ShimmerButton, TextGenerateEffect, TypewriterEffect, FlipWords, InfiniteMovingCards, MagicCard, ShineBorder, RainbowButton, HoverBorderGradient, GlowingEffect, OrbitingCircles, Particles, DotPattern, GridPattern, RetroGrid. Also anything imported from `components/magicui` or `aceternity`.
- **The stock fade-up on three or more sections** (`opacity: 0, y: 20`, 0.5s, a 0.1s stagger, `whileInView`, AOS `fade-up`). [M2]
- **Word-by-word or typing text reveals**, and a blinking decorative cursor. [M3] Scroll-driven word fills count too.
- **Count-up numbers.** [M4]
- **A uniform hover lift or zoom on every card**, plus `transition: all`. Hover should reveal information. [M5]
- **Bouncy easing** (`easeOutBack`, cubic-bezier overshoot above about 1.05). [M6]
- **Animation without reduced-motion handling.** [M7]
- **A failed reveal**: content still at opacity 0 when JS is slow, blocked or not hydrating. This is a real bug, not a style. [render]
- Emoji used as icons or bullets. The Lucide five used as decoration: `Sparkles`, `Zap`, `Rocket`, `ShieldCheck`, `TrendingUp`. [M8]
- Status dots or pulsing chips that don't map to a real state. [M9]
- Fake macOS window dots. [M10]

### Imagery
- **Generated images**, 3D blobs, Corporate Memphis people, stock team photos. [house rule]
- **Placeholder avatars and boxes**: DiceBear, pravatar, ui-avatars, undraw, storyset, an `aspect-video bg-muted` box standing in for a demo. [I1]
- **Tilted or fanned phone mockups.** Use a straight-on real screen showing a real event, or a crowd photo. [I2]
- **Illustrated maps with pins** standing in for real data. Use the real map with real points, or a real list.
- "Handmade" grain, collage and hand-drawn type, the next default. Use them only if the client is genuinely like that.

### Product, app and event sites
- **Store-badge rows**: App Store + Google Play badges, or **any Play badge on an iPhone-only app**. [P1] Use one plain "Get the app" link.
- **Rating and trust lines**: "4.9 / 50K+ ratings", "Trusted by thousands", logo walls. [P2] Use one real review in a sentence, or nothing.
- **Fake testimonials**: avatar cards with names nobody can check. [P2]
- **Treating the category headline as your brand**: the giant black uppercase line Dice, Partiful and Shotgun all open with. Fine as a register, but it can't be the difference (see 1.7).
- **Countdown timers, confetti, gradient event cards.** None of the strong event sites use them. That's an observation, not a sourced rule.
- **Generator fingerprints**: lovable-tagger, v0, bolt.new, a `generator` meta tag. [F1]

### Copy (secondary)
- **Empty headlines** that fail the swap test: "Elevate your…", "X, reimagined", three-word slogans, rotating adjectives ("Delightful / Vivid / Stellar events").
- **Buzzwords**: seamless, powerful, cutting-edge, elevate, curated, crafted, effortless, journey, streamline, empower, supercharge, unlock, robust, battle-tested. [W1]
- **Aphoristic cadence**: three or more sections ending "X. No Y." / "Not a feature. A platform." / "It's not just X." [W2]
- **A heading and subtext saying the same thing**, with 40% or more of their words shared.
- **Vague buttons**: "Get started →", "Learn more". Name the action.
- **Em dashes** anywhere a visitor can read them (house rule). [W3] This covers JSX text, `title`/`metadata` strings and `aria-label`s, but not code comments.

## 4. Audit before showing anyone

### a. Grep audit

```bash
bash ~/.claude/skills/avoid-ai-design-tells/scripts/audit.sh <src-dir> [more dirs or files]
```

It runs every coded check (Tailwind class strings **and** their plain-CSS equivalents, `next/font` and CSS font imports, Framer/motion props, effect-component names, copy outside comments), then prints the hit count and the first hits for each ID, plus a summary. Grep hits are leads, not verdicts: open each one. To silence a deliberate hit, put `ai-tell-ok: <ID> <reason>` on the same line and the script skips it. Report every suppression.

### b. Render check (grep can't see these)

Open the page at desktop and at 375px, then paste `scripts/render-check.js` into the page (`javascript_tool`). If the built-in browser pane is hidden it reports a 0×0 viewport and screenshots fail. In that case use Playwright: `node scripts/make-render-run.js <base-url> <repo>/.playwright-mcp /path …` writes a runner, and `browser_run_code_unsafe` with that filename runs it. The runner checks each page at both widths, **once in the first view and once after scrolling top to bottom**, and saves a full-page screenshot. Scroll-reveal content stays blank in a full-page capture until something scrolls past it. A section still blank after scrolling is a failed reveal; one that's blank before scrolling is what crawlers, link previews and slow phones see. The check reports:
- the share of centred text and the contrast of body text;
- the type-scale ratios;
- how many distinct radius and shadow values exist, and how many boxes in the viewport have both;
- nested cards;
- elements still at opacity 0 after load, and `backdrop-filter` count.

Also:
- reload with reduced motion emulated, and once with JS slowed, to catch failed reveals;
- **squint test**: blur your eyes. Is the page's outline different from the last three sites we built, and from the category leaders?
- **swap test**: change the business name, or the competitor's (for events: Dice, Partiful, Luma). Do the hero, colours and layout still work for them? Then they're generic.

### c. Report

Give the tell count and band (0–1 clean, 2–3 mild, 4+ template). For each tell found, say whether you fixed it, kept it with a reason, or kept it because it's declared house style. State what changed. Show screenshots at desktop and 375px.

## Sources (Oct 2026)

- Adrian Krebs, "design slop" scan of Show HN pages, 2026-04-20, and its repo `design-slop-cop`; per-pattern rates are from the repo's result files.
- The `funboy322/avoid-ai-design` catalog.
- `pbakaus/impeccable` detector rules.
- `pixelslop` patterns.
- solodesign.cc, "AI design slop: the tells".
- Anthropic's `frontend-design` skill and frontend-aesthetics cookbook.
- 925studios.co and developersdigest.tech summaries.
- Live homepages of Dice, Partiful, Shotgun, Luma and RA, checked 2026-10-23.
- Design Week and It's Nice That on the Dice rebrands.

Full report with links: `references/evidence.md`. These are heuristics from studios and detectors, not a peer-reviewed study, and the defaults keep moving. Re-research once or twice a year.
