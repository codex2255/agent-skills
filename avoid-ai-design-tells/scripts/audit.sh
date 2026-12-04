#!/usr/bin/env bash
# avoid-ai-design-tells: grep audit. Usage: audit.sh <dir-or-file> [...]
# Prints, per tell ID, the hit count and the first hits. Hits are leads, not verdicts.
# Silence a deliberate hit with `ai-tell-ok: <ID> <reason>` on the same line.
# Env: AUDIT_SHOW=<n> hits shown per check (default 4).
set -u

# Resolve ripgrep: a real binary, else Claude Code's bundled one (rg is a shell function there).
if command -v rg >/dev/null 2>&1 && [ "$(type -t rg)" = file ]; then
  RG() { command rg "$@"; }
else
  CC="${CLAUDE_CODE_EXECPATH:-$HOME/.local/bin/claude}"
  [ -x "$CC" ] || { echo "ripgrep not found" >&2; exit 2; }
  RG() { (exec -a rg "$CC" "$@"); }
fi

[ $# -ge 1 ] || { echo "usage: audit.sh <dir-or-file> [...]" >&2; exit 2; }
TARGETS=("$@")
SHOW="${AUDIT_SHOW:-4}"
COMMON=(--no-heading -n -P -g '!node_modules' -g '!.next' -g '!dist' -g '!build' -g '!*.min.*' -g '!*.map'
        -g '*.{tsx,jsx,ts,js,astro,vue,svelte,html,css,scss,mdx,md}')
TOTAL_IDS=0
SUMMARY=""

# Strip comment-only lines (//, *, /*, {/*) from rg output "file:line:text".
strip_comments() { RG -v -P '^[^:]+:\d+:\s*(//|\*|/\*|\{/\*|<!--)' || true; }

report() { # id label hits
  local id="$1" label="$2" hits="$3" n
  hits="$(printf '%s\n' "$hits" | RG -v -P "ai-tell-ok:\s*$id\b" | sed '/^$/d' || true)"
  n=$(printf '%s\n' "$hits" | sed '/^$/d' | wc -l | tr -d ' ')
  if [ "$n" -gt 0 ]; then
    TOTAL_IDS=$((TOTAL_IDS + 1))
    SUMMARY+="$(printf '%-4s %4s  %s' "$id" "$n" "$label")"$'\n'
    printf '\n[%s] %s: %s hit(s)\n' "$id" "$label" "$n"
    printf '%s\n' "$hits" | head -n "$SHOW" | cut -c1-220 | sed 's/^/    /'
  fi
}

chk()  { local id="$1" label="$2"; shift 2; report "$id" "$label" "$(RG "${COMMON[@]}" "$@" -- "${TARGETS[@]}" 2>/dev/null)"; }
chkt() { local id="$1" label="$2"; shift 2; report "$id" "$label" "$(RG "${COMMON[@]}" "$@" -- "${TARGETS[@]}" 2>/dev/null | strip_comments)"; }
chkcss() { local id="$1" label="$2" pat="$3"; report "$id" "$label" "$(RG --no-heading -n -U -P -g '!node_modules' -g '!.next' -g '*.{css,scss}' "$pat" -- "${TARGETS[@]}" 2>/dev/null | RG -P '^[^:]+:\d+:[^{]*\{' || true)"; }  # one line per rule: its selector

echo "== avoid-ai-design-tells audit: ${TARGETS[*]}"

# --- Type ---
chkt T1 "accent word: italic/serif or recoloured words in headings" '<h[1-3][^>]*>[^<]*<(em|i|span[^>]*(accent|italic|serif|text-(?!inherit)))|\baccent=\{\[|className="[^"]*\b(italic|font-serif)\b[^"]*"[^>]*>[^<]{1,30}</(span|em)>'
chk  T2 "templated face (next/font, CSS, Google Fonts URL)" '\b(Inter|Inter_Tight|Geist|Geist_Mono|Space_Grotesk|Instrument_Serif|Fraunces|Bricolage_Grotesque|Young_Serif|Sora|Syne|Plus_Jakarta_Sans|DM_Serif_Display|Spectral|Roboto|Playfair_Display|Crimson_Pro|Cormorant_Garamond|Bodoni_Moda|Cal_Sans)\s*\(|from\s+["'"'"']geist/font|font-family\s*:\s*['"'"'"]?(Inter|Geist|Roboto|Space Grotesk|Instrument Serif|Fraunces|Bricolage|Young Serif|Plus Jakarta|Spectral|DM Serif|Playfair|Cormorant|Syne|Sora)\b|fonts\.googleapis\.com/css2?\?family=(Inter|Geist|Space\+Grotesk|Instrument\+Serif|Fraunces|Bricolage|Playfair|Cormorant|Syne|Sora|Plus\+Jakarta)'
chk  T3 "crushed tracking on display type" 'tracking-tighter|tracking-\[-0\.0[4-9]em\]|letter-spacing:\s*-0\.(0[4-9]|[1-9])em'
chk  T4 "eyebrow: uppercase + wide tracking (Tailwind)" '\buppercase\b[^"'"'"'`]*\btracking-(wide|wider|widest|\[0\.\d+em\])|\btracking-(wide|wider|widest|\[0\.\d+em\])[^"'"'"'`]*\buppercase\b'
chkcss T4 "eyebrow: uppercase + letter-spacing in one CSS rule" '\{[^}]*text-transform:\s*uppercase[^}]*letter-spacing:\s*0?\.\d+em[^}]*\}|\{[^}]*letter-spacing:\s*0?\.\d+em[^}]*text-transform:\s*uppercase[^}]*\}'
chkt T5 "mono/arrow costume: arrow glyphs, middle-dot strings, mono+uppercase" '→|&rarr;|\\u2192|[^\s{]\s·\s[^\s}]|\bfont-mono\b[^"'"'"'`]*\buppercase\b|\buppercase\b[^"'"'"'`]*\bfont-mono\b'

# --- Colour ---
chk  C1 "indigo/violet/purple, gradient text" '\b(bg|from|to|via|text|ring|border)-(indigo|violet|purple)-\d{3}\b|#(6366f1|4f46e5|7c3aed|8b5cf6|a855f7|6a5cff)\b|bg-clip-text\s+text-transparent|background-clip:\s*text'
chk  C2 "cyan/teal/emerald accent, acid on near-black" '\b(text|bg|from|to|border|ring)-(cyan|teal|emerald|lime)-(300|400|500)\b|#(22d3ee|06b6d4|10b981|34d399|14b8a6|a3e635|b4ff39|c6ff00)\b'
chk  C3 "cream / terracotta ground" '#(f4f1ea|faf8f5|f5f1e8|f3eee3|fdfbf7|f7f3ec|faf6ef|fbf7f0|f4efe4|d97757|c96442)\b|\bbg-(stone|amber|orange)-(50|100)\b'
chk  C4 "untouched kit tokens (shadcn card, default radius, zinc-950 card)" 'rounded-(lg|xl)\s+border\s+bg-card\s+text-card-foreground\s+shadow-sm|--radius\s*:\s*0\.(5|625)rem|\bbg-(zinc|neutral|gray|slate)-9[05]0\b.*\bborder-white/(5|10)\b'

# --- Surfaces / backgrounds ---
chk  S1 "radius + big shadow on one element (Tailwind)" '\brounded-(2xl|3xl)\b[^"'"'"'`]*\bshadow-(md|lg|xl|2xl)\b|\bshadow-(md|lg|xl|2xl)\b[^"'"'"'`]*\brounded-(2xl|3xl)\b'
chkcss S1 "radius 12-28px + box-shadow in one CSS rule" '\{[^}]*border-radius:\s*(1[2-9]|2[0-8])px[^}]*box-shadow:(?![^;]*inset)(?![^;]*\bnone\b)[^}]*\}'
chk  S3 "hard offset shadow (neobrutalist)" 'shadow-\[-?\d+px_-?\d+px_0(px)?_|box-shadow:\s*-?[1-9]\d*px\s+-?[1-9]\d*px\s+0(px)?\s'
chk  S4 "coloured glow" 'shadow-\[0_0_|drop-shadow-\[0_0_|shadow-(indigo|violet|purple|cyan|emerald|blue)-\d{3}(/\d+)?|box-shadow:[^;]*\b0\s+0\s+\d{2,}px\s+(#|rgba?\((?!0,\s*0,\s*0))'
chk  S5 "coloured edge stripe on cards" '\bborder-(l|t)-(2|4|8)\b[^"'"'"'`]*\bborder-(?!white|black|gray|neutral|zinc|slate|stone|transparent)\w+-\d{3}|border-left:\s*[3-8]px\s+solid\s+(#|var\()'
chk  S6 "backdrop blur / glass" '\bbackdrop-blur(-\w+)?\b|backdrop-filter:\s*(?!none)'
chk  B1 "grid/dot pattern ground" 'linear-gradient\(to_right|bg-\[size:\d+px_\d+px\]|<(DotPattern|GridPattern|RetroGrid)\b|radial-gradient\(circle(\s+at\s+center)?,\s*[^,]+\s+1px,\s*transparent'
chk  B2 "stripes / clip-path blobs" 'repeating-(linear|radial)-gradient|clip-path:\s*(path\(|polygon\((?:[^,]+,){8,})'
chk  B3 "radial halo / orb (incl. gradient-orb placeholders)" 'bg-\[radial-gradient|radial-gradient\([^;]*(#[0-9a-f]{6}|rgba?\([^)]*\))[^;]*(transparent|#[0-9a-f]{6})'
chk  B4 "blurred orb div" '\babsolute\b[^"'"'"'`]*\brounded-full\b[^"'"'"'`]*\bblur-(2xl|3xl|\[\d{2,3}px\])|filter:\s*blur\((4\d|[5-9]\d|\d{3})px\)'

# --- Layout ---
chkt L1 "pill badge above hero / sparkle 'New'" '✨|>\s*New\s*<|rounded-full[^"'"'"'`]*\b(px-3|px-4)\b[^"'"'"'`]*\b(text-xs|text-sm)\b[^>]*>[^<]{1,40}</'
chk  L2 "icon tile / 3-up grid" '\b(h|size)-(10|12)\b[^"'"'"'`]*\brounded-(lg|xl|2xl)\b[^"'"'"'`]*\bbg-\w+-(50|100|500/10)\b|grid-cols-1\s+(sm:grid-cols-2\s+)?(md|lg):grid-cols-3|grid-template-columns:\s*repeat\(3,\s*(minmax\([^)]*\)|1fr)\)'
chkt L3 "decorative 01/02 numbering" 'padStart\(2,\s*["'"'"']0["'"'"']\)|>\s*0[1-9]\s*<|["'"'"'`]0[1-9]\s*(—|-|\.|/)'
chkt L4 "stat strip / hero metric / count-up" '>\s*\d[\d.,]*\s*(\+|%|★|[KMBk]\+?)\s*<|data-count|\b(BigStats|StatStrip|NumberTicker|CountUp)\b|react-countup|useCountUp'
chkt L5 "FAQ accordion" '@/components/ui/accordion|<details\b|>\s*(FAQ|FAQs|Frequently [Aa]sked [Qq]uestions)\s*<'
chkt L6 "pricing 'Most popular' middle tier" 'Most [Pp]opular|>\s*Recommended\s*<|Best [Vv]alue'
chk  L7 "newsletter box in footer" '<footer[\s\S]{0,2000}type=["'"'"']email|[Nn]ewsletter'
chk  L8 "default page shell" 'max-w-7xl\s+mx-auto|container\s+mx-auto|\bpy-24\b'

# --- Editorial costume ---
chk  E1 "editorial costume: hairline rules, zero radius, marquee/ticker" '\bborder-(t|b|y)\b[^"'"'"'`]*\bborder-(black|foreground|neutral-\d00|current)\b|\brounded-none\b|animate-(marquee|ticker)|@keyframes\s+(marquee|ticker|scroll-x)|<(Marquee|Ticker)\b'

# --- Motion / components ---
chk  M1 "stock effect components" 'components/(magicui|aceternity|ui/(spotlight|meteors|sparkles|aurora|beams))|<(Spotlight|BackgroundBeams|AnimatedBeam|ShimmerButton|NumberTicker|BorderBeam|Meteors|SparklesCore|LampContainer|AuroraBackground|Particles|OrbitingCircles|TextGenerateEffect|TypewriterEffect|FlipWords|HeroHighlight|WavyBackground|InfiniteMovingCards|MagicCard|NeonGradientCard|ShineBorder|AnimatedGradientText|RainbowButton|HoverBorderGradient|MovingBorder|GlowingEffect)\b'
chk  M2 "stock fade-up / index stagger" 'initial=\{\{\s*opacity\s*:\s*0\s*,\s*y\s*:\s*\d+|whileInView=|viewport=\{\{\s*once:\s*true|data-aos=["'"'"']fade-up|@keyframes\s+(fade-?in-?up|fadeUp|slide-?up|rise)|delay:\s*(i|index|idx)\s*\*\s*0?\.\d+|staggerChildren|\{\s*y:\s*\d+,\s*opacity:\s*0\b|\{\s*opacity:\s*0,\s*y:\s*\d+|gsap\.(from|fromTo)\([^)]*opacity:\s*0'
chk  M3 "word-by-word reveal / typing cursor" '\.split\(["'"'"'] ["'"'"']\)\.map\(|\.split\(/\\s\+/\)\.map\(|animate-(blink|caret)|@keyframes\s+(blink|caret|typing)'
chk  M5 "uniform hover lift/zoom, transition: all" 'hover:-translate-y-(0\.5|1|2)\b|hover:scale-1\d{2}\b|group-hover:scale-1\d{2}\b|whileHover=\{\{\s*(scale|y)|:hover[^{]*\{[^}]*transform:\s*translateY\(-|\btransition-all\b|transition:\s*all\b'
chk  M6 "bouncy easing" 'easeOutBack|easeInOutBack|animate-bounce|bounce\s*:\s*0?\.[3-9]|cubic-bezier\(\s*[\d.]+\s*,\s*(1\.(0[6-9]|[1-9])|[2-9])|cubic-bezier\(\s*[\d.]+\s*,\s*[\d.-]+\s*,\s*[\d.]+\s*,\s*(1\.(0[6-9]|[1-9])|[2-9])'
chk  M8 "decorative Lucide icons / emoji bullets" 'import\s*\{[^}]*\b(Sparkles|Zap|Rocket|ShieldCheck|BarChart3|TrendingUp|CheckCircle2)\b[^}]*\}\s*from\s*["'"'"']lucide-react|>\s*[🚀✨⚡🔥💡🎉✅]'
chk  M9 "pulsing status dots" 'animate-(ping|pulse)\b|@keyframes\s+(pulse|ping)'
chk  M10 "fake macOS window dots" '#(ff5f57|febc2e|ffbd2e|28c840|27c93f)\b'

# M7: files that animate but never mention reduced motion.
anim=$(RG -l -P -g '!node_modules' -g '!.next' -g '*.{tsx,jsx,ts,js,css,scss,astro,vue,svelte}' 'framer-motion|motion/react|@keyframes|gsap|requestAnimationFrame|\.animate\(' -- "${TARGETS[@]}" 2>/dev/null | sort)
rm_ok=$(RG -l -P -g '!node_modules' -g '!.next' 'prefers-reduced-motion|useReducedMotion|reducedMotion|matchMedia\([^)]*reduce' -- "${TARGETS[@]}" 2>/dev/null | sort)
report M7 "animates without reduced-motion handling (file-level; a global CSS rule may cover it)" "$(comm -23 <(printf '%s\n' "$anim") <(printf '%s\n' "$rm_ok") | sed '/^$/d; s/$/:1:animates, no reduced-motion mention/')"

# --- Imagery / product sites / fingerprints ---
chk  I1 "placeholder avatars / boxes / illustration kits" 'aspect-video[^"'"'"'`]*bg-muted|dicebear|pravatar|boring-avatars|ui-avatars|randomuser\.me|placehold\.co|picsum\.photos|undraw|storyset|via\.placeholder'
chk  I2 "tilted phone mockup" 'rotate-(3|6|12)\b[^"'"'"'`]*\b(phone|device|mockup)|\b(phone|device|mockup)\w*[^"'"'"'`]*\b-?rotate-(3|6|12)\b|\.(phone|device|mockup)\w*\s*\{[^}]*rotate\('
chkt P1 "store-badge row / Google Play" '[Gg]oogle[ -]?[Pp]lay|play\.google\.com|app-store-badge|Download_on_the_App_Store|get-it-on-google'
chkt P2 "rating / trust lines, testimonial cards" '\b[45]\.\d\s*(★|stars?|/\s*5)|[Tt]rusted by (thousands|millions|\d)|\b[Tt]estimonial'
chk  F1 "generator fingerprint" 'lovable-tagger|lovable\.dev|gpt-?engineer|v0\.(dev|app)|bolt\.new|name=["'"'"']generator["'"'"']'

# --- Copy (secondary; comments stripped) ---
chkt W1 "buzzwords" -g '!*.{css,scss}' '(?i)\b(seamless|cutting-edge|elevate|unleash|reimagin\w*|effortless|curated|crafted|journey|streamline|empower|supercharge|enterprise-grade|battle-tested|next-generation)\b'
chkt W2 "aphoristic cadence (X. No Y. / not just X)" -g '!*.{css,scss}' '\.\s+(No|Just|Not)\s+[a-z][^.<"]{0,30}\.|[Nn]ot just (a|an|another)\b|It.s not (just )?a \w+\.'
chkt W3 "em dash in visitor-facing text" -g '!*.{css,scss}' '—|&mdash;|\\u2014'

echo
echo "== summary: $TOTAL_IDS check(s) with hits (IDs, not a tell count: open the hits, then score 0-1 clean, 2-3 mild, 4+ template)"
printf '%s' "$SUMMARY"
echo "== not covered by grep: dark-mode contrast, centred share, type scale, nested cards, failed reveals. Run scripts/render-check.js on the rendered page."
