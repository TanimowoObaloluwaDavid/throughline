# Throughline — Visual Design System

**Status:** Review build v1.0 · 05 Dec 2026  
**Scope:** High-fidelity visual direction for the 12-screen prototype in this folder.  
**Source of truth:** [`../docs/Throughline_PRD.md`](../docs/Throughline_PRD.md) for product, brand, accessibility, architecture, and launch scope.

---

## 1. The idea

**Wayfinding modernism.**

Throughline should feel like a well-made London transit map: calm, legible, civic, and quietly confident. It borrows the visual grammar of signs, timetables, and route diagrams rather than the grammar of growth-hack apps.

The design idea follows the product promise:

> **Access is the route, not a filter.**

Accessibility is not a settings panel or a warning badge bolted onto a conventional map. It is the primary line. The route is drawn first; barriers, lifts, rest points, and sensory conditions are part of the same visual language.

### Design principles

1. **Route first.** Every screen should answer “what is the way through?” before it asks for attention.
2. **Calm over clever.** No gradients, glassmorphism, confetti, fake urgency, or decorative motion.
3. **Legible at the worst moment.** The interface must work outdoors, one-handed, in a hurry, with low vision, or while stressed.
4. **Trust is visible.** Verification is shown with provenance, time, and a human process — not a vague green tick.
5. **Colour never carries meaning alone.** Every status has an icon, label, or shape.
6. **The map is an editorial object.** It is drawn, labelled, and themed with the same care as the typography.
7. **Premium means composed, not decorated.** Restraint, rhythm, and craft over ornament.

---

## 2. Brand foundations

### 2.1 Logo and mark

- Wordmark: **Throughline** in Fraunces 600, tight tracking.
- Symbol: a route turning through a 90° corner, ending in a signal dot.
- The mark appears in Ink on Paper, Paper on Ink, or as a compact app-icon tile.
- The dot is the only place where Signal is used inside the mark. It is a destination, not a decoration.
- Minimum clear space: half the symbol width on all sides.
- Do not stretch, outline, add gradients, rotate, or place the mark on a busy photographic background without a solid field.

### 2.2 Palette

The palette is deliberately small: paper, ink, signal, teal, coral. Extra tints exist only to support surfaces, maps, and states.

| Token | Light | Dark | Role |
|---|---|---|---|
| `--canvas` / paper | `#F7F3EA` | `#07141B` | App background |
| `--surface` | `#FFFFFF` | `#0E222C` | Cards, sheets |
| `--surface-raised` | `#F0EADD` | `#16313C` | Secondary surfaces, trust notes |
| `--ink` | `#0B1F2A` | `#F4EFE5` | Primary text, dark fields |
| `--ink-soft` | `#334A56` | `#D6DCD8` | Strong secondary text |
| `--muted` | `#5A6A72` | `#A8B4B7` | Metadata, captions |
| `--line` | `#D8D2C4` | `#28424B` | Dividers, card edges |
| `--line-strong` | `#B9B09D` | `#3C5A64` | Strong borders |
| `--signal` | `#F2C94C` | `#F2C94C` | Route highlight, primary action, destination |
| `--signal-deep` | `#C99A16` | `#E4B62B` | Signal text on light surfaces |
| `--signal-soft` | `#FBF1C9` | `#3C3317` | Selected fields, quiet highlights |
| `--teal` | `#0E6B6B` | `#6FB7B4` | Access, verification, primary UI |
| `--teal-deep` | `#084C4C` | `#9BD2CF` | Teal text, strong accents |
| `--teal-soft` | `#E3F0EE` | `#13363B` | Verified backgrounds, selected chips |
| `--coral` | `#D95D39` | `#F08A6A` | Barrier, active warning |
| `--coral-deep` | `#A63D22` | `#FFAB90` | Coral text on light |
| `--coral-soft` | `#FAE8E1` | `#3A211D` | Warning surfaces |
| `--sky` | `#D6E8E6` | `#12343D` | Map water / cool field |
| `--success` | `#1F6B4A` | `#6FCF97` | Confirmed positive state |

**Colour rules**

- Signal is an action and route colour, not a general background wash.
- Teal is trust and access. It is used for primary buttons, verified states, selected controls, and route main lines.
- Coral is reserved for barriers and disruption. It should appear only when something needs attention.
- The welcome cover and Plus hero stay Ink in both themes. Theme switching changes the working app, while the cover remains a poster.
- Dark mode is a full token inversion, including maps. It is not a dimmed light theme.
- No gradients. No decorative colour fields behind body copy.

### 2.3 Typography

| Role | Typeface | Use | Notes |
|---|---|---|---|
| Display | **Fraunces** 600 | Welcome headline, screen titles, route/place titles, score numerals, Plus hero | Editorial, human, slightly literary. Tight tracking, generous size. |
| UI / body | **Atkinson Hyperlegible Next** | Buttons, body copy, labels, navigation | Designed for character differentiation and low-vision reading. |
| Data / metadata | **IBM Plex Mono** | Times, distances, IDs, eyebrow labels, map labels, verification codes | Signals “measured information”, not decoration. |

**Observed type scale in the prototype**

| Level | Size / treatment | Examples |
|---|---|---|
| Cover display | 47 px / 0.98 / −0.045em | “Every body has a way through.” |
| Hero display | 43 px / 0.98 / −0.045em | “Keep access open.” |
| Screen title | 34 px / 1.02 / −0.03em | “Plan a route”, “Alerts”, “You” |
| Page title | 31–33 px / 1.05 | “Report a barrier”, “Tate Modern” |
| Map-sheet title | 27–28 px display | “Nearby” |
| Section heading | 16–19 px UI 700 | “Routes that work”, “What to expect” |
| Body | 13–17 px / 1.45–1.6 | Instructions, route notes, descriptions |
| Button | 14–16 px UI 700 | “Start navigation”, “Find my way” |
| Metadata | 8.5–12 px mono/UI | Distances, times, “VERIFIED”, map labels |
| Eyebrow | 9.5–10 px mono uppercase / +0.12em | “NEXT TURN”, “ACCESS, ROUTED” |

**Type rules**

- Do not use all-caps for sentences or instructions. Uppercase is for labels, codes, and small metadata only.
- No text below 8 px. The smallest sizes are metadata, never essential instructions. Production must complete a 200% text-scaling and reflow pass.
- Use Fraunces for feeling; use Atkinson for doing; use Plex Mono for measuring.
- Keep display tracking tight, but never let letters collide.
- Use real punctuation and sentence case. Avoid exclamation marks.

### 2.4 Layout and rhythm

- Base spacing unit: **4 px**. Common steps: 6, 8, 10, 12, 14, 16, 18, 20, 24, 30.
- Phone content gutter: **20 px** on standard screens; 16 px inside compact cards.
- Card padding: 14–18 px. Card gap: 12–14 px.
- Settings rows: 44–52 px minimum height, 1 px dividers.
- Primary controls: **56 px** tall. Icon buttons: **40–44 px**. Chips: 34–40 px.
- Sticky footers: 16 px side inset, 12 px top/bottom, safe-area aware.
- The map occupies roughly 45–52% of the active-navigation screen; the detail sheet owns the lower half.
- The bottom dock is a floating rounded bar with a 12–16 px inset and a 64 px content height plus safe area.

### 2.5 Radii, borders, elevation

- Controls: 10–12 px.
- Chips: full pill.
- Cards: 16–18 px.
- Sheets: 24 px top corners.
- Phone review frame: 58 px outer radius (review shell only; not app UI).
- Borders: 1 px `--line`; selected cards use a 2 px teal border plus a soft tint.
- Elevation: low and functional. Cards use a 1 px border and a soft shadow; sheets and toasts lift. No floating card stacks for decoration.
- No glassmorphism or translucent blur in production, except where platform chrome requires it.

### 2.6 Iconography

- 24 px grid; 1.8–2 px rounded strokes; filled shapes only for map pins and status dots.
- Icons are literal and accessible: lift, stairs, ramp, surface, noise, toilet, bench, entrance, report, share, audio.
- Pair every icon-only control with an `aria-label`.
- Do not use icon colour as the only state signal. Add text, shape, or fill.
- Map pins use a solid teal or signal field with a dark core and a short shadow; avoid glossy 3D pins.

### 2.7 Map language

The map is a custom, low-detail editorial layer, not a generic basemap.

- Paper map: warm field, white roads, pale mint parks, soft blue water, muted grey labels.
- Dark map: deep ink field, blue-green roads, dark parks and water, brighter route.
- Route line: teal main stroke, signal inner stroke, soft shadow. This is the signature visual.
- Origin and destination: dark core with paper centre at origin; signal ring with dark core at destination.
- Labels: IBM Plex Mono, uppercase, wide tracking, low contrast but readable.
- The map must always have a non-map equivalent: route summary, step list, and text instructions.

---

## 3. Components

### 3.1 Buttons

| Variant | Use | Treatment |
|---|---|---|
| Primary | Main action | Teal fill, white label, 56 px, 12 px radius |
| Signal | Conversion / start | Signal fill, ink label, 56 px |
| Secondary | Secondary action | Paper surface, 1 px ink border, ink label |
| Quiet | Low-commitment action | Text link, teal/ink, 44 px target |
| Icon-only | Map and header controls | 40–44 px, surface fill, 1 px line |

Pressed states reduce elevation and darken fill. Focus is a visible 2 px ring offset from the control. Disabled states keep readable text and add “Unavailable” where relevant.

### 3.2 Chips and filters

- Pill, 1 px border, 34–40 px high.
- Selected: Ink fill with Paper text, or teal-soft with teal border for filter contexts.
- Always include a text label. Never rely on colour alone.
- Filter rows scroll horizontally on narrow screens; the cut-off chip is the affordance.

### 3.3 Route card

The core commercial object.

- Map preview at top with route line, endpoint, and Access score badge.
- Title in 17–22 px UI bold; meta in 11.5–13 px.
- Attribute pills: “No stairs”, “Working lift”, “2 benches”, “Low sensory”.
- A one-line editorial note explains the trade-off: “Quietest before 15:30. Pavement wide throughout.”
- Actions: Start (primary), Preview (secondary), Why [score] (text link).
- Selected card: 2 px teal border, subtle teal-soft wash, no layout shift.
- The score is never the only recommendation signal; the note and attributes explain it.

### 3.4 Access score

- Circular ring or compact pill; large numeral with a small “ACCESS” caption.
- Score colours are semantic but always paired with the number and a word (“Excellent”, “Good”).
- Use the ring on detail surfaces; use the compact badge on map cards.
- Do not animate the score as a slot machine. A single draw/fill is enough.

### 3.5 Alert card

- Type icon and label, status chip (`VERIFIED` / `UNVERIFIED`), title, plain-language body.
- Meta row: distance, age, confirmations.
- Primary action is practical: “See alternative”, “Route around”.
- Coral left border marks an active barrier; do not flood the whole card with coral.
- Unverified cards use a neutral chip and explain what is missing.

### 3.6 Bottom dock

- Four destinations: Plan, Map, Alerts, You.
- Active state: teal-soft pill behind icon and label; icon and label both change weight.
- Alert dot is Signal with a dark core; it is not the only indication — the Alerts label also carries the dot.
- Safe-area padding. No floating action button over the dock unless it has its own protected zone.

### 3.7 Sheets

- Top radius 24 px, drag handle, 20 px side padding.
- Sheets are the primary “more detail without leaving the map” pattern.
- The background map remains visible and dimmed only slightly; the sheet should feel attached to the map, not like a modal.
- Production should support drag-to-dismiss, focus trapping, and a clear close path.

### 3.8 Inputs

- Search fields: 48–56 px, 12 px radius, 1 px line, leading search icon, optional voice action.
- Placeholder text is a prompt, not a label. Use a visible label or an accessible name.
- Text areas: 12 px radius, 1 px line, 12–14 px text, generous line height.
- Error text sits below the field and is tied with `aria-describedby`.

### 3.9 Verification and trust

Trust is a first-class component, not a badge.

- Verification stamp: icon + “Verified 2 days ago by a community auditor” + audit ID.
- Provenance is human and time-bound.
- Report flow: “Reports are checked by two independent people before they go live.”
- Success state: “Report received”; “Pending verification”; “1 of 2 confirmations”.
- Never use green as a generic “good” without the words that explain what was verified and when.

### 3.10 Toast

- Fixed above the dock/CTA, max-width 360 px, 10 px radius, Ink fill on Paper.
- 2.2 s display; no critical information only in a toast.
- Must be announced via a live region in production; this prototype uses a visual-only toast.
- Do not cover the primary action. The bottom offset is 92 px to clear the dock and sticky footers.

### 3.11 Motion

- Standard transitions: 180–260 ms; easing `cubic-bezier(0.2, 0, 0, 1)`.
- Screen entry: short fade + 10–14 px rise.
- Route draw: 900 ms once, only when a route first appears.
- Pulse: 3 s only for the “you are here” marker; stop under reduced motion.
- No parallax, autoplay, confetti, or looping decorative motion.
- Production should pair key events with haptics and optional voice, not sound by default.

---

## 4. Screen inventory

| # | Screen | Deep link | Purpose | Key states |
|---|---|---|---|---|
| 01 | Welcome | `#welcome` | Promise, proof, first action | Default, reduced motion |
| 02 | Plan | `#plan` | Start a route from here | Default, search focus, route carousel |
| 03 | Map and search | `#map` | Explore nearby access | Search, filters, pins, sheet |
| 04 | Alerts | `#alerts` | Live access intelligence | Nearby, saved, verified, unverified |
| 05 | Route options | `#options` | Compare routes that work | Recommended, selected, scroll |
| 06 | Route detail | `#detail` | Explain the route before commitment | Summary, attributes, expanded copy |
| 07 | Active navigation | `#nav` | Guide in the moment | Next turn, voice on, barrier, reroute |
| 08 | Arrival | `#arrival` | Confirm arrival and verify | Step-free verification, save toggle |
| 09 | Place detail | `#place` | Decide if a place works | Access score, audit, attributes |
| 10 | Report barrier | `#report` | Add ground truth in under a minute | Step 1, step 2, success/pending |
| 11 | Plus | `#plus` | Explain and convert to Plus | Monthly, annual, free trial |
| 12 | You | `#you` | Profile, trust, settings | Member, access profile, privacy |

The **desktop rail** is a review-shell navigation, not part of the shipped app. On mobile, the bottom dock and in-screen back/close controls are the navigation model.

---

## 5. Accessibility contract

This is the standard the production build must meet; the prototype demonstrates intent, not full compliance.

### Visual

- Body text contrast target: **WCAG AA 4.5:1**; large display text **3:1**.
- Ink on Paper is approximately 14:1. Teal on Paper is approximately 5.9:1. Signal on Ink is approximately 12:1.
- Do not use Signal text on Paper for body copy.
- Status always has a label and icon; colour is reinforcement.
- Minimum touch target: **44 × 44 px**; primary controls 56 px.
- Focus ring: 2 px, high contrast, offset; never remove focus without replacement.
- Text scaling: production must reflow at 200% without loss of content or two-dimensional scrolling. The prototype does not yet prove this.

### Motor and cognitive

- One-handed reach: primary actions live at the bottom of the screen.
- The report flow is three short steps with a visible counter and a persistent “you’ll review this” assurance.
- Every destructive or irreversible action has a clear confirmation or undo.
- Error messages say what happened and what to do next.

### Sensory

- Reduced-motion media query disables route draw, pulse, and transitions.
- No flashing, autoplay video, or sudden sound.
- Voice guidance is optional and clearly toggled.
- High-contrast and dark modes are separate from the system theme; production should offer an explicit “increase contrast” setting.

### Screen reader and semantics

- Icon-only buttons have accessible names.
- Current navigation item uses `aria-current`.
- Toggles use `aria-pressed`; the report progress uses a readable step label.
- Toasts must use a polite live region in production; the prototype’s toast is visual only.
- Map content must have a text equivalent in the route list, step list, and place detail.

### Known accessibility gaps in this prototype

- Small metadata (8.5–10 px) is intentional for the visual study but needs a production type-scale pass and user testing.
- No screen-reader, switch-control, voice-control, or 200% reflow testing has been completed.
- Map pins and map labels are decorative in this static build; production must provide an accessible map alternative.
- The prototype’s focus order follows the DOM but has not been audited screen by screen.

---

## 6. Responsive behaviour

| Breakpoint | Behaviour |
|---|---|
| > 1080 px | 292 px review rail + centred 410 px phone |
| 821–1080 px | 244 px rail + phone; reduced rail padding |
| ≤ 820 px | Rail hidden; app becomes full-bleed 100dvh; phone frame removed; safe-area padding applied |

The reference mobile QA viewport is **390 × 844 CSS px**. All 12 screens were checked at that size with Chrome DevTools emulation: `innerWidth = 390`, `body.scrollWidth = 390`, and `phone.width = 390` on every screen. There is no horizontal overflow. The earlier 780 px-wide captures that appeared clipped were a Chrome headless window-size artefact, not a CSS defect; those images are not part of the canonical QA set.

---

## 7. Implementation seam

When this direction is approved, the Flutter build should carry the system as explicit tokens rather than screen-by-screen styling:

- `ThroughlineTokens extends ThemeExtension` for colour, map, route, score, spacing, and radius values.
- `ColorScheme` built explicitly for light and dark; do not rely on a generic Material seed.
- `TextTheme` with bundled Fraunces, Atkinson Hyperlegible Next, and IBM Plex Mono assets; no runtime font fetching.
- Shared widgets: `RouteCard`, `AccessScore`, `AlertCard`, `VerificationStamp`, `BottomDock`, `MapSheet`, `ReportStepper`, `PrimaryButton`, `Toast`.
- Map style JSON should mirror the Paper and Ink map tokens above; route and pin colours should be data-driven, not hard-coded per screen.
- Keep the review rail out of the app. It is a presentation device for this design review.

---

## 8. Decision log

| Decision | Rationale |
|---|---|
| Fraunces + Atkinson + Plex Mono | Personality without sacrificing legibility; a clear three-voice system. |
| Paper/Ink/Signal/Teal/Coral | Civic, warm, distinctive; supports route, trust, and warning semantics. |
| Welcome and Plus hero stay dark | A poster-like cover gives the product a point of view; the working app can still be light. |
| Custom map language | A generic basemap would erase the brand and flatten access data into pins. |
| Score always explained | A number without provenance is false trust. |
| No gradients or glass | Restraint reads as premium and keeps contrast predictable. |
| Route-first layout | The product’s promise is the route, not the destination search. |

---

**Approval requested:** visual direction, 12-screen system, light/dark themes, report flow, Plus paywall, and accessibility intent. Flutter implementation starts only after this visual sign-off.
