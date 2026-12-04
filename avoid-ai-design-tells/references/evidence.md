# Surfaces and backgrounds now betray AI design

As of late 2026, the colour of a page is no longer the clearest sign it was made by AI. The repeated structure is. Adrian Krebs ran deterministic checks over 1,390 Show HN landing pages. The commonest tells were **perma dark mode (34.7%), gradients (26.0%), the icon card grid (21.7%), a centred hero (20.9%), a pill badge above the H1 (16.5%), numbered steps (16.3%) and a bottom-of-page FAQ accordion (14.2%)**. Purple, the old signature tell, appeared on only **5.4%** ([design-slop-cop](https://github.com/AdrianKrebs/design-slop-cop)). The newest catalogs, which are mostly code detectors, add a layer the existing `avoid-ai-design-tells` skill lacks:

- **Surfaces:** the "ghost card" (a hairline border plus a wide shadow), and `rounded-2xl shadow-lg` on every box.
- **Backgrounds:** grid-line and dot-pattern backgrounds, and radial halos.
- **Colour:** cyan on dark.
- **Type:** a flat type scale and crushed tracking.
- **Hero:** a full-sentence H1 at display size, and a big-number "hero metric".
- **Motion:** content left invisible by a failed scroll reveal.
- **Defaults:** effect-library components left at their stock settings.

These matter for rallyp0int for two reasons. Most of these tells are a component-library default left untouched, so a grep pass over TSX and CSS can catch them. And the escapes recommended in "fix your AI slop" guides (cream and serif, editorial and brutalist styling, Bricolage Grotesque, hard offset shadows) have already become the next template.

The ticketing category adds its own trap. Huge heavy black uppercase headlines are the category default at Dice, Partiful and Shotgun, so they cannot be what makes rallyp0int distinctive. What separates the strong sites is real, local event data, crowd photography and a brand-owned mark or typeface. I compile-checked every regex in the closing appendix and confirmed each one fires on a synthetic positive fixture. None has been tested for precision against a real corpus, and the ones I translated from prose rule descriptions are marked as inferred.

## Measured prevalence ranks structure above colour

Krebs's method is the strongest evidence in the field because it is not opinion. He loaded each page in headless Playwright, read computed styles in the page, ran one deterministic check per pattern, and used no screenshots and no LLM judge. A manual QA pass put false positives at about **5–10%**. His blog post (2026-04-20) reports 1,590 sites: **22% "heavy" (4 or more patterns), 32% "mild" (2–3) and 46% "clean" (0–1)** ([Krebs](https://adriankrebs.ch/blog/design-slop/)). The repo's result files cover 1,390 sites posted roughly April to July 2026. Per-pattern frequencies computed from those files:

| Pattern | Share of 1,390 pages | In current skill? |
|---|---|---|
| Perma dark mode (low-contrast body text on a dark surface) | 34.7% | Loosely |
| Gradients (4 or more, or gradient hero text) | 26.0% | Yes |
| Icon card grid | 21.7% | Yes |
| Centre-aligned hero | 20.9% | Partly |
| Pill or eyebrow badge above the H1 | 16.5% | Yes |
| Numbered steps | 16.3% | Yes |
| **FAQ accordion in the lower half of the page** | **14.2%** | **No** |
| Glassmorphism | 14.0% | Yes |
| Templated display fonts | 10.4% | Partly |
| All-caps headings | 9.4% | Partly |
| Accent stripe on cards | 6.3% | Yes |
| Purple accent | 5.4% | Yes (over-weighted) |
| Coloured glows | 5.4% | Yes |
| Stat banner row | 5.0% | Yes |

Source: [design-slop-cop results](https://github.com/AdrianKrebs/design-slop-cop).

The detector thresholds are usable as written:

- **Glassmorphism:** a backdrop blur of 2px or more, a background alpha between 0.02 and 0.9, and an element 150–820px wide. Full-width sticky navs are excluded.
- **Coloured glow:** a box-shadow blur of 15px or more, with saturation above 0.3, on at least two elements.
- **Accent stripe:** a 2–10px saturated side border on a card that contains a heading.
- **Pill:** an element 16–56px tall, no more than six words, within 220px above the H1.

([design-slop-cop src/patterns](https://github.com/AdrianKrebs/design-slop-cop))

One caution: an older snapshot of the same study, cited in the avoid-ai-design catalog, gives different shares. It has the pill at 4.7% against 16.5% here, and the stat strip at 12.2% against 5.0%. The detectors were evidently retuned between runs, so treat each percentage as a ranking, not a constant ([avoid-ai-design](https://github.com/funboy322/avoid-ai-design)).

Opinion data points the same way. J. Carter Johnson mined 3,033 on-topic Reddit comments. "Screams AI" and "all looks the same" lead (6.4% and 6.1%). Next come the shadcn/Tailwind default kit (2.5%), purple (2.3%), gradients (2.0%), Framer fade-ins (1.1%) and pill buttons (0.8%). Glassmorphism (0.2%) and bento (0.1%) sit near the bottom ([vibecoded-design-tells](https://github.com/JCarterJohnson/vibecoded-design-tells)). The avoid-ai-design catalog explicitly calls glass, bento and aurora "over-blamed", and says to judge combinations rather than single hits ([avoid-ai-design](https://github.com/funboy322/avoid-ai-design)).

Three changes follow for the skill:

- **Demote purple** from lead tell to one item among many.
- **Add the FAQ accordion and perma dark mode** as first-class items.
- **Score by count.** Two existing precedents can be borrowed: Krebs's 0–1 / 2–3 / 4+ tiers, and pixelslop's clean / mild / sloppy / terminal bands at 0–1 / 2–3 / 4–6 / 7+ ([pixelslop](https://cdn.jsdelivr.net/npm/pixelslop@0.3.8/dist/skill/resources/ai-slop-patterns.md)).

## Visual tells the current checklist misses

### Type: a flat scale, crushed tracking and the next wave of "tasteful" faces

The templated-font list has grown past Instrument Serif and Fraunces:

- **Krebs's detector:** also flags **Bricolage Grotesque, Young Serif and Bodoni**. It triggers when these fonts make up 25% or more of the text, or when the heading font is one of them ([design-slop-cop](https://github.com/AdrianKrebs/design-slop-cop)).
- **Impeccable's "overused-font" rule:** adds **Plus Jakarta Sans and Roboto** ([Impeccable](https://github.com/pbakaus/impeccable)).
- **devibe_scan's "cream + serif" rule:** adds **Spectral and DM Serif** ([vibecoded-design-tells](https://github.com/JCarterJohnson/vibecoded-design-tells)).
- **Anthropic's frontend-aesthetics cookbook:** tells the model to avoid Inter, then offers Playfair, Crimson Pro, Fraunces and Space Grotesk as alternatives. It then concedes the model "still tend[s] to converge" on Space Grotesk ([Anthropic cookbook](https://github.com/anthropics/claude-cookbooks/blob/main/coding/prompting_for_frontend_aesthetics.ipynb)).

This is the loop the skill must break. 925studios recommends Bricolage for "modern warmth" ([925studios](https://www.925studios.co/blog/ai-slop-web-design-guide)), the very face Krebs already flags as templated. So any face that appears in a "fix AI slop" guide counts as on-distribution.

Beyond the choice of face, the catalogs flag type metrics that ship unchosen:

- **A flat hierarchy:** heading and body sizes less than **1.25×** apart at each step ([Impeccable](https://github.com/pbakaus/impeccable)).
- **Tailwind's stock scale** (12/14/16/18/24/30/36/48/60/72), left untouched ([Laith0003](https://github.com/Laith0003/ux-skill/wiki/How-to-detect-AI-slop-in-your-design)).
- **"Crushed" tracking:** letter-spacing tightened until the glyphs lose their shapes (`extreme-negative-tracking`).
- **The oversized H1:** a full-sentence headline at display size that fills the viewport. One or two words at that size is fine (`oversized-h1`) ([Impeccable](https://github.com/pbakaus/impeccable)).
- **The italic serif hero:** now the whole headline is set huge in italic serif, not just one accent word. signs-of-ai-design marks this as "rising" ([signs-of-ai-design](https://github.com/febbhav/signs-of-ai-design)).
- **A font declared but never loaded:** the CSS names a face that no `@font-face`, font link or `next/font` call actually loads (avoid-ai-design T7).
- **Dense tiny text:** an HN commenter described LLMs that "cram huge amounts of tiny text into every visible inch of the page", usually in a console-style mono ([HN 47864393](https://news.ycombinator.com/item?id=47864393)).

### Colour: cyan on dark, grey on colour, and emerald as the post-purple default

Impeccable's palette rule pairs "purple/violet gradients and cyan-on-dark" as the most recognisable tells ([Impeccable](https://github.com/pbakaus/impeccable)). pixelslop turns this into numbers:

- **Cyan on dark:** body RGB at or below 45, and more than two text elements with R<50, G>180 and B>200.
- **Neon accents:** more than three accent elements with saturation above 0.6.
- **Grey on colour:** neutral grey text sitting inside a coloured or dark parent.

([pixelslop](https://cdn.jsdelivr.net/npm/pixelslop@0.3.8/dist/skill/resources/ai-slop-patterns.md))

Further colour tells:

- **"One hue pretending to be two":** primary and accent tokens within about **20°** of hue (avoid-ai-design C8).
- **The default dark SaaS card:** `bg-zinc-950` with `border-white/10` hairlines (K9) ([avoid-ai-design](https://github.com/funboy322/avoid-ai-design)).
- **Bento with six different accent hues** ([solodesign](https://solodesign.cc/blog/ai-design-slop-the-tells/)).

Sailop names the specific Tailwind values that ship unchanged: `from-blue-600 to-purple-600`, `emerald-500` as "AI green", and `orange-500` as the "bolder" escape ([Sailop](https://www.sailop.com/blog/ai-slop-2026-state-of-the-ai-generated-web)). Solodesign's experience shows how stubborn the defaults are. Once indigo was banned, the model went to **emerald and ignored a written "no green" instruction twice**, and only a mechanical rule stopped it ([solodesign](https://solodesign.cc/blog/ai-design-slop-the-tells/)). The lesson for the skill is to back colour bans with a grep check, not prose alone.

The sources disagree on pure black and white. pixelslop flags rgb(0,0,0) and rgb(255,255,255) body backgrounds, while Anthropic's skill flags *tinted* near-black (#0B0B0B, #111). The coherent reading is that the tell is an unchosen background either way ([Anthropic frontend-design](https://github.com/anthropics/skills/tree/main/skills/frontend-design)).

### Surfaces and backgrounds: ghost cards, grids and halos

This is the category the current skill covers worst, and the one detectors now lean on most:

- **The ghost card:** a hairline border and a wide diffuse shadow on the same card, repeated across a row (`gpt-thin-border-wide-shadow`) ([Impeccable](https://github.com/pbakaus/impeccable)).
- **Anthropic's "SaaS-card kit":** "one border-radius on everything regardless of hierarchy, the same soft grey shadow" ([Anthropic frontend-design](https://github.com/anthropics/skills/tree/main/skills/frontend-design)).
- **Counted boxes:** pixelslop flags more than four rounded-and-shadowed boxes (radius 8–20px) on a page, and more than six cards wrapping content ([pixelslop](https://cdn.jsdelivr.net/npm/pixelslop@0.3.8/dist/skill/resources/ai-slop-patterns.md)).
- **Thick accent border on a rounded card,** where the border clashes with the corner (`border-accent-on-rounded`).
- **Hard offset shadow** (zero blur, offset 4px or more, i.e. neobrutalism). Impeccable treats it as a prompt for review, explicitly "not evidence of AI authorship" ([Impeccable](https://github.com/pbakaus/impeccable)).

Backgrounds have their own cluster:

- **Decorative grid lines:** hairline `linear-gradient` layers tiled at a fixed cell size, called "a recurring generated-UI signature" (`codex-grid-background`).
- **Radial halos and spotlight glows** behind a hero or section.
- **Repeating-gradient stripes** used as surface decoration.
- **Organic clip-path blobs:** a many-vertex `polygon()` or a curved `path()` faking a torn edge ([Impeccable](https://github.com/pbakaus/impeccable)).
- **Stock pattern components:** Magic UI's `DotPattern`, `GridPattern` and `RetroGrid` sit on avoid-ai-design's effect list ([avoid-ai-design](https://github.com/funboy322/avoid-ai-design)).
- **Decorative sparklines:** SVGs 20–120px wide and under 60px tall with one to four paths, more than two on a page ([pixelslop](https://cdn.jsdelivr.net/npm/pixelslop@0.3.8/dist/skill/resources/ai-slop-patterns.md)).

### Layout, components and imagery: the hero metric, the FAQ and the placeholder rectangle

**The hero:**

- **The hero metric:** at least two short numbers of 24px or more, such as "10K+" or "99%". Anthropic calls "a big number with a small label, supporting stats, and a gradient accent" "the default treatment" ([Anthropic frontend-design](https://github.com/anthropics/skills/tree/main/skills/frontend-design)).
- **The generic hero:** at least four of: 90% or more of viewport width, over 40% of viewport height, an H1, a paragraph, and one to three CTAs.
- **"Everything centred":** more than 70% of text blocks centre-aligned ([pixelslop](https://cdn.jsdelivr.net/npm/pixelslop@0.3.8/dist/skill/resources/ai-slop-patterns.md)).

**Components:**

- **All buttons styled primary,** and **more than two modals** on a page ([pixelslop](https://cdn.jsdelivr.net/npm/pixelslop@0.3.8/dist/skill/resources/ai-slop-patterns.md)).
- **An icon tile stacked above every feature heading,** which Impeccable calls "the universal AI feature-card template" ([Impeccable](https://github.com/pbakaus/impeccable)).
- **A new eyebrow variant:** an uppercase label with a leading dot and a thin trailing rule ([solodesign](https://solodesign.cc/blog/ai-design-slop-the-tells/)).
- **A fake terminal hero** on a product that isn't a developer tool.
- **The "Lucide five":** Sparkles for AI, Zap for fast, Shield for secure, BarChart3 for analytics, and ArrowRight on every CTA ([signs-of-ai-design](https://github.com/febbhav/signs-of-ai-design)).

**Pages and imagery:**

- **The default four-column footer** (Product / Company / Resources / Legal) with a newsletter input ([signs-of-ai-design](https://github.com/febbhav/signs-of-ai-design)).
- **A placeholder in place of a real demo:** `aspect-video bg-muted rounded-xl` standing in for a screenshot, plus DiceBear or pravatar avatars and undraw or storyset illustrations ([avoid-ai-design](https://github.com/funboy322/avoid-ai-design); [devibe_scan](https://github.com/JCarterJohnson/vibecoded-design-tells)).
- **Design drift between pages:** font, radius or footer changing from page to page as tokens get renamed. avoid-ai-design rates it P0 because a layperson notices ([avoid-ai-design](https://github.com/funboy322/avoid-ai-design)).

## Motion tells come down to stock defaults and failure states

Sailop gives the Framer recipe that reads as stock:

- opacity 0 to 1 and y 20 to 0
- a 0.5s duration with a 0.1s stagger
- `whileInView`
- a 4px hover lift

([Sailop](https://www.sailop.com/blog/ai-slop-2026-state-of-the-ai-generated-web)).

The detectors add four more:

- **Uniform image hover-zoom:** three or more images sharing one hover transform ([pixelslop](https://cdn.jsdelivr.net/npm/pixelslop@0.3.8/dist/skill/resources/ai-slop-patterns.md)).
- **Bounce easing:** a cubic-bezier y value above 1.05, `easeOutBack`, or spring bounce of 0.3 or more ([avoid-ai-design](https://github.com/funboy322/avoid-ai-design)).
- **A decorative blinking cursor** where there's no input.
- **`content-hidden-at-rest`:** a large share of text still at opacity 0 after every reveal handler has run. In other words, a scroll reveal that failed and left the page blank ([Impeccable](https://github.com/pbakaus/impeccable)).

The last one matters most in practice. It is a functional bug that looks like a design choice, and grep cannot see it. Only a render can.

The effect-library list in the current skill (spotlights, beams, meteors, marquees) should grow to cover the text-reveal and card components: `TextGenerateEffect`, `TypewriterEffect`, `FlipWords`, `InfiniteMovingCards` (the testimonial marquee), `MagicCard`, `ShineBorder`, `RainbowButton`, `HoverBorderGradient`, `GlowingEffect`, `OrbitingCircles` and `Particles` ([avoid-ai-design detect.mjs](https://github.com/funboy322/avoid-ai-design)).

Over-correction is the opposite trap. After solodesign added a reduced-motion rule, **animated declarations per build fell from 12.4 to 5.0 and the pages went static** ([solodesign](https://solodesign.cc/blog/ai-design-slop-the-tells/)). Anthropic's cookbook gives the positive rule: "one well-orchestrated page load with staggered reveals … creates more delight than scattered micro-interactions" ([Anthropic cookbook](https://github.com/anthropics/claude-cookbooks/blob/main/coding/prompting_for_frontend_aesthetics.ipynb)). So the checklist item should read "one motion moment, chosen", not "less motion".

## Strong ticketing sites win on real data, not headline type

On 2026-10-23, Dice ("WELCOME TO THE ALTERNATIVE"), Partiful ("PARTIES ARE BACK") and Shotgun ("GRAB YOUR TICKET, MAKE MEMORIES") all opened with the same giant heavy uppercase sans ([dice.fm](https://dice.fm); [partiful.com](https://partiful.com); [shotgun.live](https://www.shotgun.live/)). That register signals nightlife, but it is shared, so it cannot be rallyp0int's point of difference. Here is what each strong site does with the rest of the page.

**Dice** puts a geolocated "Trending in San Diego" rail second, writes in a voice ("Get tickets in less time than it took to read this"), and squeezes its reviews into a single sentence ending "We blush." instead of avatar cards ([dice.fm](https://dice.fm)). Its brand assets come from its own world:

- **2022 rebrand:** a mascot called "The Fan" and a bespoke typeface, "Foggy", named after the company's head of music ([Design Week](https://www.designweek.co.uk/issues/4-10-april-2022/dice-rebrand/)).
- **2020 rebrand:** crowd photography commissioned from local non-music photographers with "no unified style", and graphic patterns made by photographing a Chladni plate ([It's Nice That](https://www.itsnicethat.com/news/dice-rebrand-graphic-design-250220)).

**Resident Advisor** has no marketing hero at all. Its homepage *is* the product. With an Auckland location it showed timestamped news, a real popularity ranking from 1 to 9, and events with dates, venues and attendance counts (for example, Golden Hour at Goldie Estate with 271 going). Then come staff-written "RA Picks" blurbs ([ra.co](https://ra.co/)). This is the honest version of "01/02/03": the numbers are a ranking.

**Partiful** leads with one candid flash photo from a party, not a phone. It shows the product through real-looking invite fields ("What should we put on the playlist?" → "Charli XCX") ([partiful.com](https://partiful.com)). It also argues that deliberately unpolished host pages are "part of the signal" that a person made them ([Partiful](https://linkedin.com/company/partiful)).

The generic tells in the category are easy to see by contrast:

- **Shotgun's** App Store and Play badge row, its "4.9 / 50K+ App ratings" line, and "TRUSTED BY THOUSANDS OF ORGANIZERS" ([shotgun.live](https://www.shotgun.live/)).
- **Luma's** rotating adjective ("Delightful / Vivid / Stellar events start here"), which is weightless next to its own concrete nouns, "run clubs" and "firework shows" ([luma.com](https://luma.com/)).

None of the five sites used countdown timers, confetti or gradient event cards. No source names those as tells, so treat that as an observation, not evidence.

## The editorial and brutalist escape is now sold as a kit

The supply side shows editorial and brutalist styling turning into a template:

- **Framer's marketplace** sells it packaged: "BRUTUS", "BRUTAL/ST", "REFORM", "Brutair", and a Swiss portfolio "in tribute to" Emil Ruder ([Framer: Brutus](https://www.framer.com/marketplace/templates/brutus/); [Framer: Reform](https://marketplace.framer.com/marketplace/templates/reform); [The Brand Identity](https://the-brandidentity.com/store/product/swiss-style-portfolio-website-template-for-framer)).
- **B12** sells a "brutalist landing page" prompt recipe ([B12](https://orchestra.b12.io/prompt-gallery/brutalist-landing-page/)).
- **Neubrutalism.com** describes the 2020s version as "a repeatable UI grammar" of thick outlines, hard shadows, square corners and oversized type ([neubrutalism.com](https://neubrutalism.com/)).
- **Anthropic's current skill** lists "broadsheet" among its five slop clusters, alongside cream with terracotta, near-black with acid green, the SaaS-card kit and template chrome ([Anthropic frontend-design](https://github.com/anthropics/skills/tree/main/skills/frontend-design)).
- **Impeccable's** separate rules for hard offset shadows and for cream backgrounds ("the default 'tasteful' AI surface") show both are common enough to need detection ([Impeccable](https://github.com/pbakaus/impeccable)).

The design press has not caught up. I found no 2025–2026 essay in Eye on Design, It's Nice That or Fast Company naming editorial brutalism as the new default. The critiques that exist are polemics, such as ONEGEX's "laziness masked as ideology" ([ONEGEX](https://onegex.com/neo-brutalist-web-design-is-a-disgrace-to-its-roots/)). The longer trend is measured, though: a CHI 2021 computer-vision study found website layouts became significantly more alike after 2007 ([ACM CHI 2021](https://dl.acm.org/doi/fullHtml/10.1145/3411764.3445156)).

The useful test comes from RA. Editorial structure is earned when real content does the organising: dates, venues, rankings, bylines. It is costume when hairlines and mono labels are doing the organising instead. The costume has recognisable pieces:

- hairlines between every section
- uppercase mono meta over every block
- a numbered index
- a marquee ticker
- zero radius everywhere
- one giant grotesk headline per section

Allowing at most two, each with a reason, is a reasonable cap. That cap is my inference, not a sourced threshold. No studio method from Pentagram, Collins, Koto or similar was found to anchor it.

## Copy tells, briefly

Impeccable's "aphoristic cadence" rule fires when **three or more sections** end on "X. No Y." or "X. Just Y.", or on a manufactured contrast like "Not a feature. A platform." It also flags things dismissed as "theater", and **em-dash saturation (8 or more at roughly one per 500 characters)** ([Impeccable](https://github.com/pbakaus/impeccable)). Other sources add the negation pivot "It's not just X. It's Y." ([signs-of-ai-design](https://github.com/febbhav/signs-of-ai-design)), "built with care" ([Sailop](https://www.sailop.com/blog/ai-slop-2026-state-of-the-ai-generated-web)), and buzzwords the skill doesn't yet list: streamline, empower, supercharge, enterprise-grade, battle-tested, unlock and robust. On a visual level, one copy tell matters: a heading and its subtext sharing more than **40%** of their words, so the same claim is made twice in two sizes ([pixelslop](https://cdn.jsdelivr.net/npm/pixelslop@0.3.8/dist/skill/resources/ai-slop-patterns.md)).

## Grep finds kit defaults, a render finds the rest

Tells that are a library default left in place can be found with ripgrep over class strings, imports and CSS:

- shadcn card classes and the `--radius` token
- Magic UI and Aceternity component names
- `next/font` imports
- Framer `initial`/`whileInView` props

Tells defined by proportion need computed styles, Krebs's Playwright `getComputedStyle` pass being the reference:

- perma dark mode and contrast
- the share of text centred
- nested cards
- a flat type ratio
- `content-hidden-at-rest`

The skill should treat grep hits as leads, and use a rendered check, or at least a human look at 375px and desktop, for the proportional tells.

Running the candidate patterns against `rallyp0intOnline/web/src` (187 TSX files) exposed a gap. The site is styled with **plain CSS classes, not Tailwind utilities**, so nearly every Tailwind-shaped regex returns zero hits, which proves nothing. The checklist needs a CSS twin for each Tailwind pattern (`border-radius` plus `box-shadow` in one rule, and so on).

The run did surface real items worth a look. None has been judged as a tell yet:

- `app/layout.tsx:12` loads **Inter** (with JetBrains Mono) through `next/font`.
- `app/globals.css:901–902` paints the `.sheet .thumb` placeholder as a **pink-and-indigo radial-gradient orb** (#ff5ca8 / #6a5cff).
- `components/WordFill.tsx` is a **word-by-word scroll fill**. It is a cousin of the TextGenerateEffect reveal, though it does fall back to static text under reduced motion.
- **264 em-dash matches across 87 files.** About 49 are on non-comment TSX lines, which still breaks the house rule.

The em-dash and aphorism patterns also hit code comments. Restrict them to JSX text, or strip comments before matching.

## Conclusion

Taken together, the 2026 evidence moves the target away from tells as named colours or fonts and toward untouched defaults: whatever the model, the component library or the latest anti-slop guide hands you, used as given. That explains why every escape decays. Cream, editorial styling, Bricolage and neobrutalism were each recommended as cures within the last year, and each now has its own detector rule. A durable skill therefore needs three properties. It needs mechanical checks, because written bans fail: the model went to emerald twice after being told not to. It needs combination scoring, because single hits over-flag. And it needs a positive source of difference that can't be copied from a list: for an events product, the live local event rail, the hosts' own posters and crowd photos, and a mark that behaves, as Dice's Fan does.

What remains unknown: there is no measured data yet on post-purple defaults, no conversion data on real-data heroes against mockup heroes for event apps, and no sourced studio method for varying section rhythm. The existing skill also cites "Fountain Institute" as a source; this research could not find that article, so the citation should be dropped or replaced with Krebs's repo.

## Appendix A: new checklist items for `avoid-ai-design-tells`

Only items not already in the skill are listed. "Source" gives the evidence; "Status" says whether the item is measured, a rule from a detector, an opinion, or my inference.

| # | Section | New item (off by default) | Do instead | Status / source |
|---|---|---|---|---|
| 1 | Scoring | Count tells, band the result: 0–1 clean, 2–3 mild, 4+ template. Report the band | | Measured tiers ([Krebs](https://adriankrebs.ch/blog/design-slop/)) |
| 2 | Type | Templated faces beyond the current list: Bricolage Grotesque, Young Serif, Bodoni, Plus Jakarta Sans, Spectral, DM Serif, Crimson Pro. Any face recommended in an "AI slop fix" guide | Face from the client's own lettering or signage, or commissioned | Detector rules ([design-slop-cop](https://github.com/AdrianKrebs/design-slop-cop); [Impeccable](https://github.com/pbakaus/impeccable)) |
| 3 | Type | Flat scale (under 1.25× between steps) or Tailwind's stock 12–72 scale | A scale with deliberate jumps | Rule / opinion |
| 4 | Type | Crushed negative tracking on display text | Track per face, check at 375px | Rule; threshold inferred |
| 5 | Type | Full-sentence H1 at display size; whole-headline italic serif | Display size only for 1–3 words | Rule / "rising" |
| 6 | Type | Font named in CSS but never loaded | Every family has a loader | Rule (T7) |
| 7 | Colour | Cyan, teal or emerald as the accent on dark; emerald as the post-indigo fallback | Accent taken from posters or photos | Rule + anecdote ([solodesign](https://solodesign.cc/blog/ai-design-slop-the-tells/)) |
| 8 | Colour | Grey body text on coloured or dark panels | Tint the text toward the panel colour, check contrast | Rule |
| 9 | Colour | Primary and accent within ~20° hue | One real contrast pair | Rule (C8) |
| 10 | Colour | Perma dark mode with body text under 7:1 contrast | Dark only if the brand's world is dark; check contrast | Measured 34.7% |
| 11 | Surface | Ghost card: hairline border + wide soft shadow on a row of cards | One surface treatment chosen per level of hierarchy | Rule |
| 12 | Surface | Same radius + same grey shadow on everything; more than 4 rounded-shadow boxes per view | Radius and elevation vary with hierarchy; most content unboxed | Rule / threshold ([pixelslop](https://cdn.jsdelivr.net/npm/pixelslop@0.3.8/dist/skill/resources/ai-slop-patterns.md)) |
| 13 | Surface | Hard offset (zero-blur) shadows, the neobrutalist kit | Only if the client's print world uses it | Advisory rule |
| 14 | Background | Grid-line or dot-pattern background; radial halo or blurred orb behind the hero; repeating stripes; clip-path blobs | Plain ground or the client's real texture or photo | Rules |
| 15 | Layout | FAQ accordion in the lower half of the page | Answer the questions in context, or a plain help page | Measured 14.2% |
| 16 | Layout | Hero metric (2+ big short numbers) | One checkable number, or none pre-launch | Rule / threshold |
| 17 | Layout | More than 70% of text centred | Left-aligned reading column | Threshold |
| 18 | Layout | Every button styled primary; more than 2 modals | One primary per view | Threshold |
| 19 | Layout | Default page shell (`max-w-7xl mx-auto px-4`, `py-24` on every section) | Varied widths: a full-bleed poster wall, a dense list, a single photo | Opinion / rule |
| 20 | Layout | Four-column footer with a newsletter input | A footer sized to the real links | Catalog |
| 21 | Layout | Design drift across pages (font, radius, nav change) | One token file, checked on every page | Rule, P0 |
| 22 | Imagery | `aspect-video bg-muted` placeholder, generated-gradient thumbnails, DiceBear or pravatar avatars, undraw or storyset | Real screenshot, real poster, or leave the gap and ask | Catalog |
| 23 | Imagery | Tilted or fanned phone mockups | Straight-on real screenshot of a real event, or a crowd photo | Inference from Partiful/Dice |
| 24 | Event sites | Store-badge rows (and any Play badge on an iPhone-only app), "4.9 / 50K+" lines, "trusted by thousands" | One text "Get the app" link | Observed (Shotgun vs Dice/Partiful/Luma) |
| 25 | Event sites | Illustrated "events near you" in place of data | Geolocated rail: date, venue, host, going count, one human line | Observed (RA, Dice) |
| 26 | Event sites | Heavy black uppercase headline counted as the brand's distinctiveness | Own a mark, face or photo style the category lacks | Observed |
| 27 | Editorial | More than 2 editorial costume pieces (hairlines everywhere, mono meta, numbered index, marquee, zero radius, a giant grotesk per section) | Keep only those that organise real content | Inference; cap unsourced |
| 28 | Motion | Stock Framer fade-up (opacity 0, y 20, 0.5s, 0.1 stagger, `whileInView`) on 3+ sections | One orchestrated moment | Opinion ([Sailop](https://www.sailop.com/blog/ai-slop-2026-state-of-the-ai-generated-web)); [Anthropic cookbook](https://github.com/anthropics/claude-cookbooks/blob/main/coding/prompting_for_frontend_aesthetics.ipynb) |
| 29 | Motion | Word-by-word or typing text reveals; blinking decorative cursor | Static type, or the one moment | Rule / catalog |
| 30 | Motion | Uniform hover lift or zoom on every card or image | Hover states that reveal information | Threshold |
| 31 | Motion | Content still at opacity 0 after load (failed reveal) | Render-check with JS delayed and with reduced motion | Rule (render only) |
| 32 | Motion | Over-correction: a fully static page after a motion ban | Keep the one chosen moment | Measured anecdote (12.4 → 5.0) |
| 33 | Components | Extended effect list: TextGenerateEffect, TypewriterEffect, FlipWords, InfiniteMovingCards, MagicCard, ShineBorder, RainbowButton, HoverBorderGradient, GlowingEffect, OrbitingCircles, Particles, DotPattern, GridPattern, RetroGrid | | Catalog |
| 34 | Components | Icon tile above every feature heading; the "Lucide five" | No icon, or a drawn mark that does a job | Rule |
| 35 | Copy | Aphoristic cadence (3+ "X. No Y." endings), "It's not just X", "theater", streamline/empower/supercharge/unlock/robust/battle-tested; heading and subtext overlapping by more than 40% | | Rule / threshold |
| 36 | Audit | Run a CSS twin of every Tailwind grep on plain-CSS codebases; strip comments before copy greps; allow `avoid-ai-design-ignore: <ID>` suppressions with a reason | | Inference + [avoid-ai-design](https://github.com/funboy322/avoid-ai-design) precedent |

## Appendix B: grep patterns

All patterns are PCRE for `rg -P`, run through the `rgw` wrapper defined at the top of the block (all `*.{tsx,jsx,ts,css,scss,mdx,html}` files). **Status key:**

- **C+F:** compiled and fired on a synthetic positive fixture on 2026-10-23. Precision is untested on a real corpus.
- **INF:** my own translation of a prose rule description, so treat it as an unproven heuristic.
- No pattern has a measured false-positive rate.

Count hits per file and combine them. A single hit is not a verdict.

```bash
# Run from the site's src. Tailwind-shaped patterns return 0 on plain-CSS sites; use the CSS twins.
rgw() { rg --type-add 'web:*.{tsx,jsx,ts,css,scss,mdx,html}' -tweb "$@"; }   # zsh and bash safe

# --- Type ---
rgw -nP '\b(Inter|Geist|Geist_Mono|Space_Grotesk|Instrument_Serif|Fraunces|Bricolage_Grotesque|Young_Serif|Sora|Syne|Plus_Jakarta_Sans|DM_Serif_Display|Spectral|Roboto|Playfair_Display|Crimson_Pro|Cormorant_Garamond|Bodoni_Moda)\s*\('   # next/font slop faces  [C+F]
rgw -nP 'from\s+["'"'"']geist/font|\bGeistSans\b'                                                  # [C+F]
rgw -nP 'font-family\s*:\s*['"'"'"]?(Inter|Geist|Roboto|Bricolage|Young Serif|Plus Jakarta|Spectral|DM Serif)\b'  # [C+F]
rgw -nP 'tracking-tighter|tracking-\[-0\.0[4-9]em\]|letter-spacing:\s*-0\.0[4-9]em'                # crushed tracking; -0.04em cut-off is INF  [C+F]

# --- Kit defaults / colour ---
rgw -nP 'rounded-(lg|xl)\s+border\s+bg-card\s+text-card-foreground\s+shadow-sm'                   # untouched shadcn card  [C+F]
rgw -nP -- '--radius\s*:\s*0\.(5|625)rem'                                                          # shadcn default radius  [C+F]
rgw -nP '\bbg-(zinc|neutral|gray|slate)-9[05]0\b.*\bborder-white/(5|10)\b'                         # default dark card (same line only)  [C+F]
rgw -nP '\b(text|bg|from|to|border|ring)-(cyan|teal|emerald)-(300|400|500)\b|#(22d3ee|06b6d4|10b981|34d399|14b8a6)\b'  # cyan/emerald  [C+F]
rgw -nP '\b(bg|from|to|via|text|ring|border)-(indigo|violet|purple)-\d{3}\b'                       # indigo/violet  [C+F]
rgw -niP '#(f4f1ea|faf8f5|f5f1e8|f3eee3|fdfbf7|f7f3ec|faf6ef|fbf7f0|f4efe4)\b|\bbg-(stone|amber|orange)-(50|100)\b'  # cream  [C+F]

# --- Surfaces ---
rgw -nP '\brounded-(2xl|3xl)\b[^"'"'"'`]*\bshadow-(md|lg|xl|2xl)\b'                                 # radius+shadow on one element  [C+F]
rgw -nP '\bborder(-[\w/\[\]-]+)?\b[^"'"'"'`]*\bshadow-(xl|2xl|\[0_\d+px_\d{2,}px)'                   # ghost card; noisy, count 3+ siblings  [C+F, INF]
rgw -nP 'shadow-\[-?\d+px_-?\d+px_0(px)?_|box-shadow:\s*-?\d+px\s+-?\d+px\s+0(px)?\s'              # hard offset shadow  [C+F, INF]
rgw -nP 'shadow-\[0_0_|drop-shadow-\[0_0_|shadow-(indigo|violet|purple|cyan|emerald|blue)-\d{3}(/\d+)?|box-shadow:[^;]*\b0\s+0\s+\d{2,}px'  # coloured glow  [C+F]
# CSS twin for radius+shadow (multiline, same rule block): [C+F; 12 hits in rallyp0intOnline CSS]
rg -nUP -g '*.{css,scss}' '\{[^}]*border-radius:\s*(1[2-9]|2[0-8])px[^}]*box-shadow:(?![^;]*inset)[^}]*\}'

# --- Backgrounds ---
rgw -nP 'linear-gradient\(to_right|bg-\[size:\d+px_\d+px\]|background-size:\s*\d+px\s+\d+px|<(DotPattern|GridPattern|RetroGrid)\b'  # grid bg; background-size is noisy  [C+F, INF]
rgw -nP 'radial-gradient\(circle(\s+at\s+center)?,\s*[^,]+\s+1px,\s*transparent'                  # dot bg  [C+F, INF]
rgw -nP 'bg-\[radial-gradient|radial-gradient\([^)]*transparent'                                   # halo / spotlight / orb thumbnails  [C+F, INF]
rgw -nP '\babsolute\b[^"'"'"'`]*\brounded-full\b[^"'"'"'`]*\bblur-(2xl|3xl|\[\d{2,3}px\])|\bblur-(2xl|3xl|\[\d{2,3}px\])[^"'"'"'`]*\brounded-full'  # blurred orb div  [C+F, INF]
rgw -nP 'repeating-(linear|radial)-gradient'                                                        # stripes  [C+F]
rgw -nP 'clip-path:\s*(path\(|polygon\((?:[^,]+,){8,})'                                             # organic blob  [C+F]

# --- Effects and motion ---
rgw -nP 'components/(magicui|aceternity)|<(Spotlight|BackgroundBeams|AnimatedBeam|ShimmerButton|NumberTicker|BorderBeam|Meteors|Marquee|SparklesCore|LampContainer|AuroraBackground|Particles|OrbitingCircles|TextGenerateEffect|TypewriterEffect|FlipWords|HeroHighlight|WavyBackground|InfiniteMovingCards|MagicCard|NeonGradientCard|ShineBorder|AnimatedGradientText|RainbowButton|HoverBorderGradient|MovingBorder|GlowingEffect)\b'  # [C+F]
rgw -nP 'initial=\{\{\s*opacity\s*:\s*0\s*,\s*y\s*:\s*\d+|whileInView=|viewport=\{\{\s*once:\s*true|data-aos=["'"'"']fade-up|@keyframes\s+(fade-?in-?up|fadeUp|slide-?up)'  # stock fade-up; flag at 3+ per page  [C+F]
rgw -nP 'delay:\s*(i|index|idx)\s*\*\s*0?\.\d+|staggerChildren'                                    # index stagger  [C+F]
rgw -nP '\.split\(["'"'"'] ["'"'"']\)\.map\('                                                       # word-by-word reveal; confirm motion import  [C+F, INF]
rgw -nP 'hover:-translate-y-(0\.5|1|2)\b|hover:scale-1\d{2}\b|group-hover:scale-1\d{2}\b|whileHover=\{\{\s*(scale|y)'  # [C+F]
rgw -nP 'easeOutBack|easeInOutBack|animate-bounce|bounce\s*:\s*0?\.[3-9]|cubic-bezier\(\s*[\d.]+\s*,\s*(1\.(0[6-9]|[1-9])|[2-9]|-0\.(0[6-9]|[1-9]))'  # bounce; checks 2nd arg only  [C+F, INF]
rgw -nP '\btransition-all\b|transition:\s*all\b'                                                    # soft signal  [C+F]
rgw -nP '\bNumberTicker\b|\bCountUp\b|react-countup|useCountUp'                                     # count-up  [C+F]
rgw -nP 'animate-(ping|pulse)\b'                                                                     # pulsing status dot; check it maps to real state  [C+F]
rgw -nP 'animate-(blink|caret)|@keyframes\s+(blink|caret)'                                           # decorative cursor  [C+F, INF]
rgw -nP 'animate-(marquee|scroll|ticker)|@keyframes\s+(marquee|ticker|scroll-x)'                   # marquee  [C+F, INF]
# Reduced motion: files that animate but never mention it (file-level diff) [ran; 0 gaps in rallyp0intOnline; file-level only, INF]
comm -23 <(rgw -lP 'framer-motion|motion/react|@keyframes|gsap' | sort) <(rgw -lP 'prefers-reduced-motion|useReducedMotion|reducedMotion=|matchMedia\(.*reduce' | sort)

# --- Icons, layout, components ---
rgw -nP 'import\s*\{[^}]*\b(Sparkles|Zap|Rocket|ShieldCheck|BarChart3|TrendingUp|CheckCircle2)\b[^}]*\}\s*from\s*["'"'"']lucide-react["'"'"']'  # Lucide five  [C+F]
rgw -nP '\b(h|size)-(10|12)\b[^"'"'"'`]*\brounded-(lg|xl|2xl)\b[^"'"'"'`]*\bbg-\w+-(50|100|500/10)\b'  # icon tile  [C+F, INF]
rgw -nP 'grid-cols-1\s+(sm:grid-cols-2\s+)?(md|lg):grid-cols-3'                                    # 3-up grid  [C+F]
rgw -nP 'max-w-7xl\s+mx-auto|container\s+mx-auto'                                                   # default shell  [C+F]
rgw -nP '@/components/ui/accordion|<details\b|>\s*(FAQ|FAQs|Frequently [Aa]sked [Qq]uestions)\s*<'  # FAQ; check position (lower half)  [C+F]
rgw -nP 'Most [Pp]opular|>\s*Recommended\s*<'                                                       # pricing middle tier  [C+F]
rgw -nP '>\s*\d[\d.,]*\s*(\+|%|★|[KMB]\+?)\s*<'                                                    # hero metric / stat strip; flag at 3+  [C+F]
rgw -nP '\buppercase\b[^"'"'"'`]*\btracking-(wide|wider|widest|\[0\.\d+em\])|\btracking-(wide|wider|widest|\[0\.\d+em\])[^"'"'"'`]*\buppercase\b'  # eyebrow  [C+F]
rgw -nP '\bfont-mono\b[^"'"'"'`]*\buppercase\b|\buppercase\b[^"'"'"'`]*\bfont-mono\b'               # mono meta costume  [C+F, INF]
rgw -nP '\bborder-(t|b|y)\b[^"'"'"'`]*\bborder-(black|foreground|neutral-\d00|current)\b'          # hairline rules; count per page  [C+F, INF]
rgw -cP '\brounded-none\b'                                                                           # zero-radius costume; count  [C+F, INF]

# --- Imagery / event-site / fingerprints ---
rgw -nP 'aspect-video[^"'"'"'`]*bg-muted|dicebear|pravatar|boring-avatars|ui-avatars|randomuser\.me|placehold\.co|picsum\.photos|undraw|storyset'  # [C+F]
rgw -nP '[Gg]oogle[ -]?[Pp]lay|play\.google\.com|app-store-badge|Download_on_the_App_Store'         # store badges (Play is wrong for iPhone-only)  [C+F, INF]
rgw -nP 'rotate-(3|6|12)\b[^"'"'"'`]*\b(phone|device|mockup)|\b(phone|device|mockup)\w*[^"'"'"'`]*\b-?rotate-(3|6|12)\b'  # tilted mockup  [C+F, INF]
rgw -nP 'lovable-tagger|lovable\.dev|gpt-?engineer|v0\.(dev|app)|bolt\.new|name=["'"'"']generator["'"'"']'  # generator fingerprint  [C+F]
rgw -niP '#(ff5f57|febc2e|ffbd2e|28c840|27c93f)\b'                                                  # mac window dots  [C+F]
rgw -nP 'className="[^"]{200,}"'                                                                    # class sprawl  [compiled; no fixture]

# --- Copy (secondary); strip comments first or expect noise ---
rg -nP -g '*.{tsx,mdx}' '\.\s+(No|Just|Not)\s+[a-z][^.<"]{0,30}\.' | rg -v ':\s*(//|\*|/\*|\{/\*)'  # aphoristic cadence; flag at 3+  [C+F, INF]
rg -niP -g '*.{tsx,mdx}' '\b(streamline|empower|supercharge|enterprise-grade|next-generation|battle-tested|unlock|robust)\w*'  # [C+F]
```

One more pattern is in the skill's existing audit, but its scope should change: the em-dash grep should exclude comment lines, as in the aphorism line above. On rallyp0intOnline it returns 264 raw hits, about 49 of them on non-comment TSX lines.
