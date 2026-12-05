# Throughline visual QA captures

Canonical build: **05 Dec 2026**  
Viewport: **390 × 844 CSS px**, device scale factor 2.

## Canonical light set

- `final-light-welcome.png`
- `final-light-plan.png`
- `final-light-map.png`
- `final-light-alerts.png`
- `final-light-options.png`
- `final-light-detail.png`
- `final-light-nav.png`
- `final-light-arrival.png`
- `final-light-place.png`
- `final-light-report.png`
- `final-light-report-step2.png`
- `final-light-report-success.png`
- `final-light-plus.png`
- `final-light-you.png`

## Canonical dark set

- `final-dark-welcome.png`
- `final-dark-plan.png`
- `final-dark-nav.png`
- `final-dark-plus.png`

## Verification

Every canonical screen reported:

```text
innerWidth = 390
body.scrollWidth = 390
phone.width = 390
```

No horizontal overflow was present. Report steps 1–3, the success/pending state, the Plus monthly/annual toggle, and arrival verification were exercised.

Older `mobile-390-*` or desktop screenshots, if still present, are working history and are not canonical evidence. The earlier 780 px-wide mobile captures that looked clipped were a Chrome headless window-size artefact; they did not represent a CSS defect.
