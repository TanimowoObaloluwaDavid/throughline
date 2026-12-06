<div align="center">

# Throughline

### Every body has a way through.

Access-aware navigation for London.

![Flutter](https://img.shields.io/badge/Flutter-production%20foundation-02569B?style=flat-square&logo=flutter&logoColor=white)
![Riverpod](https://img.shields.io/badge/state-Riverpod%203-0E6B6B?style=flat-square)
![go_router](https://img.shields.io/badge/navigation-go__router%2018-0B1F2A?style=flat-square)
![Status](https://img.shields.io/badge/status-design%20%2B%20Flutter%20milestone-F2C94C?style=flat-square&labelColor=0B1F2A)

[Product PRD](docs/Throughline_PRD.md) · [Interactive prototype](design/index.html) · [Design system](design/DESIGN_SYSTEM.md) · [Flutter app](app/)

</div>

<p align="center">
  <img src="docs/screenshots/showcase.png" alt="Throughline screens: welcome, plan, map, route options, arrival, and barrier reporting." width="900">
</p>

<p align="center"><sub>Welcome · Plan · Map · Route options · Arrival · Report a barrier</sub></p>

## The short version

Most navigation products ask, **“What is the fastest way?”**  
Throughline asks, **“What is the way through for this body, today?”**

Throughline is a mobile access-navigation product for London. It brings step-free routing, verified place access data, live barrier reports, and calm turn-by-turn guidance into one experience. Accessibility is not a filter applied after the route is chosen. It is the material the route is made from.

> **Access is the route, not a filter.**

## Why it is different

| Conventional navigation | Throughline |
|---|---|
| Optimises for speed | Optimises for whether the journey actually works |
| Treats accessibility as a toggle | Makes access the primary route condition |
| Shows a green pin with no provenance | Shows what was verified, when, and by whom |
| Gives turn-by-turn instructions | Gives calm, body-aware guidance and alternatives |
| Leaves barriers to a separate directory | Makes barriers part of the live route |

The product is designed around disabled and disabled-adjacent journeys, including wheelchair users, powered-mobility users, blind and low-vision users, Deaf and hard-of-hearing users, and sensory-sensitive users. The interface is built to stay legible outdoors, one-handed, in a hurry, or under stress.

## A look inside

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/light/welcome.png" width="220" alt="Throughline welcome screen"><br><sub><strong>Welcome</strong><br>A promise, not a pitch.</sub></td>
    <td align="center"><img src="docs/screenshots/light/plan.png" width="220" alt="Throughline plan screen"><br><sub><strong>Plan</strong><br>The day’s routes at a glance.</sub></td>
    <td align="center"><img src="docs/screenshots/light/map.png" width="220" alt="Throughline map screen"><br><sub><strong>Map &amp; search</strong><br>Access-aware places, not pins.</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/light/options.png" width="220" alt="Throughline route options screen"><br><sub><strong>Route options</strong><br>Compare the way through.</sub></td>
    <td align="center"><img src="docs/screenshots/light/arrival.png" width="220" alt="Throughline arrival screen"><br><sub><strong>Arrival</strong><br>Confidence at the final metre.</sub></td>
    <td align="center"><img src="docs/screenshots/light/report.png" width="220" alt="Throughline barrier report screen"><br><sub><strong>Report a barrier</strong><br>Under a minute. Useful to everyone.</sub></td>
  </tr>
</table>

<details>
<summary><strong>View dark mode</strong></summary>
<br>
<table>
  <tr>
    <td align="center"><img src="docs/screenshots/dark/welcome.png" width="220" alt="Throughline welcome screen in dark mode"></td>
    <td align="center"><img src="docs/screenshots/dark/plan.png" width="220" alt="Throughline plan screen in dark mode"></td>
    <td align="center"><img src="docs/screenshots/dark/map.png" width="220" alt="Throughline map screen in dark mode"></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/dark/options.png" width="220" alt="Throughline route options screen in dark mode"></td>
    <td align="center"><img src="docs/screenshots/dark/arrival.png" width="220" alt="Throughline arrival screen in dark mode"></td>
    <td align="center"><img src="docs/screenshots/dark/report.png" width="220" alt="Throughline barrier report screen in dark mode"></td>
  </tr>
</table>
</details>

## The twelve-screen journey

| # | Screen | Route | What it does |
|---:|---|---|---|
| 01 | Welcome | `/` | Sets the promise and introduces the access profile. |
| 02 | Plan | `/plan` | Surfaces saved routes, nearby confidence, and the next useful action. |
| 03 | Map and search | `/map` | Explores verified places with access filters and a calm map language. |
| 04 | Alerts | `/alerts` | Shows live barriers, disruptions, and step-free alternatives nearby. |
| 05 | Route options | `/options` | Compares routes by time, distance, access score, and barriers. |
| 06 | Route detail | `/detail` | Breaks down the route step by step, including lifts, gradients, and rest points. |
| 07 | Active navigation | `/navigate` | Guides with large instructions, barrier warnings, and a clear next move. |
| 08 | Arrival | `/arrival` | Confirms the final approach and asks whether the entrance worked. |
| 09 | Place detail | `/place` | Shows the access audit, verified attributes, and what to expect. |
| 10 | Report a barrier | `/report` | Captures a useful barrier report in three short steps. |
| 11 | Plus | `/plus` | Explains the premium layer without turning access into a hostage. |
| 12 | You | `/you` | Holds access profiles, saved routes, settings, and trust controls. |

## What is implemented

- A complete Flutter UI for all twelve screens.
- Riverpod state for theme, access profile, saved routes, verification, and reports.
- `go_router` navigation with custom page transitions and deep-linkable routes.
- A custom design-token system for light and dark themes.
- Custom map painters that preserve the editorial map language without a generic GIS look.
- Access Score components in ring, badge, and pill forms.
- Persistent theme preference through `shared_preferences`.
- Responsive app frame for mobile, desktop review, and web screenshots.
- Reduced-motion-aware transitions and accessible control sizes.
- Demo fixtures for London routes, places, barriers, alerts, and verification states.
- Puppeteer QA tooling for light and dark captures at a 390×844 viewport.

## Design language

**Wayfinding modernism.** Calm, civic, legible, and quietly confident. The visual system borrows from transit maps, timetables, and route diagrams rather than growth-hack apps.

| Token | Value | Role |
|---|---|---|
| Ink | `#0B1F2A` | Type, dark fields, anchor |
| Paper | `#F7F3EA` | Canvas and breathing room |
| Signal | `#F2C94C` | Route highlight and destination |
| Teal | `#0E6B6B` | Access, trust, primary action |
| Coral | `#D95D39` | Barriers and disruption |

| Typeface | Role |
|---|---|
| **Fraunces** | Display: headlines, route names, score numerals |
| **Atkinson Hyperlegible Next** | UI and body: instructions, labels, controls |
| **IBM Plex Mono** | Data: times, distances, codes, map labels |

The design system is documented in [design/DESIGN_SYSTEM.md](design/DESIGN_SYSTEM.md). It covers palette, type, layout, components, motion, accessibility rules, and the map language.

## Product context

- **Launch market:** London.
- **Launch scenario:** 10 verified corridors, 6 boroughs, 500 places, 3 access profiles, and 1,000 barriers.
- **Business model:** free core access, Throughline Plus at £3.99/month or £29.99/year, and B2B audits/API.
- **Product stance:** no advertising and no sale of location data.
- **Working title:** subject to trademark and App Store clearance.

The full product definition — research, personas, positioning, IA, screen specs, functional requirements, architecture, roadmap, acceptance criteria, QA, and metrics — lives in [docs/Throughline_PRD.md](docs/Throughline_PRD.md).

## Repository map

```text
throughline/
├─ app/                     Flutter implementation
│  ├─ lib/
│  │  ├─ data/              Demo models and London fixtures
│  │  ├─ router/            go_router route map and transitions
│  │  ├─ screens/           Twelve product screens
│  │  ├─ state/             Riverpod providers and persistence
│  │  ├─ theme/             Tokens, typography, light/dark themes
│  │  └─ widgets/           Maps, scores, cards, dock, controls
│  ├─ tools/                Puppeteer QA capture script
│  └─ qa/                   Generated light and dark captures
├─ design/                  Approved interactive prototype and design system
├─ docs/
│  ├─ Throughline_PRD.md    Product source of truth
│  └─ screenshots/          README-ready Flutter captures
└─ README.md
```

## Run the prototype

The approved visual prototype is dependency-free and runs directly in the browser.

```powershell
start design/index.html
```

## Run the Flutter app

Requirements: Flutter with Dart 3.13+, and Chrome for web review.

```powershell
cd app
flutter pub get
flutter run -d chrome
```

To build the release web artifact:

```powershell
cd app
flutter build web --release
```

The output is written to `app/build/web`.

## Regenerate the QA captures

Start a local server for the built web app:

```powershell
cd app
python -m http.server 8060 --directory build/web
```

In a second terminal:

```powershell
cd app/tools
npm install
node screenshot.js
```

Captures are written to `app/qa/flutter-light/` and `app/qa/flutter-dark/`. The script uses a hardcoded Chrome path on Windows; adjust the `chrome` constant in `app/tools/screenshot.js` for another machine.

## Quality gates

```powershell
cd app
flutter analyze
flutter test
flutter build web --release
```

`flutter analyze` currently passes with no issues. The web release build completes successfully.

## Production architecture

The current app is a production-oriented Flutter shell with demo data. The intended production system adds:

| Layer | Intended integration |
|---|---|
| Data and auth | Supabase with PostGIS |
| Routing | Valhalla access-aware routing service |
| Maps | Mapbox, with MapLibre as fallback |
| Subscriptions | RevenueCat |
| Offline | Cached city packs and route bundles |
| Quality | Device matrix, screen-reader testing, field validation |

The UI currently uses custom painters for the approved map language. Live map tiles, routing, authentication, payments, push notifications, and backend data are intentionally not wired yet.

## Status

**Design and Flutter implementation milestone complete.** The approved prototype, design system, twelve-screen Flutter build, and light/dark QA captures are in this repository.

Production launch remains blocked on:

- Trademark and App Store clearance.
- Launch borough coverage and production map-provider contracts.
- Free-tier boundary and subscription packaging.
- B2B audit/API pilot pricing.
- Legal review.
- Production accessibility and field validation.

## Documentation

- [Product Requirements Document](docs/Throughline_PRD.md)
- [Visual Design System](design/DESIGN_SYSTEM.md)
- [Prototype guide](design/README.md)
- [Prototype QA captures](design/qa/README.md)
- [Flutter app notes](app/README.md)

---

<p align="center"><sub>Throughline is a working title. Built as a product, design, and engineering study for access-aware mobility in London.</sub></p>
