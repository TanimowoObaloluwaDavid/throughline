# Throughline — Interactive Visual Prototype

**Status:** Visual review build v1.0 · 05 Dec 2026  
**Product:** Throughline — “Every body has a way through.”  
**PRD:** [`../docs/Throughline_PRD.md`](../docs/Throughline_PRD.md)  
**Design system:** [`DESIGN_SYSTEM.md`](DESIGN_SYSTEM.md)

This is a dependency-free HTML/CSS/JavaScript prototype of the 12 core Throughline screens. It is a visual and interaction study, not the Flutter app. No production code exists yet.

---

## Open it

Double-click **`index.html`**, or run:

```powershell
start index.html
```

It works directly from `file://` and does not require a build step. Google Fonts are loaded at runtime for the intended typefaces; with no connection, the fallback fonts keep the layout intact but lose some of the editorial character.

For a local server:

```powershell
cd C:\Users\LENOVO\throughline\design
python -m http.server 8000
```

Then open `http://localhost:8000`.

---

## What to review

1. **The promise** — Welcome, Plan, Map.
2. **The core loop** — Route options → Route detail → Active navigation → Arrival.
3. **The truth layer** — Alerts, Place detail, Report barrier.
4. **The business** — Throughline Plus, with monthly/annual pricing.
5. **The person** — You and access-profile settings.
6. **The theme** — toggle light/dark; the welcome cover and Plus hero stay Ink by design.

### Screen index

| # | Screen | Link | What to try |
|---|---|---|---|
| 01 | Welcome | `#welcome` | “Find my way”, “Explore Throughline Plus” |
| 02 | Plan | `#plan` | Search, quick destinations, route cards, dock |
| 03 | Map and search | `#map` | Filters, map pins, Nearby sheet, Report |
| 04 | Alerts | `#alerts` | Nearby/Saved, See alternative, Confirm |
| 05 | Route options | `#options` | Select a route, Start, Preview, Why 94 |
| 06 | Route detail | `#detail` | Attribute grid, What to expect, Start navigation |
| 07 | Active navigation | `#nav` | Voice, Avoid, Report, I’ve arrived |
| 08 | Arrival | `#arrival` | Yes/Mostly/No verification, save toggle |
| 09 | Place detail | `#place` | Access score, audit, Route here |
| 10 | Report barrier | `#report` | 3-step report → success/pending state |
| 11 | Plus | `#plus` | Monthly/annual toggle, trial, free path |
| 12 | You | `#you` | Profile, access summary, trust and privacy |

### Useful URL states

- `index.html?theme=dark#plan` — open a screen in dark mode.
- `index.html?theme=light#nav` — force light mode.
- Theme choice persists in `localStorage`.
- The desktop rail has a **Reset flow** control.
- The rail is a review shell only; it is hidden below 820 px.

### Interaction notes

- **Report flow:** pick a barrier → Continue → add detail → Submit report → success. “Report another barrier” resets the flow.
- **Plus:** changing Monthly/Annual updates the price, period, note, and fineprint.
- **Arrival:** Yes/Mostly/No gives a confirmation toast.
- **Toasts:** used for saves, sharing, verification, and settings; they sit above the dock/footer and clear automatically.
- **Back/close:** use the in-screen back arrow or close button; browser back also works.

---

## Files

| File | Purpose |
|---|---|
| `index.html` | All 12 screens, inline SVG map/illustration assets, review rail |
| `styles.css` | Tokens, layout, components, themes, responsive shell, motion |
| `readability.css` | Accessibility type pass, dark-theme hardening, report/Plus refinements |
| `app.js` | Screen routing, history, theme persistence, report stepper, billing toggle, verification, toasts |
| `DESIGN_SYSTEM.md` | Visual system, tokens, components, accessibility contract, screen inventory |
| `qa/` | Canonical high-fidelity captures at 390 × 844 (light and dark) |

The canonical QA images are the `final-light-*` and `final-dark-*` files in `qa/`. Older captures, if present, are retained only as working history.

---

## QA baseline

- Reference mobile viewport: **390 × 844 CSS px**, device scale factor 2.
- Every screen reports `innerWidth = 390`, `body.scrollWidth = 390`, and `phone.width = 390`; no horizontal overflow.
- Screens checked in light and dark: Welcome, Plan, Map, Alerts, Options, Detail, Nav, Arrival, Place, Report, Plus, You.
- Report steps 1–3 and success/pending checked.
- Plus monthly/annual pricing checked.
- Arrival verification checked.
- Dark map and dark Plus checked.
- Reduced-motion CSS is present.
- The earlier 780 px-wide captures that appeared clipped were a Chrome headless window-size artefact. They were not a CSS bug and are not canonical evidence.

---

## Known limits

- Static London data; no live routing, geolocation, map tiles, auth, payments, or backend.
- Inline SVG maps are art-directed approximations, not the production Mapbox/MapLibre style.
- Google Fonts require a connection for exact rendering.
- The prototype has not been tested with screen readers, switch control, voice control, 200% text scaling, or real low-vision users.
- Metadata labels are intentionally small in this visual study; production needs a type-scale and reflow pass.
- Toast announcements are visual only; production needs a live region.
- Brand name and trademark clearance, launch boroughs, map provider, free-tier boundary, B2B pilot pricing, and legal review remain open.
- No Flutter implementation has started; this is deliberate. Visual sign-off comes first.

---

## Sign-off checklist

- [ ] Brand direction and palette approved
- [ ] Typography and map language approved
- [ ] All 12 screens and key states approved
- [ ] Light and dark themes approved
- [ ] Report flow approved
- [ ] Plus paywall and pricing presentation approved
- [ ] Accessibility intent and known gaps accepted
- [ ] Open brand/legal/pricing items assigned owners

After sign-off, the next phase is Flutter implementation against the tokens and components in `DESIGN_SYSTEM.md`, beginning with the app shell, design tokens, navigation, and the Route card / Access score primitives.
