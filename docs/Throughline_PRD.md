# Throughline
## Product Requirements Document

**Working title:** Throughline  
**Tagline:** Every body has a way through.  
**Document version:** 1.0 — Draft for approval  
**Date:** 4 December 2026  
**Status:** Concept, research, brand direction, UX system, feature specification, technical architecture, and roadmap complete. **No UI design or Flutter code has been started.**  
**Prepared by:** Product, UX Research, Brand, UI, Motion, Accessibility, and Flutter Engineering  
**Approval required from:** Founder / product owner  
**Next gate after approval:** Visual design system and high-fidelity prototypes

---

## Document control

| Item | Detail |
|---|---|
| Product type | Consumer mobile app + B2B accessibility intelligence dashboard |
| Primary platforms | iOS 16+, Android 10+ |
| Launch city | London, UK |
| Primary framework | Flutter |
| Business model | Free core access + consumer subscription + B2B audits/API |
| North Star | Verified accessible trips completed per weekly active user |
| Working name status | “Throughline” requires trademark and App Store clearance before brand lock |
| Out of scope for this document | Final visual assets, production code, legal contracts, content production beyond the pilot, physical hardware |

### Approval summary

This PRD proposes a **premium accessibility navigation product** called **Throughline**: a route planner and live access-intelligence layer for disabled people, caregivers, parents with strollers, older adults, and anyone whose body or brain makes the built environment harder to navigate.

The core insight is simple and commercially durable:

> Most maps answer “How do I get there?”  
> Throughline answers **“Can I get there, and what will it cost my body?”**

The product is not a generic map, a disability directory, or a charity project. It is a **trusted access layer** built from verified route segments, live barrier reports, and user-defined access profiles.

Approval is requested for:

1. The problem, audience, positioning, and business model.
2. The name and brand direction.
3. The MVP scope and launch plan.
4. The UX/UI system and screen architecture.
5. The Flutter and backend architecture.
6. The 24–25-week roadmap and success metrics.

No engineering work should begin until the approval gate is explicitly passed.

---

## Contents

- [0. Executive summary](#0-executive-summary)
- [1. Research and market context](#1-research-and-market-context)
- [2. Product strategy](#2-product-strategy)
- [3. Brand identity](#3-brand-identity)
- [4. Information architecture, navigation, and journeys](#4-information-architecture-navigation-and-journeys)
- [5. Design system](#5-design-system)
- [6. Screen-by-screen specifications](#6-screen-by-screen-specifications)
- [7. Product features and functional requirements](#7-product-features-and-functional-requirements)
- [8. Edge cases, validation, and content rules](#8-edge-cases-validation-and-content-rules)
- [9. Non-functional requirements](#9-non-functional-requirements)
- [10. Flutter technical architecture](#10-flutter-technical-architecture)
- [11. Development roadmap](#11-development-roadmap)
- [12. Approval, open questions, and next steps](#12-approval-open-questions-and-next-steps)
- [Appendix A - Copy deck](#appendix-a---copy-deck)
- [Appendix B - Content style guide](#appendix-b---content-style-guide)
- [Appendix C - Research sources and references](#appendix-c---research-sources-and-references)
- [Appendix D - Assumptions register](#appendix-d---assumptions-register)
- [Appendix E - Glossary](#appendix-e---glossary)
- [Appendix F - Final notes](#appendix-f---final-notes)

---

# 0. Executive summary

## 0.1 The problem

For millions of people, a short trip is not a simple navigation problem. It is a sequence of uncertain physical and sensory negotiations:

- Is the station step-free today, or is the lift broken?
- Is the pavement wide enough for a wheelchair or a double stroller?
- Is the slope manageable?
- Is there a bench halfway?
- Is the entrance actually accessible, or does “accessible” mean one step and a narrow door?
- Is the venue quiet enough, or will it trigger sensory overload?
- Is the lighting adequate after dark?
- Are there accessible toilets on the route?
- Will a construction barrier force a detour that adds 25 minutes?

Existing tools answer fragments of these questions. Google Maps is excellent at general navigation but does not provide route-level, verified access intelligence at the granularity disabled people need. Wheelmap maps wheelchair-accessible places but does not solve the journey between them. AccessAble provides detailed venue guides but is static and not a routing engine. Citymapper is excellent for multimodal transit but treats accessibility as an option rather than the core model. Social media and WhatsApp groups fill the gaps through human labour, screenshots, and phone calls.

The result is **access uncertainty**: disabled people, caregivers, and parents routinely plan around worst-case assumptions, call ahead, avoid unfamiliar places, or simply stay home.

## 0.2 The product

**Throughline** is a mobile navigation app that plans routes against a person’s access profile, not just a destination. It combines:

- **Access profiles** for mobility, sensory, vision, fatigue, and caregiver needs.
- **Verified route segments** with attributes such as step-free status, gradient, surface, width, curb cuts, elevators, restrooms, benches, lighting, noise, and crowding.
- **An Access Score** that explains how well a route fits the user’s body and preferences.
- **Live barrier reports** from the community, including broken lifts, construction, inaccessible entrances, and temporary obstructions.
- **Turn-by-turn guidance** delivered visually, audibly, and haptically.
- **Place-level access detail** that tells users what to expect before they leave.
- **A B2B audit dashboard** for cities, venues, transport operators, and universities that need continuous access intelligence rather than one-off PDF audits.

## 0.3 The unique value proposition

> **Throughline is the first route planner where access is the route, not a filter.**

For users:

> “Know before you go. Find a way through that fits your body, your energy, and your day.”

For organizations:

> “See your city through the people who actually use it — and fix the barriers that matter.”

## 0.4 Why now

- **Scale:** The WHO estimates that **1.3 billion people — about 16% of the global population — experience significant disability**. The global population is also ageing rapidly; the WHO projects that **1 in 6 people will be aged 60 or over by 2030**.
- **Legislation:** The European Accessibility Act became applicable in 2025, the ADA remains a baseline in the US, and the UK Equality Act requires reasonable adjustments. Organizations need continuous evidence, not annual audits.
- **Urban travel:** Cities are investing in step-free transit, accessible streets, and inclusive tourism, but the data remains fragmented across PDFs, spreadsheets, and local knowledge.
- **Design maturity:** High-contrast wayfinding, large-type interfaces, haptics, and voice guidance are now good enough to build a genuinely premium accessible product. Accessibility no longer has to look like a hospital portal.
- **Market fatigue:** Users are tired of AI-generated itineraries and generic “hidden gem” content. Verified, human-audited access data is a trust moat.

## 0.5 The business model

| Layer | Offer | Price |
|---|---|---|
| Free | Core route planning, verified place details, live barrier reports, safety share, basic offline saved route | £0 |
| Throughline Plus | Unlimited access profiles, offline city packs, multi-stop trips, voice-first guidance, crowd/weather forecasts, unlimited saved routes, priority rerouting | £3.99/month or £29.99/year |
| B2B Audit | Venue, campus, corridor, and event accessibility audits with dashboard, reporting, and re-audit cadence | £7,500–£30,000 per engagement |
| B2B API | Access data and routing API for cities, transit apps, tourism platforms, and property operators | £500–£2,000/month |
| Grants/partnerships | Accessibility innovation grants, city pilot funding, foundation partnerships | Case-by-case |

**Principles:**

- Safety and basic access navigation are never paywalled.
- No advertising.
- No selling of location data.
- B2B revenue funds free consumer access.
- Sponsored placements, if ever introduced, must be clearly labelled and must never change route ranking.

## 0.6 Launch plan

- **City:** London.
- **Initial coverage:** 10 verified corridors across 6 boroughs, 500 verified places, 3 access profiles, 1,000 verified barriers.
- **Pilot partners:** disability charities, borough accessibility teams, transport operators, independent venues, and a lived-experience design panel.
- **Beta:** 200 users, 6 weeks, with weekly route audits.
- **Public launch:** iOS and Android, London only, plus a waitlist for Manchester, Amsterdam, and New York.

## 0.7 What success looks like

- A wheelchair user can plan a new journey with **no phone calls ahead**.
- A parent with a stroller can find a step-free afternoon plan in under 90 seconds.
- A sensory-sensitive user can choose a quieter route and know where the exits are.
- A city accessibility officer can see which barriers are reported most often and prioritize fixes.
- The business reaches **£1M ARR** through a mix of consumer subscriptions, B2B audits, and API licensing within 24 months of launch.

---

# 1. Research and market context

## 1.1 Research method

This PRD is based on:

- Desk research into accessibility, navigation, disability, ageing, urban mobility, and mobile design.
- A feature teardown of existing navigation, accessibility, and venue-discovery products.
- Review mining from public app-store and product pages.
- Analysis of accessibility standards and legislation.
- Synthesis of modern mobile design trends, with a deliberate rejection of trends that undermine access.
- Assumption mapping and risk analysis.

**What this research is not:** It is not a substitute for primary research. Before visual design is locked, Throughline must run:

- 12–15 interviews with disabled people across mobility, vision, sensory, and cognitive needs.
- 5 accompanied journey studies in London.
- 3 co-design workshops with disabled users and caregivers.
- 8–10 usability tests of the prototype, including screen-reader and switch-access users.
- 5 B2B interviews with city, venue, and transport accessibility leads.

These are approval conditions, not optional nice-to-haves.

## 1.2 The macro signals

### Signal 1: Disability and ageing are mainstream, not niche

The WHO estimates **1.3 billion people experience significant disability** — roughly **16% of the world**, or **1 in 6 people**. The WHO also projects that **1 in 6 people globally will be aged 60 or over by 2030**.

Add caregivers, parents with strollers, people with temporary injuries, pregnant people, and people with fatigue or chronic illness, and the audience for accessible navigation is far larger than the traditional “disability” market.

**Implication:** Design for the edges and the centre benefits. A route planner that works for a power wheelchair user also works for a parent with a stroller, a delivery worker with a trolley, and an older adult with a walker.

### Signal 2: Access data is fragmented and stale

Accessibility information typically lives in:

- Venue websites that claim “wheelchair accessible” without detail.
- PDF access statements that are years out of date.
- Google Maps listings with inconsistent attributes.
- Local disability charity spreadsheets.
- Word of mouth and private WhatsApp groups.
- One-off audits that are not connected to navigation.

There is no trusted, continuously updated, route-level access graph that a person can rely on in the moment.

**Implication:** The moat is not the map. It is the **verified access graph** and the **trust** that comes from showing when, how, and by whom data was verified.

### Signal 3: Existing navigation is destination-first, not body-first

Google Maps, Apple Maps, and Citymapper optimize for time, distance, traffic, and transit. Accessibility is often a secondary setting, a filter, or a separate mode. They do not consistently answer:

- “Is this route step-free end to end?”
- “What is the maximum gradient?”
- “Is the surface smooth enough for a wheelchair?”
- “Is the lift working right now?”
- “Where is the nearest accessible toilet?”
- “How noisy is this street at 6pm?”
- “Can I sit down halfway?”

**Implication:** Throughline should not compete on map coverage. It should compete on **access confidence** in a defined geography.

### Signal 4: Accessibility is becoming a legal and commercial requirement

The European Accessibility Act applies from 2025. The ADA has shaped US expectations for decades. The UK Equality Act requires service providers to make reasonable adjustments. Cities and venues are under pressure to demonstrate inclusive access, but they lack a continuous feedback loop.

**Implication:** A consumer app can generate the evidence that organizations need. B2B revenue can subsidize free access for users.

### Signal 5: Design trends are moving toward calm, high-contrast, and purposeful interfaces

Recent mobile design direction — including Material 3 Expressive, Apple’s Liquid Glass, and the broader “calm UI” movement — rewards clarity, hierarchy, and purposeful motion over decoration. But accessibility must not be a skin. It must shape the architecture.

**Implication:** Throughline’s visual identity should be **wayfinding modernism**: high contrast, bold typography, clear symbols, generous touch targets, and purposeful motion. Not medical blue. Not charity aesthetics. Not generic Material.

### Signal 6: Trust is the new premium

AI-generated travel content, review spam, and generic recommendations have made “verified by a human” a premium signal. In accessibility, trust is not a brand nicety; it is the product.

**Implication:** Every data point should show provenance: **who verified it, when, and how**. “Verified 3 days ago by a community auditor” is a feature.

## 1.3 Market map

| Category | Examples | What they do well | What they leave open |
|---|---|---|---|
| General navigation | Google Maps, Apple Maps, Citymapper | Reliable maps, transit, traffic, search | Access is secondary; route-level detail is inconsistent |
| Accessibility POI maps | Wheelmap, AccessAble | Wheelchair-accessible places, venue detail | Not end-to-end routing; static or POI-first |
| Sensory tools | SoundPrint | Noise measurement and venue noise levels | Not integrated into journey planning |
| Human assistance | Be My Eyes | Live human help for visual tasks | Not proactive navigation or access data |
| Audio navigation | BlindSquare | Audio-first wayfinding for blind users | Not a multi-profile access graph |
| Transit apps | Citymapper, Transit | Multimodal routing and live arrivals | Step-free and elevator status often incomplete |
| Civic reporting | SeeClickFix, city 311 apps | Report potholes, street issues | Not accessibility-specific, no route planning |
| B2B audit firms | AccessAble, local consultancies | Detailed audits, compliance reports | Expensive, periodic, not connected to live navigation |
| Community groups | Facebook, WhatsApp, Reddit | Real lived experience | Unstructured, unsearchable, not real-time |

### The gap

There is no consumer product that combines:

1. **Multi-profile access routing** — not just wheelchair yes/no.
2. **Verified route-level data** — segment by segment, not venue by venue.
3. **Live barrier intelligence** — broken lifts, construction, temporary obstructions.
4. **Visual, audio, and haptic guidance** — designed for real bodies and real environments.
5. **A sustainable data flywheel** — users contribute reports; organizations pay for aggregated insight.

**Throughline’s wedge:** own the **route-level access graph** for one city, then expand corridor by corridor.

## 1.4 Competitor teardown

### Google Maps

**Strengths:** Ubiquitous, fast, reliable, strong transit data, accessible routes for some transit journeys, excellent search.

**Weaknesses for this job:** Access attributes are inconsistent; “wheelchair accessible” is often a binary; route-level slope, surface, curb, and elevator detail is missing; live barrier reports are not accessibility-specific; the interface is not designed for low-vision or cognitive load first.

**What to borrow:** Map reliability, search, transit integration, saved places, offline maps.

**What not to copy:** Generic map UI, hidden access settings, “accessible” as a checkbox.

### Wheelmap

**Strengths:** Crowdsourced wheelchair accessibility for places; simple traffic-light system; global mission.

**Weaknesses:** POI-level, not route-level; community data can be stale; limited sensory, vision, and stroller needs; not a navigation product.

**What to borrow:** Community contribution, simple access categories, open-data ethos.

**What not to copy:** Binary accessibility labels without provenance.

### AccessAble

**Strengths:** Detailed venue access guides, trusted by venues, strong written detail, photos, staff awareness.

**Weaknesses:** Static guides; not a routing engine; coverage depends on partnerships; not built for live changes.

**What to borrow:** Detail depth, “what to expect” writing, verification dates, venue relationships.

**What not to copy:** PDF-like information architecture.

### SoundPrint

**Strengths:** Noise measurement, venue sound levels, useful for sensory-sensitive users.

**Weaknesses:** Single attribute; not journey planning; no routing or live barriers.

**What to borrow:** Sensory data collection, venue ratings, community measurements.

**What not to copy:** Treating noise as a standalone score without context.

### Be My Eyes

**Strengths:** Human connection, live assistance, trust, accessibility-first brand.

**Weaknesses:** Reactive; not a navigation or access-data product.

**What to borrow:** Human support model, community generosity, clear voice.

**What not to copy:** On-demand volunteer dependency as the core loop.

### Citymapper / Transit

**Strengths:** Excellent multimodal navigation, clear guidance, live arrivals, personality.

**Weaknesses:** Accessibility is not the organizing principle; step-free and elevator data can be incomplete; not designed for sensory or fatigue needs.

**What to borrow:** Turn-by-turn clarity, modal switching, live status, confident wayfinding.

**What not to copy:** Speed-first routing that ignores access cost.

### B2B audit providers

**Strengths:** Deep expertise, compliance knowledge, trusted reports.

**Weaknesses:** Expensive, periodic, static, disconnected from daily user journeys.

**What to borrow:** Audit rigor, standards, reporting.

**What not to copy:** One-off PDFs as the end product.

## 1.5 Review mining: what users complain about

Across public reviews and product pages, recurring themes in accessible navigation and venue discovery include:

- “Accessible” is undefined. A venue says it is accessible, but there is a step, a narrow door, or no accessible toilet.
- Lifts are broken with no warning.
- Routes are technically step-free but exhaustingly long or steep.
- Construction and temporary barriers appear without updates.
- Maps do not show benches, toilets, or places to rest.
- Sensory needs are ignored: noise, crowding, lighting, smells.
- Apps are not usable with screen readers, large text, or switch control.
- Data is stale; “verified” dates are missing.
- Reviews are written by non-disabled people who do not notice the barriers.

**Product requirements derived from these complaints:**

- Show **provenance and freshness** for every access attribute.
- Make **live barrier reporting** a first-class loop.
- Model **effort**, not just distance and time.
- Support **multiple access profiles**, not one disability toggle.
- Include **rest, toilet, and sensory** information.
- Make the app itself **fully accessible**.
- Never hide safety-critical information behind a paywall.

## 1.6 Positioning

### Positioning statement

For disabled people, caregivers, parents, and anyone whose body makes the built environment harder to navigate, **Throughline** is a route planner that finds a way through the city using verified, live access data. Unlike general maps that treat accessibility as a setting, Throughline makes access the route.

### Competitive frame

|  | Destination-first | Body-first |
|---|---|---|
| **Static data** | Google Maps, Apple Maps | AccessAble, Wheelmap |
| **Live/route-level** | Citymapper, Transit | **Throughline** |

### Unique value proposition

> **Access is the route.**  
> Throughline plans journeys around your body, your energy, and the real world — with verified step-free paths, live barrier alerts, and guidance you can actually use.

### Brand promise

> **No surprises. No workarounds. No phone calls ahead.**

## 1.7 Inspiration references

These are references for craft and positioning, not templates to copy:

- **London Underground / TfL wayfinding** — clarity under complexity; bold lines, unambiguous symbols.
- **Massimo Vignelli’s NYC subway map** — information design as civic infrastructure.
- **Otl Aicher’s Munich Olympics pictograms** — accessible symbols with personality.
- **Apple Maps / Citymapper** — turn-by-turn confidence and live status.
- **Wheelmap / AccessAble** — community and venue detail.
- **Be My Eyes** — warmth and human trust.
- **Material 3 Expressive** — purposeful shape and motion, used sparingly.
- **Apple Liquid Glass** — layered controls, used only where contrast is preserved.
- **The Little Book of Accessibility** and WCAG 2.2 — standards as design material.

**What we will not look like:** medical portals, charity brochures, government forms, generic Material cards, purple gradients, 3D blobs, inspiration porn, or “superhero” narratives.

## 1.8 Market opportunity and bottom-up sizing

A top-down “accessibility app market” number would be misleading. The more useful model is bottom-up, city by city.

### Illustrative London model

| Assumption | Value | Rationale |
|---|---:|---|
| London population | 8.9M | Greater London |
| Adults 18+ | ~7.2M | Approximate |
| People with a significant access need | 16% | WHO disability prevalence, used as a directional proxy |
| Adults with a mobility, sensory, or temporary access need | ~35% | Includes disability, ageing, injury, pregnancy, caregiving |
| Smartphone navigation users for unfamiliar journeys | 20% | Conservative adoption |
| Willing to pay for Plus | 3% | In line with freemium conversion benchmarks; to be tested |
| Annual Plus ARPU | £30 | Blended monthly/annual |
| **Illustrative London consumer revenue** | **~£450k/year** | 7.2M × 35% × 20% × 3% × £30 |
| **B2B pilot revenue** | **~£150k–£300k/year** | 20 venues × £7.5k + 3 borough pilots |

This is not a forecast. It is a planning model to test pricing, coverage, and B2B mix. The launch plan deliberately starts with one city so that unit economics can be measured rather than guessed.

### Expansion logic

- Prove the access graph and trust loop in London.
- Replicate the operating model in Manchester, Amsterdam, New York, and Toronto through local audit partners.
- Grow B2B revenue faster than consumer revenue by selling continuous access intelligence to cities, venues, transit operators, and universities.
- Use B2B revenue to keep core consumer navigation free.

---

# 2. Product strategy

## 2.1 Vision

> A world where every body can move through the city with confidence.

## 2.2 Mission

> Map the real world of access — street by street, lift by lift, bench by bench — and turn it into routes people can trust.

## 2.3 Product principles

1. **Access is the route, not a filter.** The entire routing model is built around access profiles.
2. **Show your evidence.** Every attribute has a source, a date, and a confidence level.
3. **Design for the edges.** If it works for a power wheelchair user with low vision and fatigue, it works for everyone.
4. **Reduce cognitive load.** One decision at a time; plain language; no jargon.
5. **Respect the user’s expertise.** Disabled people are the primary experts, not test subjects.
6. **Never monetize safety.** Core access navigation is free.
7. **Calm, not clinical.** Warm, precise, human; no pity, no inspiration.
8. **Progressive disclosure.** Show the essential route first; details on demand.
9. **Fail safely.** When data is missing, say so; offer a human fallback.
10. **Build with, not for.** Co-design, compensate, and credit the community.

## 2.4 Target audience

### Primary audiences

1. **Mobility-aid users** — manual and power wheelchair users, mobility scooter users, cane/walker users, people with chronic pain, fatigue, or temporary injury.
2. **Parents and caregivers** — parents with strollers, caregivers pushing wheelchairs or trolleys, people supporting an older relative.
3. **Older adults** — people who need benches, smooth surfaces, clear signage, and confidence.
4. **Sensory-sensitive and neurodivergent people** — autistic people, people with ADHD, PTSD, migraine, or sensory processing differences who need quiet, predictable routes.
5. **Low-vision and blind people** — people who need audio, haptic, and high-contrast guidance.

### Secondary audiences

- Visitors and tourists with access needs.
- Pregnant people and people with temporary injuries.
- Delivery workers and people with trolleys.
- Event organizers and venue staff.
- City accessibility officers, transport planners, and university estates teams.

### Not the target

- General consumers who just want the fastest route. Throughline can serve them, but it is not designed to beat Google Maps on generic navigation.
- People looking for medical advice or disability benefits.
- People who want a social network or a feed.

## 2.5 Personas

### Persona 1 — Amara, 34, power wheelchair user

**Context:** Works in central London, lives in Hackney, commutes by bus and train. Uses a powered wheelchair. Tech-comfortable. Active in disability advocacy.

**Goals:**
- Get to new places without calling ahead.
- Know which stations have working lifts.
- Find accessible toilets and places to charge her chair.
- Avoid cobblestones, steep ramps, and narrow pavements.

**Frustrations:**
- “Accessible” listings that mean “someone can carry you up the steps.”
- Broken lifts with no warning.
- Routes that are technically step-free but add 40 minutes.
- Apps that are unusable with her phone mount and limited hand mobility.

**Jobs to be done:**
- “When I’m going somewhere new, I want to know the route works before I leave, so I don’t waste a journey or rely on strangers.”
- “When a lift breaks, I want an alternative now, not a customer service number.”

**Success:** She plans a Saturday trip to a new gallery in under two minutes and arrives without a single detour.

### Persona 2 — Daniel, 41, parent of a toddler

**Context:** Lives in south London. Often takes his 2-year-old out on weekends. Uses a pushchair. His partner has a temporary ankle injury.

**Goals:**
- Find step-free routes with lifts.
- Know where the toilets and changing facilities are.
- Find places with space, low crowds, and somewhere to sit.
- Avoid stairs and narrow tube platforms.

**Frustrations:**
- “Buggy-friendly” places that have a step at the door.
- Crowded stations with no lift.
- Apps that don’t show whether a toilet has a changing table.
- Plans that fall apart because a venue is too loud or cramped.

**Jobs to be done:**
- “When I have a free morning with my toddler, I want a low-effort plan that won’t end in a meltdown — mine or his.”
- “When my partner is injured, I want routes that work for both of us.”

**Success:** He finds a 90-minute outing with a step-free route, a toilet, and a bench within five minutes.

### Persona 3 — Margaret, 72, walker user with low vision

**Context:** Retired, lives alone, uses a walker. Has age-related macular degeneration. Confident with her phone but needs large text and clear audio.

**Goals:**
- Walk to the shops and GP safely.
- Know where she can rest.
- Avoid uneven pavements and poorly lit streets.
- Get clear, spoken directions.

**Frustrations:**
- Small text and low-contrast interfaces.
- Apps that assume she can see the map.
- Routes that are too long without benches.
- Fear of falling.

**Jobs to be done:**
- “When I need to go out, I want a route with places to rest and clear spoken directions, so I can keep my independence.”
- “When it gets dark, I want to know the route is well lit.”

**Success:** She completes a 20-minute walk to the pharmacy with two bench stops and no anxiety.

### Persona 4 — Jay, 29, autistic and sensory-sensitive

**Context:** Works remotely, avoids crowded trains, plans life around sensory load. Uses noise-cancelling headphones.

**Goals:**
- Find quieter routes and low-stimulation places.
- Know where the exits are.
- Avoid surprise crowds, loud music, and harsh lighting.
- Plan recovery time.

**Frustrations:**
- “Accessible” usually means mobility only.
- Maps don’t show noise or crowding.
- Venue photos are taken when empty; reality is chaotic.
- Apps with constant notifications and bright animations.

**Jobs to be done:**
- “When I need to go somewhere, I want to choose a route and a time that won’t overwhelm me.”
- “When I arrive, I want to know where I can retreat.”

**Success:** Jay plans a library visit at a quiet time and finds a low-sensory corner without leaving early.

### Persona 5 — Priya, 38, city accessibility officer

**Context:** Works for a London borough. Responsible for accessible streets, event planning, and complaints. Has a small budget and no real-time data.

**Goals:**
- Understand where barriers are concentrated.
- Prioritize fixes with evidence.
- Respond to resident reports.
- Demonstrate progress to elected officials.

**Frustrations:**
- Audits are expensive and out of date immediately.
- Complaints arrive through multiple channels.
- No view of how people actually move.
- Data is not comparable across sites.

**Jobs to be done:**
- “When I plan next year’s budget, I want to know which barriers disabled residents report most often and where.”
- “When a lift breaks, I want to know how many journeys it affects.”

**Success:** She uses Throughline’s dashboard to prioritize three intersections and reports a 30% reduction in related complaints.

## 2.6 Jobs-to-be-done

### Functional jobs

- Plan a route that fits my access needs.
- Know whether a place is genuinely accessible.
- Avoid stairs, steep slopes, broken lifts, and inaccessible entrances.
- Find toilets, benches, rest areas, and quiet spaces.
- Navigate with visual, audio, and haptic guidance.
- Report a barrier so others don’t hit it.
- Share my live route with someone I trust.

### Emotional jobs

- Feel confident instead of anxious.
- Preserve independence and dignity.
- Avoid having to explain or justify my needs.
- Reduce the mental load of planning.
- Feel seen by the product.

### Social jobs

- Meet friends without being the reason the plan fails.
- Take my family out without a logistics crisis.
- Participate in city life without being treated as an exception.

## 2.7 Value proposition by audience

| Audience | Value |
|---|---|
| Wheelchair/mobility-aid users | Verified step-free routes, lift status, surface/gradient detail, accessible toilets |
| Parents/caregivers | Stroller-friendly routes, changing facilities, space, rest points |
| Older adults | Benches, smooth surfaces, large type, voice guidance, low-anxiety routing |
| Sensory-sensitive users | Quiet routes, low-crowd times, lighting/noise info, exit plans |
| Low-vision/blind users | Audio/haptic navigation, high contrast, screen-reader-first design |
| Cities/venues | Continuous access data, audit dashboard, prioritized fixes, compliance evidence |

## 2.8 Business model detail

### Free tier

- Route planning with one access profile.
- Verified place details.
- Live barrier reports.
- Report a barrier.
- Share live route.
- One saved route.
- Basic map.
- Safety features.

### Throughline Plus

- Unlimited access profiles.
- Offline city packs.
- Multi-stop trips.
- Voice-first guidance.
- Crowd and weather forecasts.
- Unlimited saved routes.
- Priority rerouting when a barrier appears.
- Access history and trip notes.
- Early access to new cities.

### B2B

- **Venue audit:** entrance, circulation, toilets, seating, lighting, noise, staff awareness, evacuation.
- **Corridor audit:** pavements, crossings, gradients, obstructions, lighting, rest points.
- **Campus audit:** buildings, routes, transport links, wayfinding.
- **Event audit:** temporary layouts, accessible routes, toilets, viewing areas, emergency plans.
- **API:** access attributes and routing for third-party apps.
- **Dashboard:** reports, trends, heatmaps, resolution status, re-audit reminders.

### Pricing logic

- Consumer price is deliberately low: access is not a luxury, and disabled people already face extra costs.
- B2B pricing reflects the value of continuous data and compliance evidence.
- No ads; no sale of personal location data.
- Sponsorships are clearly labelled and cannot alter route rankings.

## 2.9 Launch strategy

### Why London

- Dense, walkable, complex, and highly visited.
- Strong public transport with step-free gaps.
- Active disability community and advocacy organizations.
- 32 boroughs with varied accessibility data.
- English-language launch reduces localization cost.
- Strong venue and city partnership potential.

### Launch coverage

- 10 corridors across 6 boroughs.
- 500 verified places.
- 3 profiles: step-free, stroller, low-sensory.
- 1,000 verified barriers.
- 50 accessible toilets, 100 benches, 40 lifts.
- **120 km of verified route segments** at launch, focused on the 10 corridors rather than the whole city.

### Supply strategy

- In-house access audit team of 2.
- 20 paid community auditors.
- Partnerships with disability charities.
- Venue self-serve audit later.
- Open data ingestion from TfL, boroughs, OpenStreetMap.
- Human verification before publishing.

### Demand strategy

- Lived-experience advisory panel.
- Launch with 10 “Access Lines” — curated accessible days out.
- Partnerships with disability influencers, charities, parenting groups, and older-adult networks.
- PR angle: “The app that tells you if the lift is actually working.”
- B2B pilot with 3 boroughs and 10 venues.
- Waitlist for other cities.

## 2.10 Risks and mitigations

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Access data is wrong or stale | High | High | Verification dates, confidence levels, live reports, “report an issue,” human audit cadence |
| Liability if a route is unsafe | Medium | High | Clear terms, safety disclaimers, emergency fallback, insurance, conservative routing, no guarantee of accessibility |
| Community reports are abused | Medium | Medium | Rate limits, verification, moderation, photo evidence, trust scores |
| Map/routing costs | High | Medium | Start with 10 corridors, self-host Valhalla, offline bundles, MapLibre fallback |
| Low willingness to pay among disabled users | Medium | High | Free core, low Plus price, B2B revenue, grants, partnerships |
| B2B sales cycle is slow | High | Medium | Pilot pricing, city innovation budgets, venue networks |
| App itself is inaccessible | Medium | High | Co-design, WCAG 2.2 AA, screen-reader testing, switch access, user testing |
| Brand feels clinical or charity-like | Medium | High | Wayfinding modernism, lived-experience review, no pity imagery |
| Privacy concerns | Medium | High | Location minimization, no ads, no data sale, transparent permissions |
| Legal/regulatory changes | Low | Medium | Monitor EAA/ADA/UK Equality Act, build audit evidence |

## 2.11 Success definition

### North Star metric

**Verified accessible trips completed per weekly active user.**

A “verified accessible trip” is a completed navigation session where:

- The user’s access profile was applied.
- The route used at least one verified access attribute.
- The user reached the destination.
- No unresolved “route failed” report was filed.

### Guardrail metrics

- Serious safety incidents: zero.
- Routes with a verified barrier report: under 2%.
- App crash-free sessions: 99.7%+.
- Accessibility audit: WCAG 2.2 AA, with AAA text contrast where possible.
- Data freshness: 90% of published segments verified within 90 days.

---

# 3. Brand identity

## 3.1 Name and tagline

**Name:** Throughline  
**Tagline:** Every body has a way through.

### Why the name

- A “throughline” is a continuous line that connects a story. In this product, it is also a continuous accessible route through a fragmented city.
- It suggests narrative, continuity, and dignity — not charity.
- It works as a verb in product language: “Find your throughline.”
- It is distinct from generic map names and does not reduce the product to wheelchairs.

**Working-name caveat:** Trademark, domain, and App Store clearance required before brand lock. Alternative candidates: **Kerb**, **Passage**, **Wayline**, **Openline**.

### Why the tagline

“Every body has a way through” is a double meaning:

- **Every body** — every person, every type of body.
- **A way through** — a route, but also a way to participate in city life.

It is confident, inclusive, and not pitying. It does not say “overcoming barriers” or “special needs.”

## 3.2 Brand idea

> **The continuous line.**

The brand is built around a single line that adapts to the city:

- It bends around obstacles.
- It bridges gaps.
- It continues.
- It never breaks.

This line becomes the logo, the map route, the progress indicator, and the motion language.

## 3.3 Brand personality

| Trait | What it means | What it does not mean |
|---|---|---|
| Calm | Clear, uncluttered, confident | Cold, clinical, slow |
| Exact | Specific, evidence-based, honest about uncertainty | Pedantic, jargon-heavy |
| Candid | Says what is known and unknown | Blunt, negative |
| Warm | Human, respectful, on the user’s side | Cute, patronizing |
| Quietly defiant | Challenges inaccessible defaults | Angry, preachy |
| Premium | Considered, durable, beautifully made | Luxury, exclusivity |

### Voice principles

- **Direct:** “Step-free entrance on the north side.”
- **Specific:** “Lift out of service. Use the bus 55 to Oxford Circus.”
- **Honest:** “We don’t have verified data for this entrance yet.”
- **Respectful:** “Disabled people,” not “the disabled” or “special needs.”
- **No inspiration:** Never “brave,” “inspiring,” “overcoming,” or “suffering.”
- **No euphemism:** “Accessible toilet,” not “facilities.”
- **No hype:** No “unlock,” “secret,” “hidden gem,” “adventure awaits.”
- **Plain language:** Short sentences. Common words. No jargon unless explained.

### Copy examples

| Context | Copy |
|---|---|
| Welcome | “The city is not equally easy for every body. Throughline finds the way through.” |
| Route found | “Step-free to the door. One lift. Two benches.” |
| Lift outage | “Lift out of service at Green Park. We found a step-free route via Westminster.” |
| Unknown data | “Not verified yet. We’ll show you what we know, and what we don’t.” |
| Empty state | “No verified route here yet. Tell us where you need to go and we’ll prioritize it.” |
| Report success | “Thanks. Your report is now helping the next person.” |
| Paywall | “Keep access open. Go Plus for offline maps and multi-stop trips.” |
| Error | “We couldn’t calculate a route. Your settings are safe. Try again or call the venue.” |

### Words we use

- Route, step-free, access, verified, barrier, lift, entrance, surface, gradient, rest point, quiet, low-sensory, confidence.
- “People with access needs” when speaking broadly.
- “Disabled people” as the default identity-first term in the UK context.
- “You” and “your” — direct, personal.

### Words we avoid

- Handicapped, special needs, differently abled, wheelchair-bound, confined to a wheelchair.
- Brave, inspiring, suffering, victim, normal.
- Unlock, secret, hidden gem, adventure, bucket list, must-see.
- “We’re changing the world” — show, don’t claim.

## 3.4 Visual identity direction

**Concept:** **Wayfinding modernism.**

A fusion of civic transport signage, editorial cartography, and tactile street materials. The interface should feel like a beautifully designed station map: bold, legible, calm, and trustworthy.

### Visual references

- London Underground line diagrams.
- Swiss rail timetables.
- Otl Aicher’s pictograms.
- Massimo Vignelli’s subway maps.
- Architectural section drawings.
- Tactile paving patterns.
- High-contrast print design.

### What makes it distinctive

- **Signal yellow** used as a functional accent, not decoration.
- **Thick route lines** and oversized directional arrows.
- **Editorial typography** with a warm, human tone.
- **Axonometric street sections** instead of generic illustrations.
- **Visible verification stamps** — data as a design element.
- **No medical blue, no soft pastel gradients, no “helping hand” imagery.**

## 3.5 Logo concept

### Wordmark

- Set in **Atkinson Hyperlegible Bold** or a custom cut with slightly widened apertures.
- Lowercase “throughline” for warmth, or title case for confidence.
- The “th” can be joined by a continuous line that extends into the route mark.
- Minimum size: 96 px wide on screen; 24 mm in print.

### Symbol

A single continuous line that:

1. Enters from the left.
2. Curves around a rectangular “block” (the city).
3. Bridges a gap with a **signal-yellow arc**.
4. Ends in a solid dot (the destination).

The mark reads as a route, a “T,” and a line that does not break. It can be animated: the line draws, the bridge appears, the dot lands.

### App icon

- Background: **Ink #0B1F2A**.
- Route line: **Paper #F7F3EA**, 12% of icon width.
- Bridge arc: **Signal #F2C94C**.
- Destination dot: **Signal #F2C94C**.
- Optional subtle tactile-paving dot grid at 4% opacity.
- No text, no wheelchair symbol, no heart, no puzzle piece.
- Must work at 16 px and in monochrome.
- iOS: support dark, tinted, and clear variants.
- Android: adaptive icon with 66% safe zone.

### Brand applications

- Splash: line draw animation on Ink.
- App Store screenshots: high-contrast route cards, verified stamps, large type.
- Social: route diagrams with one bold statement; no stock photos of disabled people looking inspirational.
- Print: audit reports as field guides with signal-yellow tabs.
- Merch: tote with “Every body has a way through.”; enamel pin of the route mark.

## 3.6 Colour system

### Light theme

| Token | HEX | Use | Contrast note |
|---|---|---|---|
| `canvas` | `#F7F3EA` | App background | Warm paper, not pure white |
| `surface` | `#FFFFFF` | Cards, sheets | |
| `surfaceRaised` | `#F0EADD` | Secondary surfaces | |
| `ink` | `#0B1F2A` | Primary text, icons | 15.8:1 on canvas |
| `inkSoft` | `#334A56` | Secondary text | 8.2:1 on canvas |
| `muted` | `#5A6A72` | Tertiary text | 5.2:1 on canvas |
| `line` | `#D8D2C4` | Borders, dividers | |
| `signal` | `#F2C94C` | Primary accent, focus, route highlight | Pair with ink; never white text |
| `signalDeep` | `#C99A16` | Hover/pressed states | |
| `teal` | `#0E6B6B` | Primary action, verified states | 5.9:1 on paper |
| `tealDeep` | `#084C4C` | Pressed, dark text on teal? | |
| `coral` | `#D95D39` | Alerts, barriers | 4.2:1 on paper; use large text/icons; coralDeep for small text |
| `coralDeep` | `#A63D22` | Error text, destructive | 6.4:1 on paper |
| `sky` | `#D6E8E6` | Info backgrounds | |
| `success` | `#1F6B4A` | Success text/icons | 6.1:1 on paper |

### Dark theme

| Token | HEX | Use |
|---|---|---|
| `canvas` | `#07141B` | Background |
| `surface` | `#0E222C` | Cards |
| `surfaceRaised` | `#16313C` | Sheets, elevated surfaces |
| `ink` | `#F4EFE5` | Primary text |
| `inkSoft` | `#D6DCD8` | Secondary text |
| `muted` | `#A8B4B7` | Tertiary text |
| `line` | `#28424B` | Borders |
| `signal` | `#F2C94C` | Accent |
| `teal` | `#6FB7B4` | Primary action |
| `coral` | `#F08A6A` | Alerts |
| `sky` | `#12343D` | Info backgrounds |
| `success` | `#6FCF97` | Success |

### Colour rules

- **70% neutral, 20% ink/teal, 8% signal, 2% coral.**
- Signal yellow is for **action, focus, route, and verified emphasis** — not large backgrounds.
- Coral is for **alerts and barriers**, never for decoration.
- No gradients except functional map scrims and route glow. No purple-blue gradient branding.
- Never use colour alone to communicate status. Pair with icon, label, and pattern.
- Test all combinations with WCAG contrast tools and real users with low vision/color blindness.

## 3.7 Typography

### Typefaces

| Role | Typeface | Why |
|---|---|---|
| Display | **Fraunces** (600) | Editorial warmth, character, premium feel; used at 28 px+ only |
| UI/body | **Atkinson Hyperlegible Next** (400, 500, 700) | Designed for low vision; distinct letterforms; highly legible |
| Data/metadata | **IBM Plex Mono** (400, 500) | Clear numbers, timestamps, distances, verification codes |

**Fallbacks:** system UI (`-apple-system`, `Roboto`) if custom fonts fail. Bundle fonts locally; do not fetch at runtime.

### Type scale

| Style | Size / line height | Weight | Use |
|---|---|---|---|
| Display XL | 48 / 52 | Fraunces 600 | Welcome, major moments |
| Display L | 40 / 44 | Fraunces 600 | Screen titles |
| Display M | 32 / 38 | Fraunces 600 | Section heroes |
| Heading L | 28 / 34 | Atkinson 700 | Page titles |
| Heading M | 24 / 30 | Atkinson 700 | Card titles |
| Heading S | 20 / 26 | Atkinson 700 | Section headers |
| Body L | 18 / 28 | Atkinson 400 | Long-form “what to expect” |
| Body M | 16 / 24 | Atkinson 400 | Default body |
| Body S | 14 / 20 | Atkinson 400 | Secondary text |
| Label | 14 / 18 | Atkinson 700 | Buttons, tabs, chips |
| Caption | 12 / 16 | Atkinson 400 | Metadata, legal |
| Mono | 13 / 18 | Plex Mono 500 | Access score, distance, timestamps |

### Type rules

- Minimum body size: 16 px. Never smaller than 12 px for non-essential metadata.
- Support system dynamic type up to **200%** without truncation of critical information.
- Line length: 45–70 characters on mobile; 65–80 on tablet.
- Use tabular numerals for distance, time, score, and price.
- Avoid all-caps for long text; use for short labels with letter-spacing 0.04em.
- Display type is never used for critical instructions.

## 3.8 Layout and grid

- **Base unit:** 4 px. **Spacing scale:** 4, 8, 12, 16, 20, 24, 32, 40, 48, 64.
- **Mobile margins:** 20 px; 24 px on larger phones.
- **Tablet margins:** 32 px; 12-column grid; max content width 720 px.
- **Cards:** full-width within margins; internal padding 16–20 px.
- **Section spacing:** 32 px between major sections; 12–16 px between related items.
- **Touch targets:** minimum 48 × 48 px, 8 px separation.
- **Safe areas:** respect notches, home indicators, and Android gesture bars.
- **Reading order:** visual order must match screen-reader order.

## 3.9 Iconography

- **Grid:** 24 × 24 px; 2.5 px stroke; rounded caps and joins.
- **Style:** bold, geometric, high contrast; based on transit pictograms.
- **Filled variants** for active/selected states; outline for default.
- **Custom access icons:**
  - Step-free entrance
  - Stairs
  - Lift
  - Escalator
  - Ramp
  - Gradient/slope
  - Surface (smooth, cobbled, gravel, uneven)
  - Curb cut
  - Accessible toilet
  - Changing table
  - Bench/rest point
  - Quiet/low-sensory
  - Lighting
  - Crowd level
  - Hearing loop
  - Tactile paving
  - Service animal
  - Wide entrance
  - Parking bay
  - Temporary barrier
- **Map symbols:** route line, origin, destination, verified pin, alert pin, rest point, toilet, lift.
- **Do not use:** wheelchair symbol as a decorative logo, puzzle pieces, hearts, hands, generic “accessibility” person icon.

## 3.10 Illustration and photography

### Illustration

- **Style:** axonometric street sections, route diagrams, and tactile maps.
- **Palette:** ink, paper, signal yellow, teal; 2–3 colours maximum.
- **Subjects:** curb cuts, slopes, lift lobbies, pavement widths, crossing layouts, bench placement, entrance thresholds.
- **Purpose:** explain access, not decorate.
- **No:** cartoon disabled people, inspirational imagery, medical diagrams, 3D blobs.

### Photography

- Documentary, natural light, real places.
- Show people using the environment, with consent and dignity.
- Prioritize environmental detail: door widths, handrails, tactile paving, lift buttons, seating.
- No stock “wheelchair user looking at horizon” imagery.
- Credit photographers and participants.
- Provide alt text for every image.

## 3.11 Motion, sound, and haptics

### Motion principles

- **Directional:** motion follows the route (left, right, forward).
- **Purposeful:** every animation explains a change; no decorative loops.
- **Calm:** 180–280 ms for UI; 600 ms for route draw; no bounce.
- **Respectful:** honour “Reduce Motion”; replace movement with crossfades.
- **Never disorienting:** no parallax on maps, no zooming backgrounds, no autoplay video.

### Signature motions

- **Route draw:** the access line draws from origin to destination in 600 ms, with a soft signal-yellow pulse at verified segments.
- **Lift status change:** a small “switch” animation, paired with a text label.
- **Barrier alert:** a coral pulse on the map, paired with haptic warning.
- **Arrival:** the destination dot lands with a single soft haptic; no confetti.
- **Screen transitions:** map-first, content slides up; 240 ms ease-out.

### Sound

- Optional voice guidance, generated on-device or streamed.
- Spoken directions are concise: “In 40 metres, turn right. Step-free.”
- No UI sounds by default; respect silent mode.
- Audio ducking for music/podcasts.
- Captions and transcripts for all audio.

### Haptics

- **Light:** selection, toggle, save.
- **Medium:** turn cue, barrier warning.
- **Heavy:** arrival, emergency confirmation.
- **Patterns:** left turn = two short pulses; right turn = one long pulse; wrong direction = three quick pulses.
- **Respect system haptics settings; always pair with visual/audio.**

## 3.12 Accessibility as brand

Accessibility is not a compliance layer. It is the visual and interaction language.

- High contrast by default.
- Large type by default; dynamic type supported.
- Clear focus states: 3 px signal-yellow ring with 2 px ink outline.
- No hover-only or gesture-only actions.
- All controls reachable by screen reader, switch control, and voice control.
- Plain language.
- No time-limited interactions.
- Colour-blind safe palette; patterns and labels supplement colour.
- Reduced motion and reduced transparency modes.
- Captions/transcripts for audio.
- Consistent navigation and back behaviour.
- Error prevention and recovery.

## 3.13 Brand do/don’t

| Do | Don’t |
|---|---|
| Use bold route lines and clear symbols | Use thin, decorative line art |
| Show verification dates and sources | Claim “fully accessible” without evidence |
| Use real places and real detail | Use stock inspiration imagery |
| Use warm, direct language | Use pity, heroism, or jargon |
| Use signal yellow for action | Use yellow as a large background |
| Design for one-handed use | Rely on complex gestures |
| Respect the user’s expertise | Explain disability to disabled users |
| Make data uncertainty visible | Hide missing data behind a confident label |

# 4. Information architecture, navigation, and journeys

## 4.1 Sitemap

```text
App launch
├── Splash / session restore
├── Welcome (first run)
│   ├── Sign in
│   └── Create account / continue as guest
├── Onboarding
│   ├── 01 How do you move?
│   ├── 02 What makes a route work?
│   ├── 03 How should we guide you?
│   ├── 04 Anything else?
│   ├── 05 Location and notifications
│   └── First route suggestion
├── Root shell
│   ├── Plan (default)
│   │   ├── Search destination
│   │   ├── Recent / saved / quick destinations
│   │   ├── Access snapshot
│   │   ├── Route options
│   │   │   ├── Route detail / preview
│   │   │   └── Active navigation
│   │   ├── Place detail
│   │   └── Saved routes
│   ├── Map
│   │   ├── Search
│   │   ├── Filters / access layers
│   │   ├── Place detail
│   │   ├── Route preview
│   │   └── Report barrier
│   ├── Alerts
│   │   ├── Nearby alerts
│   │   ├── Alert detail
│   │   └── Report barrier
│   └── You
│       ├── Profile
│       ├── Access profiles
│       ├── Guidance settings
│       ├── Saved places
│       ├── Offline maps
│       ├── Trusted contacts
│       ├── Subscription
│       ├── Privacy and data
│       ├── Accessibility settings
│       ├── Help and support
│       └── About / legal
├── Global sheets
│   ├── Filters
│   ├── Access score explanation
│   ├── Share live route
│   ├── Report barrier
│   ├── End trip
│   ├── Permissions
│   └── Paywall
└── Web
    ├── Shared live route
    ├── Shared place / route
    └── B2B audit dashboard
```

## 4.2 Navigation model

### Root navigation

Four persistent destinations:

1. **Plan** — the default; destination-first route planning.
2. **Map** — spatial exploration and nearby access layers.
3. **Alerts** — live barriers and access updates.
4. **You** — personal settings, saved items, subscription, privacy.

**Why four, not five:** The product has a clear hierarchy. A central floating action button would compete with the search field and add visual noise. Route starts from a destination card, not a global “plus.”

### Bottom dock

- Height: 72 px + safe area.
- Background: `surface` with a 1 px `line` top border.
- Four items, each 56 px wide minimum.
- Icon: 24 px; label: 12/16 Atkinson 700.
- Default: `inkSoft`.
- Active: `teal` icon, `ink` label, and a 3 px signal-yellow bar above the icon.
- No pill background, no floating dock, no glass blur behind text.
- Haptic selection on tap.

### Active navigation

- Full-screen; dock hidden.
- Map occupies the top 52–58%; guidance card occupies the bottom.
- Top bar: close/end, route name, status (offline, GPS accuracy, battery saver).
- Persistent “Report” and “Help” actions.
- Back gesture opens “End trip?” confirmation, never silently exits.

### Sheets and modals

- Bottom sheets for filters, route details, place details, report forms, share, access score, and paywall.
- Full-screen modals for onboarding, active navigation, and report capture.
- Dialogs only for destructive confirmation or permission explanation.
- Android back closes the topmost sheet before navigating back.
- iOS swipe-down dismisses sheets; unsaved form data prompts confirmation.

### Guest mode

Users can:

- Complete onboarding.
- Search and preview routes.
- Start one route as a guest.
- View place details.

Users must create an account to:

- Save routes or places.
- Report a barrier.
- Share a live route.
- Subscribe.
- Sync across devices.

This reduces first-run friction while preserving trust and data quality.

## 4.3 Core user journeys

### Journey A — First run to first route

1. Install and open.
2. Welcome screen explains the promise in one sentence.
3. “Find a way through” starts onboarding.
4. Select movement profile (e.g., power wheelchair).
5. Select route needs (step-free, avoid slopes, accessible toilet, bench).
6. Select guidance mode (visual + voice + haptics).
7. Grant location “while using.”
8. See a nearby verified destination card: “Coffee, step-free, 12 min.”
9. Preview route: Access Score 94, one lift, two benches, accessible toilet at destination.
10. Start navigation.
11. Arrive; see “You arrived. 1 lift. 2 benches. Step-free.”
12. Prompt: “Save this route?” and “Create an account to keep your access profile.”

**Success:** first route started in under 2 minutes; first route completed in under 20 minutes.

### Journey B — Daily commute confidence

1. Open Plan; “Work” is a saved destination.
2. App checks live alerts: “Lift outage at Green Park.”
3. Shows two alternatives: “Step-free via Westminster, +8 min” and “Bus 55, +12 min.”
4. User selects the step-free route.
5. Navigation provides audio/haptic cues.
6. Arrival confirms the route and asks “Was this route step-free today?” with a one-tap confirmation.

**Success:** no phone calls, no platform surprise, no missed appointment.

### Journey C — Discover an accessible place

1. Open Map.
2. Turn on “Access layers”: toilets, benches, lifts, quiet places.
3. Tap a quiet café with a verified step-free entrance and accessible toilet.
4. View “What to expect”: door width, seating, noise level, lighting, staff awareness.
5. Tap “Route here.”
6. Preview and start.

**Success:** user finds a place they would not have risked visiting before.

### Journey D — Live reroute due to a barrier

1. User is navigating.
2. A verified report appears ahead: “Pavement closed — construction.”
3. App vibrates and announces: “Barrier ahead. Finding a step-free alternative.”
4. Route recalculates; new ETA shown.
5. User accepts or declines.
6. If accepted, navigation continues; original route is logged as blocked.

**Success:** reroute in under 5 seconds; no dead end.

### Journey E — Report a barrier

1. User taps “Report” on active navigation or Map.
2. Selects barrier type: broken lift, stairs, construction, surface, obstruction, inaccessible entrance, noise, lighting.
3. Camera opens; photo is optional but encouraged.
4. Location auto-fills; user can adjust.
5. Adds severity: “blocks my route” vs “inconvenient.”
6. Adds a short note.
7. Submits.
8. Sees “Thanks. This helps the next person.” and verification status.
9. After 2 independent confirmations, the barrier is published.

**Success:** report completed in under 45 seconds; published within 15 minutes if verified.

### Journey F — Share a live route

1. During navigation, tap “Share.”
2. Choose a trusted contact.
3. Choose duration: “Until I arrive” or “1 hour.”
4. Review message: “Amara is walking to the British Library. Step-free route. Live until 14:30.”
5. Send link.
6. Recipient opens web page without the app; sees live position, route, last updated, and call button.
7. Link expires automatically.

**Success:** recipient can see status without installing the app; no permanent location history.

### Journey G — Screen-reader onboarding

1. VoiceOver/TalkBack announces welcome heading and primary action.
2. Each onboarding card has a clear label, role, and state.
3. Profile selection uses radio buttons, not drag gestures.
4. Guidance test plays a short sample.
5. Map is not required to proceed.
6. Location permission rationale is read aloud.
7. First route is presented as a text summary first, map second.

**Success:** a blind user can complete onboarding and start a route without sighted assistance.

### Journey H — Subscribe to Plus

1. User taps a locked feature (e.g., offline city pack).
2. Paywall sheet explains free vs Plus.
3. Price displayed clearly, monthly/annual toggle.
4. 7-day free trial with reminder.
5. Purchase confirmed by App Store/Play.
6. Success haptic and “Plus is active.”
7. Restore purchases available.

**Success:** no dark patterns; cancellation instructions visible; entitlement syncs across devices.

## 4.4 Deep links

| Link | Destination |
|---|---|
| `throughline.app/place/:id` | Place detail |
| `throughline.app/route?from=...&to=...` | Route options |
| `throughline.app/alert/:id` | Alert detail |
| `throughline.app/share/:token` | Live route web page |
| `throughline.app/invite/:token` | Trusted contact invite |
| `throughline.app/org/:slug` | B2B organization landing |
| `throughline.app/corridor/:slug` | Verified corridor detail |

All links:

- Open the app if installed.
- Fall back to a mobile web page with the same core information.
- Respect privacy settings; expired share links show “This link has expired.”
- Never expose exact home/work locations in link previews.

## 4.5 State model

The app has five global states:

1. **Unauthenticated / guest** — can browse, preview, start one route.
2. **Authenticated / free** — can save, report, share, sync.
3. **Authenticated / Plus** — offline, multi-stop, advanced guidance.
4. **Offline** — saved routes and maps available; live alerts unavailable; reports queued.
5. **Degraded location** — GPS weak/denied; manual origin, map selection, and step list available.

Each state has explicit UI treatments; no feature silently disappears.

---

# 5. Design system

## 5.1 Design tokens

### Spacing

| Token | Value |
|---|---|
| `space.0` | 0 |
| `space.1` | 4 |
| `space.2` | 8 |
| `space.3` | 12 |
| `space.4` | 16 |
| `space.5` | 20 |
| `space.6` | 24 |
| `space.8` | 32 |
| `space.10` | 40 |
| `space.12` | 48 |
| `space.16` | 64 |

### Radii

| Token | Value | Use |
|---|---|---|
| `radius.xs` | 4 | Badges, small tags |
| `radius.sm` | 8 | Inputs, small buttons |
| `radius.md` | 12 | Chips, tiles |
| `radius.lg` | 16 | Buttons, compact cards |
| `radius.xl` | 20 | Cards, images |
| `radius.2xl` | 28 | Bottom sheets |
| `radius.full` | 999 | Pills, avatars |

### Borders

| Token | Value |
|---|---|
| `border.hairline` | 1 px `line` |
| `border.strong` | 2 px `ink` |
| `border.selected` | 2 px `teal` |
| `border.focus` | 3 px `signal` + 2 px `ink` outer ring |

### Elevation

| Token | Light mode | Dark mode |
|---|---|---|
| `elevation.0` | none | none |
| `elevation.1` | `0 1 2 rgba(11,31,42,.08)` | 1 px `line` |
| `elevation.2` | `0 8 24 rgba(11,31,42,.12)` | 1 px `line` + surfaceRaised |
| `elevation.3` | `0 16 48 rgba(11,31,42,.18)` | 1 px `line` + surfaceRaised |

**Rule:** Borders do most of the work. Shadows are reserved for sheets, sticky bars, and floating map controls. Cards use a 1 px border and no shadow by default.

### Opacity

| Token | Value |
|---|---|
| `opacity.disabled` | 38% |
| `opacity.scrim` | 48% |
| `opacity.pressed` | 12% |
| `opacity.hover` | 8% |
| `opacity.mapScrim` | 72% at bottom |

### Gradients

- No decorative gradients.
- Allowed: map bottom scrim (`transparent → rgba(7,20,27,.72)`), hero image scrim, barrier alert glow.
- Prohibited: purple/blue brand gradients, gradient buttons, gradient text.

### Motion

| Token | Value |
|---|---|
| `motion.instant` | 100 ms |
| `motion.fast` | 160 ms |
| `motion.base` | 240 ms |
| `motion.slow` | 320 ms |
| `motion.route` | 600 ms |
| `ease.standard` | `cubic-bezier(0.2, 0, 0, 1)` |
| `ease.enter` | `cubic-bezier(0.05, 0.7, 0.1, 1)` |
| `ease.exit` | `cubic-bezier(0.3, 0, 0.8, 0.15)` |

## 5.2 Components

### 5.2.1 Buttons

**Primary**

- Height 56 px; full-width in forms; radius 14.
- Fill `teal`; label `#FFFFFF`; label style 16/24 Atkinson 700.
- Icon optional, 20 px, 8 px gap.
- Pressed: scale 0.98, darken 8%, 100 ms.
- Focus: 3 px signal ring offset 2 px.
- Disabled: 38% opacity; no pointer events.
- Loading: replace icon with a 16 px line-draw spinner; label “Finding route…”.
- Haptic: light impact on press.

**Secondary**

- Same dimensions; `surface` fill; 1 px `ink` border; `ink` label.
- Used for “Preview route,” “Save,” “Not now.”

**Tertiary**

- Height 48; transparent; `teal` label; optional 20 px icon.
- Underline only for inline links, not buttons.

**Destructive**

- Text `coralDeep` on `surface`; 1 px `coralDeep` border.
- Filled destructive only for final confirmation (“Delete account,” “End and discard”).

**Icon button**

- 48 × 48; 24 px icon; radius 14; `surface` with 1 px border when over map.
- Tooltip and semantic label required.

### 5.2.2 Route card

Anatomy:

1. Route line thumbnail or map fragment (16:9, 160 px height).
2. Access Score badge (top-right overlay).
3. Title: “Step-free via Westminster.”
4. Metadata row: time, distance, number of lifts, benches.
5. Attribute pills: “No stairs,” “Lift,” “Toilet.”
6. Verification stamp: “Verified 2 days ago.”
7. Primary action: “Start.”
8. Secondary: “Preview.”

States: default, selected (2 px teal border), warning (coral), unavailable (muted + explanation), loading skeleton.

### 5.2.3 Place card

- 72 × 72 image thumbnail, radius 12.
- Name, category, distance.
- Access chips: step-free, toilet, quiet.
- Access Score.
- Verified date.
- Tap opens detail; long-press previews on map.

### 5.2.4 Alert card

- Coral left border 4 px.
- Icon: lift, construction, surface, entrance.
- Title: “Lift out of service — Green Park.”
- Detail: “Reported 12 min ago by 2 people.”
- Status: “Verified” / “Unverified.”
- Action: “See alternative.”

### 5.2.5 Inputs

- Height 56; radius 14; 1 px `line`; `surface` fill.
- Label above, 14/18 Atkinson 700; optional helper 12/16.
- Placeholder `muted`.
- Focus: 2 px `teal` border + 3 px signal focus ring.
- Error: 2 px `coralDeep`; error text below; icon.
- Character count only when limit is near.
- No floating labels.
- Search input: 52 height, leading search icon, trailing mic and clear; “Cancel” text appears when focused.

### 5.2.6 Chips and filters

- Height 40; radius 12; 1 px border; 12 px horizontal padding.
- Default: `surface`, `ink`; selected: `teal`, white; disabled: 38%.
- Leading icon 18 px; check icon when selected.
- Horizontally scrollable; never truncate labels.
- Filter sheet uses grouped sections with “Apply” sticky footer showing result count.

### 5.2.7 Segmented control

- Height 44; background `surfaceRaised`; radius 12.
- Selected segment: `surface`, 1 px `line`, 2 px teal indicator.
- Used for “Map / List,” “Month / Year,” “Visual / Voice.”

### 5.2.8 Bottom dock

- 72 px + safe area; 4 items.
- Top border 1 px.
- Active: signal-yellow 3 px bar above icon, teal icon, ink label.
- Inactive: muted icon and label.
- Labels always visible; no icon-only navigation.
- Badge on Alerts when a verified alert is nearby (max “9+”).

### 5.2.9 App bar

- 56 px height; transparent over map; `surface` on content screens.
- Back button 48 × 48; title 20/26 Atkinson 700; optional subtitle.
- Right actions max 2.
- On scroll, title fades in and a hairline border appears.

### 5.2.10 Bottom sheet

- Top radius 28; `surface`; scrim 48%.
- Handle: 40 × 4 px, `line`, centered, 8 px from top.
- Padding: 20 px horizontal; 16 px top; safe-area bottom.
- Max height 92%; scrollable content.
- Sticky footer for primary action.
- Dismissible by swipe unless unsaved form.
- Focus trap and screen-reader modal semantics.

### 5.2.11 Dialog

- Width 320; radius 20; padding 24.
- Title 20/26; body 15/22; actions stacked full-width on mobile.
- Used only for destructive confirmation, permission rationale, and critical errors.
- No nested dialogs.

### 5.2.12 Banner and toast

- Banner: full-width, `sky` background, 1 px border, 20 px icon, 14/20 text, action link.
- Toast: bottom above dock, `ink` background, `paper` text, radius 14, 4 s, single action.
- Never use toast for errors that require a decision.

### 5.2.13 Empty, loading, and error states

**Empty**

- Illustration: 160 × 120 line diagram.
- Title 20/26.
- Body 14/20.
- One primary action; optional secondary link.
- No “sad face” or cute mascot.

**Loading**

- Skeleton blocks in `surfaceRaised`, subtle pulse 1.6 s.
- For route calculation: step-by-step status (“Checking lifts…”, “Measuring gradients…”, “Verifying entrances…”).
- No full-screen spinner longer than 400 ms.

**Error**

- Icon + plain-language title.
- What happened, what to do.
- Primary “Try again”; secondary “Use offline route” or “Call venue.”
- Never blame the user.

### 5.2.14 Map pins

- Origin: 16 px teal dot with white ring.
- Destination: 36 px signal-yellow pin with ink icon.
- Verified place: 28 px ink circle with white icon and small teal check.
- Alert: 32 px coral diamond with white icon.
- Rest point: 24 px teal bench icon.
- Lift: 28 px square with lift icon; status ring (green/amber/coral).
- Selected pin scales 1.15 and lifts 2 px; haptic light.
- Clustering at zoom < 14; cluster shows count.

### 5.2.15 Access Score

- Circular badge, 56 px; number 18/22 Plex Mono 600; label “ACCESS” 9/12.
- Colour + text label: 90–100 “Excellent,” 75–89 “Good,” 60–74 “Fair,” below 60 “Limited.”
- Tap opens explanation sheet:
  - What the score measures.
  - Which attributes contributed.
  - What is missing or unverified.
  - How to improve the route.
- Never show a score without an explanation.

### 5.2.16 Attribute pills

- Icon + label + optional verification check.
- Height 32; radius 8; 1 px border.
- Verified: teal check; unverified: dotted border + “Unverified” label.
- Tap opens detail with source/date.

### 5.2.17 Verification stamp

- Small row: check icon, “Verified 3 days ago,” source type.
- Tap opens “How we know” sheet.
- If stale (>90 days), show amber dot and “May be out of date.”

### 5.2.18 Route step list

- Vertical list; 24 px icon column; 1 px connector line.
- Each step: instruction 16/24, distance 13/18 mono, access note.
- Current step highlighted with signal-yellow left bar.
- “Report an issue” at each step.

### 5.2.19 Elevation profile

- 80 px height; smooth area chart.
- Gradient bands: green <5%, amber 5–8%, coral >8%.
- Tap/drag shows gradient percentage and distance.
- Text summary always provided for screen readers.

### 5.2.20 Audio player

- Play/pause 48 px; waveform 24 bars; time mono; speed control; transcript button.
- Default off; user initiates.
- Captions/transcript always available.
- Respects audio ducking and background playback.

## 5.3 Component states matrix

| Component | Default | Pressed | Focused | Disabled | Loading | Error | Success |
|---|---|---|---|---|---|---|---|
| Primary button | Teal | Scale/darken | Signal ring | 38% | Line spinner | n/a | Check + label |
| Input | 1 px line | n/a | 2 px teal + ring | 38% | n/a | Coral border + text | Green check |
| Route card | Border | 2% darken | Signal ring | Muted | Skeleton | Coral banner | Verified stamp |
| Map pin | Standard | Scale | Ring | Hidden | n/a | Alert icon | Verified check |
| Chip | Outline | Pressed fill | Ring | 38% | n/a | n/a | Selected check |

---

# 6. Screen-by-screen specifications

## 6.0 Global shell

**Baseline device:** 393 × 852 pt (iPhone 15) and 360 × 800 dp (Android). All measurements scale with safe areas and text size.

**Screen margins:** 20 px.
**Bottom dock:** 72 px + safe area.
**Content bottom padding:** 24 px above dock.
**Background:** `canvas`.
**Status bar:** transparent; icons adapt to light/dark.

**Global behaviours**

- Pull-to-refresh only on Plan and Alerts; custom thin route line indicator, not a spinner.
- Haptic light on tab change.
- Screen-reader focus moves to the new screen title after navigation.
- All maps have a “List view” alternative.
- All images have alt text.
- All charts have text summaries.

## 6.1 Splash

**Purpose:** fast, confident launch; restore session; reinforce brand.

**Layout**

- Full-screen `ink` background.
- Centered route symbol, 88 × 88.
- Wordmark below, 32 px, `paper`.
- Tagline below, 14/20, `paper` at 72% opacity.
- No loading spinner.

**Motion**

- Route line draws in 600 ms.
- Signal bridge arc fades in at 300 ms.
- Destination dot lands at 600 ms with light haptic.
- Wordmark fades in at 400 ms.
- Total: 900 ms; proceed when session restore completes.

**States**

- Session restoring: keep animation; after 1.5 s show “Restoring your routes…” text.
- No network: proceed to cached Plan.
- Auth error: proceed as guest with a banner.

## 6.2 Welcome

**Purpose:** explain the product and start onboarding without a carousel.

**Layout (top to bottom)**

- Safe top.
- Top-right text button: “Sign in” (48 px).
- Hero illustration: 52% of screen height; axonometric street section with a continuous route line bridging a curb; ink/paper/signal.
- Bottom content panel:
  - Eyebrow: “ACCESS, MAPPED” in Plex Mono 12, letter-spacing 0.08em.
  - Title: “Every body has a way through.” Fraunces 40/44.
  - Body: “Find step-free routes, working lifts, quiet streets, and places that actually work for you.” 18/28.
  - Primary button: “Find a way through.”
  - Secondary text button: “I already have an account.”
  - Tertiary link: “Accessibility settings.”
  - Legal microcopy: “By continuing you agree to the Terms and Privacy Policy.” 12/16 muted.

**Interactions**

- Primary → onboarding.
- Sign in → auth sheet.
- Accessibility settings → text size, contrast, reduce motion, screen-reader test.
- No auto-advancing carousel.

**States**

- Reduced motion: static illustration; no route draw.
- Large text: hero shrinks to 38%; content scrolls.
- Screen reader: hero image has descriptive alt text; heading is first focus.

## 6.3 Onboarding

### 6.3.0 Structure

- Five steps + first route.
- Top bar: back arrow, progress “01 / 05” in Plex Mono, “Skip” text button.
- Progress is a row of five small route dots connected by a line; completed dots fill teal; current dot signal yellow.
- Bottom sticky primary button, 56 px, safe-area padding.
- Content scrolls above the button.
- Each step has a heading, short body, and selection controls.
- Selections persist locally; user can go back without losing them.

### 6.3.1 Step 01 — “How do you move?”

**Purpose:** establish the primary access profile.

**Layout**

- Heading: “How do you move?” 28/34.
- Body: “This shapes every route. You can add more profiles later.”
- Grid of 2-column option cards, 148 px height:
  - Manual wheelchair
  - Power wheelchair
  - Mobility scooter
  - Walker or rollator
  - Cane or crutches
  - Pushchair / stroller
  - No mobility aid
  - Prefer not to say
- Each card: custom icon 32 px, label 16/24, check circle top-right.
- Single select for primary profile.
- Below: text link “I use more than one — add another later.”

**Interaction**

- Tap selects; haptic light; check animates 160 ms.
- Continue enabled after selection.
- “Prefer not to say” still allows route planning with general access filters.

### 6.3.2 Step 02 — “What makes a route work?”

**Purpose:** capture access requirements beyond mobility.

**Layout**

- Heading: “What makes a route work?”
- Body: “Choose up to six. We’ll use these to score routes.”
- Scrollable chip groups:
  - **Mobility:** Step-free, avoid slopes, smooth surfaces, wide pavements, curb cuts, lifts, avoid stairs.
  - **Comfort:** Benches, accessible toilets, short walks, quiet streets, low crowds, shade.
  - **Sensory:** Low noise, soft lighting, no strong smells, predictable layout, quiet places.
  - **Vision:** Tactile paving, high contrast, audio guidance, clear crossings.
  - **Other:** Hearing loop, service animal friendly, parking, charging point.
- Chips 40 px height; selected teal with check.
- Counter: “3 of 6 selected.”
- If user selects more than six, the earliest selection is replaced with a toast: “Six is the maximum for now. Remove one to add another.”

**Interaction**

- Multi-select; haptic on each.
- “Why we ask” expandable explains data use.
- Continue enabled with at least one selection; “Skip for now” available.

### 6.3.3 Step 03 — “How should we guide you?”

**Purpose:** set output modalities.

**Layout**

- Heading: “How should we guide you?”
- Three large option cards:
  - **Visual** — bold map, large arrows, step list.
  - **Voice** — spoken directions, hands-free.
  - **Haptics** — turn patterns and alerts.
- Each card has a 48 px preview button: “Hear a sample,” “Feel a sample,” “See a sample.”
- Multi-select; defaults: Visual + Voice.
- Below: “Screen reader detected” banner if applicable, with “Use screen-reader optimised mode” toggle.
- Audio sample transcript visible below.

**Interaction**

- Sample voice: “In 40 metres, turn right. Step-free.”
- Haptic sample: two short pulses.
- Visual sample: animated arrow.
- Respect silent mode; voice sample only on tap.

### 6.3.4 Step 04 — “Anything else?”

**Purpose:** capture additional needs without forcing disclosure.

**Layout**

- Heading: “Anything else?”
- Body: “Optional. Only used to improve your routes.”
- Chips: low vision, blind, hard of hearing, Deaf, sensory sensitivity, chronic fatigue, chronic pain, cognitive load, service animal, temporary injury, pregnant, other.
- Text field: “Anything we should know?” 200 characters max, optional.
- Privacy note: “This stays private. It is never shown to other users.”
- “Prefer not to say” link.

**Interaction**

- Multi-select; optional.
- Continue always enabled.

### 6.3.5 Step 05 — Location and notifications

**Purpose:** permission with clear value exchange.

**Layout**

- Heading: “Find routes near you.”
- Map preview: 220 px, stylised, with a 400 m radius and 3 verified pins.
- Body: “Throughline uses your location while you navigate to find accessible routes and live barriers. We never sell it or show it to other users.”
- Primary: “Allow while using the app.”
- Secondary: “Choose a starting point instead.”
- Notification toggle: “Alert me when a saved route is blocked.” Default off.
- Link: “How we handle location.”

**Interaction**

- Native permission prompt only after tap.
- If denied: show manual origin picker; no dead end.
- If notifications denied: keep in-app alerts; explain.

### 6.3.6 First route suggestion

**Purpose:** deliver value immediately.

**Layout**

- Heading: “A first way through.”
- Subhead: “Based on your profile, near you.”
- Route card:
  - Map thumbnail with route line.
  - “Coffee, step-free” / “12 min · 650 m · Access 94.”
  - Attribute pills: no stairs, one bench, accessible toilet.
  - “Verified 2 days ago.”
- Primary: “Preview route.”
- Secondary: “Show another.”
- Tertiary: “I’ll explore on my own.”

**Interaction**

- Tapping “Preview” opens route preview.
- “Show another” cycles through 3 options with a 240 ms slide.
- Completion of onboarding triggers light success haptic.

## 6.4 Plan (Home)

**Purpose:** the default destination-first screen; answer “Where do you need to go?” with confidence.

**Layout (top to bottom)**

1. **Header** (64 px):
   - Left: “Plan a route” 28/34.
   - Right: settings icon (48 px) and profile avatar (40 px) — only one; choose avatar.
2. **Location row**:
   - Pin icon + “Current location” + chevron.
   - Tap opens location picker.
3. **Search field** (56 px):
   - Placeholder “Where to?”
   - Leading search icon; trailing mic.
   - Tap opens search screen.
4. **Quick destinations**:
   - Four chips: Home, Work, Saved, Nearby.
   - Home/Work only if set; otherwise “Set home.”
5. **Access snapshot card** (full-width, 132 px):
   - Top row: weather icon, “14°, light rain,” daylight “Sunset 16:42.”
   - Divider.
   - Alert row: coral lift icon, “2 lift outages near you,” chevron.
   - Access state: “Step-free routes available.”
   - Background `surface`; 1 px border; radius 20.
6. **“Routes that work”** section:
   - Heading 20/26 + “See all” text button.
   - Horizontal scroll of route cards, 280 px wide, 220 px tall.
   - Each card: map thumbnail, Access Score, title, time/distance, attribute pills.
7. **“Near you”** section:
   - Horizontal place cards: accessible toilet, quiet café, step-free entrance.
   - Each 160 px wide.
8. **Recent** list:
   - Up to 3 rows: icon, place name, “12 min · Access 92,” chevron.
9. **Bottom dock**.

**States**

- **Loading:** skeleton header, search, one snapshot card, two route cards.
- **Location off:** snapshot card becomes “Choose a starting point” with map pin button.
- **No routes:** “No verified route yet. Tell us where you need to go.” + “Request a corridor.”
- **Offline:** banner “Offline. Showing saved routes and maps.”; snapshot hides live alerts.
- **Error:** inline card “We couldn’t load live access updates.” + Retry.
- **Guest:** banner “You’re browsing as a guest. Create an account to save routes.” with dismiss.

**Interactions**

- Search field focuses with keyboard; recent searches appear.
- Quick destination starts route calculation immediately.
- Route card tap → route preview; long-press → quick actions (Save, Share).
- Pull-to-refresh updates alerts and recommendations.
- Haptic light on quick destination.

**Analytics events**

`plan_viewed`, `search_opened`, `quick_destination_selected`, `route_card_opened`, `access_snapshot_alert_opened`.

## 6.5 Map and search

### 6.5.1 Map

**Purpose:** spatial discovery and access layers.

**Layout**

- Full-screen map under a transparent top bar.
- Top bar: search field (52 px, floating, 12 px from safe top), filter icon, locate icon.
- Map occupies full screen.
- Bottom sheet (initial 38%, min 24%, max 88%) with:
  - Handle.
  - “Nearby” heading + result count.
  - Category chips: All, Toilets, Benches, Lifts, Quiet, Step-free entrances, Parking, Transit.
  - List of place cards.
- Floating “Report” button above bottom sheet, bottom-right, 48 px, coral icon on surface.
- Access layer toggle button: layers icon; opens layer sheet.

**Map style**

- Base: paper (`#F7F3EA`) with ink roads, teal parks, pale blue water.
- Buildings: paperRaised with 1 px ink outline.
- Route: 6 px teal with 2 px signal-yellow inner line.
- Verified segments: solid.
- Unverified: dashed.
- Alerts: coral diamond.
- Rest points: teal bench dots.
- Lifts: squares with status.
- Dark mode: ink base, muted roads, teal parks, signal route.

**Interactions**

- Pinch/zoom; rotate disabled by default (accessibility).
- Tap pin → place preview sheet.
- Long-press map → “Report here” / “Set starting point.”
- Locate button recenters; if permission denied, opens manual origin.
- Filter icon opens filter sheet.
- Layers icon toggles verified only, toilets, benches, lifts, quiet, lighting.

**States**

- Location denied: map centered on chosen city; banner “Location off — choose a starting point.”
- No results: “No verified places in this view. Zoom out or report a place.”
- Offline: cached tiles; banner; report queued.
- Loading tiles: skeleton map with subtle grid; no spinner.

### 6.5.2 Search

**Purpose:** fast, accessible destination entry.

**Layout**

- Full-screen sheet or screen.
- Top: back button, search field focused, “Cancel.”
- Before typing:
  - “Recent” list (max 5) with clear history.
  - “Saved” chips.
  - “Categories”: toilets, cafes, transit, parks, pharmacies, quiet places.
- While typing:
  - Results list with icon, name, address, distance, access chips.
  - Section “Places” then “Routes.”
  - “No results” state with “Search the map” and “Report a missing place.”
- Keyboard-aware; results above keyboard.

**Interactions**

- Voice search via mic; uses platform speech recognition; transcript shown for confirmation.
- Tap result → place preview sheet (not full detail) with “Route here.”
- Recent items can be deleted individually.
- Screen reader announces result count and first result.

### 6.5.3 Filters

**Bottom sheet**

- Title “Filter routes and places.”
- Sections:
  - Access needs (chips; pre-filled from profile).
  - Maximum gradient (segmented: Any, <5%, <8%).
  - Surface (smooth, uneven, cobbled).
  - Facilities (toilet, changing table, bench, lift, parking, charging).
  - Sensory (quiet, low light, low crowd).
  - Verified only toggle.
  - Distance (slider 0.5–10 km).
- Sticky footer: “Show 24 results” primary; “Reset” text button.
- Live count updates as filters change.
- Close with unsaved changes? Apply immediately to preview count; no confirmation.

## 6.6 Route options

**Purpose:** compare routes by access, not just speed.

**Layout**

- Top bar: back, “Routes to [Place],” share icon.
- Origin/destination summary card:
  - Two rows with pin icons; swap button; “Leave now” time selector.
- Route cards (2–3), stacked:
  - **Recommended** badge on first.
  - Map thumbnail 16:9, 140 px.
  - Access Score badge.
  - Title: “Step-free via Westminster.”
  - Meta: “18 min · 1.4 km · 1 lift · 2 benches.”
  - Attribute pills.
  - Warning row if applicable: “Crowded at 17:30.”
  - Expandable “Why this route” with 3 bullets.
  - Primary “Start”; secondary “Preview.”
- No sticky compare button; the route cards are designed to be compared in place.
- “No route found” state:
  - Explanation: “No verified step-free route to this destination.”
  - Options: “Show routes with unverified sections,” “Route to a nearby accessible entrance,” “Call venue,” “Request a corridor.”
- “Access score explained” link.

**Interactions**

- Tap card selects; 2 px teal border; map preview updates.
- “Why this route” expands 240 ms.
- Start → active navigation.
- Preview → route detail.
- Share → share route link.

**Analytics**

`route_options_viewed`, `route_selected`, `route_started`, `route_unavailable`, `access_score_explained`.

## 6.7 Route preview / detail

**Purpose:** build confidence before starting.

**Layout**

- Hero map 300 px with route line; back, share, save.
- Sticky bottom bar: “Start navigation” + “Save.”
- Content sheet overlapping 24 px, 28 top radius:
  - Title 28/34.
  - Summary: “18 min · 1.4 km · Step-free.”
  - Access Score row: badge + “Excellent” + “Verified 2 days ago.”
  - Attribute grid (2 columns): no stairs, lift, benches, toilet, gradient, surface.
  - “What to expect” 2–3 short paragraphs.
  - “Route steps” vertical list (collapsed to first 3, “Show all”).
  - Elevation profile.
  - “Places along the way”: toilets, benches, cafes.
  - “Before you go”: weather, daylight, alerts.
  - “Report an issue” link.
- Expandable sections with chevrons.

**States**

- Unverified sections: amber banner “Part of this route is unverified. We’ll show you what we know.”
- Active alert: coral banner “Lift outage on this route. See alternative.”
- Offline: “Saved for offline use” badge.
- Plus locked: preview available; start requires subscription if route is Plus-only (rare; core routes free).

**Interactions**

- Map route line animates on load (600 ms).
- Tap step opens step detail with photo/access note.
- Tap elevation profile shows gradient at point.
- “Start” triggers location check; if location off, manual start.

## 6.8 Active navigation

**Purpose:** guide the user safely with minimal cognitive load and maximum confidence.

**Layout**

- Full-screen map, top 56% (landscape: left 60%).
- Top bar over map:
  - Left: close (X) 48 px; tap opens the end-route sheet.
  - Center: route name, 14/20, max 1 line.
  - Right: status icons: offline, GPS accuracy, battery saver.
- Instruction card (floating over map, top 72 px below safe area):
  - Large arrow icon 48 px.
  - “Turn right in 40 m” 24/30 Atkinson 700.
  - “Step-free · pavement wide” 14/20.
  - Distance to next maneuver in Plex Mono 16.
- Bottom guidance panel (surface, 28 top radius):
  - Current step title.
  - Next step preview.
  - Progress bar with route line.
  - Row of quick actions: “Report,” “Help,” “Share,” “Audio.”
  - “Arrive by 14:30” or “12 min left.”
- Persistent “Voice” toggle; state visible.
- If screen reader active: instructions announced before visual updates; no double announcements.

**States**

- **Rerouting:** banner “Lift outage ahead. Finding a step-free alternative.” with progress steps.
- **Off-route:** “You’re 120 m off the route. Turn around when safe.” + “Recalculate.”
- **Weak GPS:** amber chip “GPS weak — use step list.”
- **Offline:** “Offline. Route saved on device.”
- **Low battery:** “Battery saver on. Screen dims between turns.”
- **Barrier ahead:** coral card “Verified barrier 80 m ahead” + “Avoid” / “Continue.”
- **Arrived:** replaces instruction card with arrival sheet.
- **Emergency:** “Call emergency” always available in Help sheet.

**Interactions**

- Tap instruction card → repeats voice instruction.
- Swipe up on bottom panel → full step list.
- Tap “Report” → report barrier sheet.
- Tap “Share” → share live route sheet.
- Tap “Help” → safety sheet: call emergency, nearest transit, share, report, accessibility issue.
- Back gesture → end trip confirmation.
- Screen stays awake during navigation; respects low-power mode.

**Haptics**

- Left turn: two short pulses.
- Right turn: one long pulse.
- Wrong direction: three quick pulses.
- Barrier: medium double pulse.
- Arrival: heavy single pulse.
- All haptics paired with visual/audio.

**Analytics**

`navigation_started`, `instruction_announced`, `reroute_triggered`, `barrier_avoided`, `navigation_completed`, `navigation_abandoned`, `help_opened`.

## 6.9 Arrival

**Purpose:** confirm success, capture verification, and reduce uncertainty for the next person.

**Layout**

- Bottom sheet, 70% height.
- Top: large check icon in teal circle; “You’re here.”
- Title: “[Place name].”
- Summary: “18 min · 1.4 km · Step-free.”
- Verification prompt: “Was the route step-free today?” with three buttons: “Yes,” “Mostly,” “No.”
- If “No”: quick report flow opens.
- “Save this route” toggle.
- “Add a note” optional (private).
- Primary: “Done.”
- Secondary: “Find somewhere to sit” / “Accessible toilet nearby.”
- No confetti; a single route-line completion animation.

**States**

- Destination data stale: “This place was last verified 100 days ago. Help us update it.”
- No GPS at arrival: “Mark arrival manually.”
- Offline: verification queued; “Thanks — we’ll send when you’re back online.”

## 6.10 Place detail

**Purpose:** answer “Can I actually go here?”

**Layout**

- Hero photo 260 px with back, save, share.
- Title 28/34, category, address.
- Access Score + verification stamp.
- “At a glance” 2-column grid:
  - Entrance
  - Step-free
  - Toilet
  - Changing table
  - Seating
  - Noise
  - Lighting
  - Staff awareness
- Each attribute has icon, label, verified/unverified state; tap opens detail.
- “What to expect” 2–4 paragraphs, written by an auditor.
- Photo strip: entrance, interior, toilet, seating; captions; alt text.
- “Getting here” route card with “Route here.”
- “Access notes” expandable: door width, threshold, lift dimensions, surface, hearing loop, parking.
- “Report an issue” link.
- Sticky bottom: “Route here” primary; “Save” icon.

**States**

- No verified data: “We haven’t verified this place yet.” Show community reports; “Request an audit.”
- Place closed: banner with hours.
- Temporary barrier: coral alert at top.
- Place access details are free for everyone; Plus never gates core access information.

## 6.11 Report barrier

**Purpose:** capture reliable, actionable access data in under a minute.

**Layout**

- Full-screen modal or 90% bottom sheet.
- Header: “Report a barrier,” close.
- Step 1 — Type:
  - Grid of 8 options with icons: lift, stairs, construction, surface, obstruction, entrance, lighting, noise.
  - Single select.
- Step 2 — Photo:
  - Camera preview; “Take photo” or “Choose from library.”
  - Photo optional but encouraged; privacy warning about faces/plates.
  - Auto-blur suggestion for faces? MVP: warning + manual crop.
- Step 3 — Location:
  - Map preview with pin; “Use my location” or drag pin.
  - Address field.
- Step 4 — Details:
  - Severity: “Blocks my route,” “Makes it harder,” “Minor inconvenience.”
  - “Is this temporary?” toggle.
  - Note field 200 chars.
  - “This barrier affects” chips: wheelchair, stroller, walker, low vision, sensory, other.
- Sticky footer: “Submit report.”
- Success screen: “Thanks. This helps the next person.” + verification status + “Report another.”

**Validation**

- Type required.
- Location required; must be within map coverage.
- Photo optional; max 10 MB; strip EXIF GPS after capture? Keep location only as report location.
- Note max 200 chars.
- Rate limit: 10 reports/day; 3 photos per report.
- Duplicate detection within 30 m and 24 hours; prompt “Someone already reported this. Confirm it instead?”

**Moderation**

- Auto-check for offensive text.
- Photo review for PII.
- Two independent confirmations to publish.
- Staff can verify immediately.
- Trusted auditors get priority.

## 6.12 Alerts

**Purpose:** live access intelligence, not a social feed.

**Layout**

- Header: “Alerts” 28/34; filter icon.
- Segmented: “Nearby” / “Saved routes.”
- Summary card: “3 verified alerts within 2 km.”
- Alert cards:
  - Coral left border.
  - Icon + title.
  - Location + distance.
  - “Verified 12 min ago by 2 people.”
  - Affected routes.
  - Actions: “See alternative,” “Confirm,” “Report.”
- Map toggle at top-right.
- Empty state: “No verified alerts nearby. That’s a good sign.”
- Bottom dock.

**Interactions**

- Tap alert → alert detail with map, photos, updates, confirm/resolve.
- “Resolve” available to reporters/auditors.
- Filter by type, severity, recency.
- Pull-to-refresh.

## 6.13 You

**Purpose:** personal settings and trust centre.

**Layout**

- Header: “You” 28/34; settings icon.
- Profile card: avatar, name, city, “Member since,” “Guest” badge if applicable.
- Access summary: “Power wheelchair · Step-free · Low sensory” with “Edit.”
- Sections:
  - **Access profiles** — primary + additional.
  - **Guidance** — visual, voice, haptics, screen reader.
  - **Saved routes and places** — count.
  - **Offline maps** — city packs, storage used.
  - **Trusted contacts** — names, relationships, consent status.
  - **Subscription** — Free/Plus, manage.
  - **Privacy and data** — location history, analytics, export, delete.
  - **Accessibility** — text size, contrast, reduce motion, haptics.
  - **Help and support** — FAQ, contact, report a problem.
  - **About** — version, terms, privacy, licenses.
- Sign out at bottom; destructive red text.

**Interactions**

- Rows are 56 px high; chevron; screen-reader labels.
- Subscription row shows renewal date.
- Delete account opens a 3-step confirmation with data export offer.
- No public profile, no followers, no social graph.

## 6.14 Subscription / paywall

**Purpose:** convert without dark patterns.

**Layout**

- Full-screen sheet; close X top-left.
- Hero: route line illustration; title “Keep access open.”
- Subhead: “Core navigation is always free. Plus adds tools for longer, more complex journeys.”
- Feature comparison table:
  - Free: routing, live alerts, place detail, one saved route, safety share.
  - Plus: unlimited profiles, offline packs, multi-stop, voice-first, forecasts, unlimited saves, priority reroutes.
- Price toggle: Monthly £3.99 / Annual £29.99 (“Save 37%”).
- Primary: “Start 7-day free trial.”
- Secondary: “Continue with Free.”
- Fine print: renewal, cancel anytime, restore purchases.
- No countdown, no fake scarcity, no pre-checked consent.

**States**

- Products loading: skeleton.
- Purchase success: check + “Plus is active.”
- Purchase error: plain language + retry.
- Restore: “No purchases found” with support link.
- Trial used: show price only.

## 6.15 Share live route

**Purpose:** safety and connection without surveillance.

**Layout**

- Bottom sheet.
- Title “Share your route.”
- Explanation: “A trusted contact can see your live route until you arrive or the timer ends.”
- Contact list with avatars; “Add trusted contact.”
- Duration segmented: “Until I arrive” / “1 hour.”
- Toggle: “Share exact location” (default on) / “Share route only.”
- Message preview.
- Primary: “Send link.”
- Privacy note: “Links expire automatically. You can stop sharing at any time.”

**States**

- No contacts: “Add someone you trust” with phone/email invite.
- Offline: “Live sharing needs a connection. We’ll start when you’re back online.”
- Active share: persistent chip in navigation “Sharing with 2 people”; tap to manage/stop.
- Recipient web page: map, route, last updated, “Call” button, expiry, no app required.

## 6.16 Accessibility settings

**Purpose:** make the app adapt to the user, not the other way around.

**Options**

- Text size: system default, large, extra large, 200%.
- Contrast: standard, high, maximum.
- Colour filters: none, deuteranopia, protanopia, tritanopia.
- Motion: system, reduced, none.
- Haptics: on/off; intensity.
- Voice: on/off; speed; language; verbosity.
- Screen-reader optimised mode: simplified layout, fewer map interactions.
- Map style: high contrast, dark, light, monochrome.
- Touch accommodations: larger targets, sticky buttons.
- One-handed mode: move primary actions to bottom.
- Captions/transcripts: always on/off.
- Data saver.
- Offline mode.

**Rules**

- All settings apply immediately.
- Persist locally and to account.
- Reset to defaults.
- Announce changes via screen reader.

## 6.17 Empty, loading, success, and error states

| State | Copy | Visual | Action |
|---|---|---|---|
| Empty routes | “No verified route yet. Tell us where you need to go and we’ll prioritize it.” | Route line ending at a barrier | “Request a corridor” |
| Empty alerts | “No verified alerts nearby. That’s a good sign.” | Calm map with check | “Refresh” |
| Empty saved | “Nothing saved yet. Save a route you want to remember.” | Bookmark diagram | “Plan a route” |
| Loading route | “Checking lifts… Measuring gradients… Verifying entrances…” | Step progress | Cancel |
| Slow network | “Still working. You can use the step list while we finish.” | Skeleton + step list | View steps |
| Offline | “You’re offline. Saved routes still work.” | Signal icon | “View offline maps” |
| Route error | “We couldn’t calculate a route. Your settings are safe.” | Broken line diagram | “Try again” / “Call venue” |
| Location denied | “Location is off. Choose a starting point.” | Map pin | “Set origin” |
| Report success | “Thanks. This helps the next person.” | Check + route line | “Done” |
| Report error | “We couldn’t send your report. It’s saved on your phone.” | Cloud-off icon | “Retry” |
| Payment error | “Purchase didn’t complete. You haven’t been charged.” | Card icon | “Try again” |
| Expired share | “This live route has ended.” | Route dot | “Open Throughline” |

## 6.18 Dark mode

- Dark mode is a first-class theme, not an inversion.
- Map: ink base, muted roads, teal parks, signal route; labels `paper`.
- Cards: `surface` with 1 px `line`; no shadows.
- Signal yellow remains functional; check contrast on dark.
- Photos: no global dimming; use scrims only behind text.
- OLED: avoid pure black; use `#07141B` to reduce smearing.
- Respect system setting; allow manual override.
- Test with low vision and astigmatism; dark mode can cause halation, so offer “dim” not just “black.”

## 6.19 Responsive layout

### Phones

- 320–430 dp.
- Single column.
- Bottom dock.
- Sheets.
- Map 50–60% in navigation.

### Large phones / foldables

- Content max width 520.
- Two-column cards where useful.
- Map + sheet side-by-side in unfolded state.

### Tablets

- 12-column grid; 32 px margins.
- Plan: left rail (320) + content.
- Map: map 60% + list 40%.
- Navigation: map 65% + instructions 35%.
- Sheets become side panels.
- No stretched phone UI.

### Landscape

- Navigation: map left, instructions right.
- Onboarding: two columns (illustration + form).
- Dialogs centered, max width 480.

### Text scaling

- At 200%, cards grow vertically; no fixed heights for text containers.
- Bottom dock labels wrap to 2 lines or switch to icon + accessible label.
- Sticky buttons remain visible; content scrolls.
- Map controls move to avoid overlap.

## 6.20 Motion and haptic summary

| Moment | Motion | Haptic | Sound |
|---|---|---|---|
| Route draw | 600 ms line draw | Light | None |
| Screen transition | 240 ms slide/fade | None | None |
| Turn cue | Arrow slides in | Left/right pattern | Voice |
| Barrier warning | Coral pulse | Double medium | Alert tone (optional) |
| Arrival | Dot lands | Heavy single | Soft chime (optional) |
| Save | Check draws | Light | None |
| Error | Shake 2 px, 120 ms | None | None |
| Pull-to-refresh | Route line fills | Light | None |

---

# 7. Product features and functional requirements

## 7.1 Feature map

| Feature | MVP | Phase 2 | Phase 3 |
|---|---|---|---|
| Access profiles (step-free, stroller, low-sensory) | Yes | Expand | Custom profiles |
| Route planning with Access Score | Yes | Multi-stop | Predictive personalization |
| Turn-by-turn visual/voice/haptic | Yes | Offline routing | Wearables |
| Live barrier reports | Yes | Verification trust levels | Predictive alerts |
| Place access details | Yes (500 places) | 5,000 places | API |
| Offline saved routes/maps | Yes (basic) | Full city packs | Offline routing |
| Safety share | Yes | Live companion | Family notifications |
| Subscription | Yes | Annual optimization | Family plan |
| B2B dashboard | Pilot | Self-serve | API |
| Transit integration | No | Yes (TfL) | Multi-city |
| Indoor navigation | No | Pilot | Yes |
| AI photo barrier detection | No | Assistive | Automated triage |
| Crowd forecasts | No | Yes | Real-time |
| Voice-first “Take me somewhere accessible” | No | Yes | Conversational |
| Community audits | No | Yes | Auditor marketplace |
| Health/accessibility integrations | No | No | Explore |

## 7.2 Core feature specifications

### 7.2.1 Access profiles

**Description:** A structured model of how a user moves and what makes a route work for them.

**Profile fields**

- Primary movement: manual wheelchair, power wheelchair, scooter, walker/rollator, cane/crutches, stroller, no aid.
- Mobility needs: step-free, avoid stairs, avoid slopes, max gradient, smooth surface, wide pavement, curb cuts, lifts, resting points.
- Facilities: accessible toilet, changing table, bench, parking, charging.
- Sensory: low noise, low crowding, soft lighting, no strong smells, predictable layout.
- Vision: tactile paving, high contrast, audio guidance, clear crossings.
- Other: hearing loop, service animal, fatigue limit, max walking distance.
- Guidance: visual, voice, haptic, screen reader.
- Temporary states: injury, pregnancy, fatigue flare; optional expiry.

**Rules**

- User can have multiple profiles (e.g., “Weekday wheelchair,” “Weekend with stroller”).
- The active profile is always visible in Plan and navigation.
- Changing a profile triggers route recalculation if a trip is active.
- Profiles are private; never shown to other users.
- Users can delete a profile without deleting their account.

### 7.2.2 Access graph

The core data model is a **routable access graph**:

- Nodes: intersections, entrances, lift lobbies, crossings, transit stops, building interiors.
- Edges: pavement segments, crossings, ramps, lifts, stairs, escalators, paths, indoor corridors.
- Edge attributes: length, gradient, surface, width, curb cut, lighting, noise, crowd, step count, handrail, tactile paving, shelter, benches nearby, verified status, source, last verified.
- Places: entrances, toilets, seating, parking, lifts, staff awareness.
- Alerts: temporary barriers attached to edges/places with expiry and verification.

**Data sources**

1. OpenStreetMap.
2. TfL and borough open data.
3. Paid on-foot audits.
4. Community reports.
5. Venue self-serve audits.
6. Partner APIs.
7. User trip feedback (aggregated, consented).

**Conflation and QA**

- Import → normalize → match to graph → human review → publish.
- Conflicts resolved by recency, source trust, and independent confirmations.
- Every published edge has a `last_verified_at` and `confidence`.
- Data older than 90 days is marked “may be out of date.”
- Critical attributes (lift status, construction) require freshness under 24 hours to show as “live.”

### 7.2.3 Access Score

**Purpose:** translate complex route attributes into a single, explainable confidence signal.

**Inputs (weighted by profile)**

- Step-free continuity (critical; if false, score capped).
- Gradient and effort.
- Surface quality.
- Width and obstructions.
- Lifts and escalators.
- Rest points and toilets.
- Sensory load (noise, crowding, lighting).
- Verification freshness.
- Weather/daylight.
- User feedback.

**Output**

- 0–100 score.
- Label: Excellent / Good / Fair / Limited.
- Top 3 reasons.
- “What we don’t know” list.
- Confidence level: high / medium / low.

**Rules**

- Never show a score without explanation.
- A route with a known blocking barrier cannot score above 40.
- Unverified segments cap confidence at medium.
- Score is personalized; the same route can score differently for different profiles.
- Do not use the score to hide critical warnings; warnings appear above the score.
- Audit the score for bias across profiles, neighbourhoods, and data coverage; never use it to deny access or rank people.
- Allow users to see and correct the attributes that drive their score.

### 7.2.4 Route planning

**Flow**

1. User enters origin/destination or selects a place.
2. App checks profile, time, weather, alerts, and coverage.
3. Routing engine generates 1–3 candidates using access-aware cost functions.
4. Candidates are scored and ranked.
5. App shows recommended + alternatives with reasons.
6. User previews or starts.

**Routing constraints**

- Hard constraints: avoid stairs, max gradient, minimum width, avoid construction, step-free end-to-end.
- Soft costs: distance, time, number of turns, sensory load, rest points, toilets, lighting, crowding.
- Fallback: if no route meets all constraints, show the closest safe option with explicit gaps; never silently relax a hard constraint.
- If no route: offer nearby accessible entrance, transit, accessible taxi, or “request a corridor.”

**Performance target**

- p95 route calculation under 2 seconds for a 5 km trip in coverage.
- Cached repeated routes under 400 ms.

### 7.2.5 Live barrier reports

**Report types**

- Lift out of service.
- Stairs/no step-free access.
- Construction/roadworks.
- Surface issue (cobbles, pothole, gravel).
- Obstruction (scooter, bins, scaffolding).
- Inaccessible entrance.
- Poor lighting.
- High noise/crowding.
- Other.

**Lifecycle**

1. Submitted (unverified).
2. Community confirmed (2 independent reports).
3. Verified (trusted auditor or staff).
4. Resolved (reporter/auditor marks fixed).
5. Expired (after 14 days without confirmation; temporary reports shorter).

**Rules**

- Reports are public but reporter identity is private.
- Photos are moderated for faces, plates, and sensitive info.
- Duplicate detection within 30 m/24 h.
- Rate limits and trust scores.
- Critical alerts (lift outage, construction) can trigger reroutes.
- Users can subscribe to alerts for saved routes.

### 7.2.6 Turn-by-turn navigation

- Visual: map, large arrow, instruction text, next step.
- Voice: concise, screen-reader compatible, adjustable speed/verbosity.
- Haptic: turn patterns, barrier warnings, arrival.
- Offline: saved route instructions and map tiles work without network.
- Rerouting: automatic when a verified barrier appears or user deviates; user can accept/decline.
- Safety: emergency call, nearest transit, share live route, report issue.
- Battery: adaptive GPS sampling; screen dims between turns in battery saver.

### 7.2.7 Place access details

- Entrance: step-free, door width, threshold, automatic door, intercom.
- Interior: circulation, seating, aisle width, lighting, noise.
- Toilets: accessible, changing table, grab rails, door width.
- Lift: dimensions, status, voice announcement, braille.
- Parking: accessible bays, distance to entrance.
- Staff: disability awareness, hearing loop.
- Verification: auditor, date, photos, notes.
- Community reports: recent issues.

### 7.2.8 Offline

- User can download a route bundle: map tiles, instructions, place details, audio, alerts snapshot.
- Offline bundle size target: 20–60 MB per route; city pack 300–800 MB.
- Auto-evict least-recently-used packs above 2 GB.
- Reports and trip completions queue and sync.
- Offline mode visibly indicated; no false “live” data.

### 7.2.9 Safety

- Share live route with trusted contact.
- Emergency call button (native dialer).
- Nearest transit / accessible exit.
- “I need help” message with location.
- Report a safety issue.
- Route avoids known unsafe areas? MVP: no predictive crime data; use lighting, open hours, and community reports. Be transparent.
- Clear disclaimer: Throughline is not an emergency service and cannot guarantee accessibility.

### 7.2.10 Subscription and entitlements

- RevenueCat manages StoreKit/Play Billing.
- Entitlement `plus` synced across devices.
- Grace period and billing retry handled.
- Restore purchases.
- Trial reminder 24 hours before charge (local notification).
- Cancel instructions deep-link to platform subscription settings.
- No paywalling of safety, live alerts, or basic route planning.

### 7.2.11 B2B dashboard (web)

- Organization login and roles.
- Asset map: venues, corridors, lifts, toilets.
- Audit status and freshness.
- Barrier reports and trends.
- Prioritization score.
- Export PDF/CSV.
- Re-audit scheduling.
- API keys and usage.
- No access to individual user location or profiles.

## 7.3 Functional requirements

| ID | Requirement | Priority | Acceptance criteria |
|---|---|---|---|
| FR-001 | User can complete onboarding and select a primary access profile | Must | Profile persisted; route scoring reflects selection; screen-reader complete |
| FR-002 | User can select up to 6 route needs | Must | Chips toggle; limit enforced; preferences persist |
| FR-003 | User can choose visual, voice, and haptic guidance | Must | Each mode independently toggleable; samples play; respect system settings |
| FR-004 | User can grant location or choose a manual origin | Must | Denial does not block app; manual origin works |
| FR-005 | Guest can preview and start one route | Must | Guest route works; save/report/share prompts account |
| FR-006 | User can search places and routes | Must | Results ranked by distance/relevance; no-results state; voice search |
| FR-007 | App calculates access-aware routes | Must | 1–3 options; hard constraints respected; p95 <2 s in coverage |
| FR-008 | App displays Access Score with explanation | Must | Score, label, reasons, confidence, missing data |
| FR-009 | App shows route alternatives and warnings | Must | Alerts appear above score; alternatives explain trade-offs |
| FR-010 | User can preview route before starting | Must | Map, steps, elevation, facilities, alerts |
| FR-011 | User can navigate with turn-by-turn guidance | Must | Visual/voice/haptic; works offline; reroutes on barrier |
| FR-012 | User can report a barrier | Must | Type, location, optional photo, severity; <45 s |
| FR-013 | Community can confirm/resolve barriers | Must | 2 confirmations publish; resolve updates map; audit trail |
| FR-014 | User can view place access details | Must | 500 places at launch; verification date; photos; report issue |
| FR-015 | User can save a route/place | Must | Saved list; syncs; available offline if downloaded |
| FR-016 | User can share live route | Must | Link works without app; expiry; revoke; no permanent history |
| FR-017 | User can download offline route/map | Must | Works without network; size shown; delete |
| FR-018 | User can create an account | Must | Email magic link + Apple + Google; guest upgrade preserves data |
| FR-019 | User can subscribe to Plus | Must | Products load; purchase/restore; entitlement syncs; no dark patterns |
| FR-020 | User can manage accessibility settings | Must | Text, contrast, motion, haptics, voice, screen-reader mode |
| FR-021 | User can export/delete data | Must | Export within 30 days; delete account with confirmation; backups purged |
| FR-022 | App sends relevant notifications | Should | Saved route blocked, trip reminder, trial reminder; opt-in; quiet hours |
| FR-023 | B2B dashboard shows audit and report data | Should | Role-based access; map, trends, export; no PII |
| FR-024 | App logs privacy-safe analytics | Must | Event schema; no precise location or PII; opt-out |
| FR-025 | App marks data freshness | Must | Verified date; stale >90 days amber; live <24 h for critical |
| FR-026 | App handles errors and offline gracefully | Must | No dead ends; retry; queued actions; clear copy |
| FR-027 | App supports screen readers and switch access | Must | Full journey completes with VoiceOver/TalkBack; focus order logical |
| FR-028 | App supports 200% text and high contrast | Must | No critical truncation; layouts reflow; contrast AA |
| FR-029 | App supports metric/imperial and localization | Should | Unit toggle; strings externalized; RTL-ready |
| FR-030 | App protects user privacy by default | Must | Location only during use; no ads; no data sale; consent for analytics |

## 7.4 MVP scope

### In scope

- London only.
- 10 verified corridors; 120 km of verified segments.
- 500 verified places.
- 3 access profiles: step-free, stroller, low-sensory.
- Route planning with Access Score.
- 1–3 route options.
- Turn-by-turn visual + voice + haptics.
- Live barrier reports + verification.
- Place details.
- Save + basic offline.
- Live share.
- Account + guest mode.
- Plus subscription.
- Accessibility settings.
- B2B pilot dashboard (read-only).
- Analytics, crash reporting, feature flags.

### Out of scope for MVP

- Full London coverage.
- Indoor navigation.
- Real-time transit disruption integration.
- AI photo diagnosis of barriers.
- Multi-stop trips.
- Wearables.
- Social features, feed, followers.
- Creator marketplace.
- Family plan.
- Global expansion.
- Accessible taxi booking.
- Medical or benefits advice.

## 7.5 Future enhancements

1. **Transit-aware routing** — TfL lift status, platform access, bus wheelchair capacity.
2. **Indoor navigation** — stations, malls, hospitals, campuses.
3. **AI barrier triage** — photo classification assists human moderators.
4. **Predictive access** — crowd, noise, and lift failure patterns.
5. **Voice-first exploration** — “Take me somewhere quiet with a toilet.”
6. **Community auditor program** — paid micro-audits.
7. **Wearable guidance** — haptic watch directions.
8. **Family/carer plan** — multiple profiles, shared routes.
9. **API** — cities, transit apps, tourism.
10. **International expansion** — Amsterdam, New York, Toronto, Manchester.

---

# 8. Edge cases, validation, and content rules

## 8.1 Input validation

| Field | Rule | Error copy |
|---|---|---|
| Display name | 2–40 characters; letters, spaces, hyphens, apostrophes | “Use 2–40 characters.” |
| Email | Valid email; max 254 chars | “Check your email address.” |
| Password (if used) | 12+ chars; not breached; no composition rules | “Use at least 12 characters.” |
| Origin/destination | Must be within coverage or map-selectable | “We don’t cover this area yet.” |
| Report note | Max 200 chars | “Keep it under 200 characters.” |
| Report photo | JPEG/PNG/HEIC; max 10 MB; min 640 px | “Choose a photo under 10 MB.” |
| Profile note | Max 200 chars | “Keep it under 200 characters.” |
| Search query | Max 100 chars; trimmed | “Try a shorter search.” |
| Trusted contact | Valid phone or email; consent checkbox | “Add a phone number or email.” |
| Filter distance | 0.5–10 km | “Choose a distance between 0.5 and 10 km.” |

## 8.2 Permission and environment edge cases

| Scenario | Behaviour |
|---|---|
| Location denied | Manual origin picker; map selection; step list; no dead end |
| Location set to “while using” | Navigation continues in foreground; background share requires explicit permission |
| GPS weak/urban canyon | Show accuracy chip; offer step list; do not repeatedly reroute |
| No network | Offline banner; saved routes work; reports queue; live share disabled |
| Airplane mode | Same as offline; no false “live” alerts |
| Bluetooth/headphones disconnected | Pause voice; show “Audio paused — headphones disconnected” |
| Phone call interruption | Pause navigation; resume prompt |
| Low battery | Battery saver; dim screen; reduce GPS frequency |
| Storage full | Block new offline downloads; explain; offer delete |
| OS text size 200% | Reflow; no critical truncation; dock labels wrap |
| Screen reader | Announce instructions once; modal focus trap; no map-only tasks |
| Reduce motion | Crossfade instead of route draw; no parallax |
| High contrast | Map switches to monochrome high-contrast style |
| Color blindness | Status uses icon + text + pattern, not colour alone |
| Time zone change | Times local to destination; alerts use local time |
| Metric/imperial | Toggle in settings; default by locale |
| RTL language | Mirror layout; do not mirror maps or route geometry |

## 8.3 Routing edge cases

| Scenario | Behaviour |
|---|---|
| No fully verified route | Show closest safe route; mark unverified segments; explain gaps |
| Lift outage on route | Reroute; if no alternative, show accessible transit/taxi option |
| Construction blocks route | Reroute; show delay; report confirmation |
| Destination entrance inaccessible | Route to nearest accessible entrance; show photo |
| Origin inside building | Ask for nearest exit; use last known location |
| User goes off-route | Gentle prompt; recalculate after 30 s or on tap |
| User ends trip early | Save partial trip; ask why; do not count as completed |
| Route longer than user’s fatigue limit | Warn; suggest rest points or shorter option |
| Night-time route | Show lighting data; warn if unverified; suggest well-lit alternative |
| Weather alert | Show rain/heat/cold warning; suggest indoor rest points |
| Temporary event | Show crowd/road closure if known; otherwise warn |
| GPS jumps | Smooth path; do not spam reroutes; show accuracy |

## 8.4 Report and moderation edge cases

| Scenario | Behaviour |
|---|---|
| Duplicate report | Prompt to confirm existing barrier instead |
| Report outside coverage | Accept as “community lead”; mark unverified; queue for audit |
| Offensive text | Block; ask to revise; human review if repeated |
| Photo contains face/plate | Warning; blur tool; moderator review |
| False report | Trust score down; rate limit; appeal |
| Report resolved | Remove from active alerts; keep history |
| Expired temporary report | Auto-expire after 14 days unless confirmed |
| Emergency | “Call emergency” always available; no report workflow required |

## 8.5 Content rules

### Place content

- Written by trained auditors or verified venue staff.
- Must include verification date and auditor/source.
- Must distinguish “verified” from “reported.”
- No claims of “fully accessible.”
- Use specific measurements where possible: door width, step height, gradient.
- Include at least one entrance photo and one interior photo for launch places.
- Accessibility notes should be factual, not promotional.

### Route content

- Every route audited on foot by two people before publication.
- One auditor must have lived experience of the relevant access need.
- Include start/end points, step-free status, lifts, toilets, benches, surface, gradient, lighting, and sensory notes.
- No route through private property without permission.
- No route that requires crossing without a safe crossing.
- No sponsored route ranking.

### Moderation standards

- No hate speech, harassment, or personal data.
- No medical advice.
- No promotional content.
- No fake verification.
- Escalate safety-critical reports within 1 hour during launch.

## 8.6 Account and billing edge cases

| Scenario | Behaviour |
|---|---|
| Guest upgrades to account | Preserve profile, saves, and trip history |
| Email already exists | Prompt sign-in or magic link |
| Subscription purchased on another platform | Restore purchases; explain platform billing |
| Payment failed | Grace period; in-app banner; no immediate lockout |
| Refund requested | Direct to platform; support link |
| Account deletion with active subscription | Explain cancellation; delete data after confirmation |
| Data export request | Provide JSON/CSV within 30 days |
| Trusted contact withdraws consent | Remove from share list; notify user |
| Share link expires | Web page shows expiry; app offers new link |

---

# 9. Non-functional requirements

## 9.1 Performance

| Metric | Target |
|---|---|
| Cold start (mid-tier device) | <2.5 s p95 |
| Warm start | <1.0 s p95 |
| Route calculation (5 km, coverage) | <2.0 s p95 |
| Map first render | <1.2 s p95 |
| Screen transition | <300 ms |
| Search results | <500 ms p95 |
| Navigation frame rate | 60 fps target; 30 fps minimum |
| Offline route open | <800 ms |
| Report submit (online) | <1.5 s p95 |
| Crash-free sessions | ≥99.7% |
| ANR rate | <0.3% |

## 9.2 Reliability

- 99.9% monthly API availability.
- Graceful degradation when routing, maps, or alerts fail.
- No data loss for queued reports/completions.
- Idempotent trip completion and report submission.
- Automatic retry with exponential backoff.
- Circuit breakers for third-party services.

## 9.3 Accessibility

- WCAG 2.2 AA minimum; AAA for body text where feasible.
- Full screen-reader journey: onboarding → search → route → navigation → arrival.
- Switch control and voice control compatible.
- Dynamic type 200%.
- High contrast and colour-blind safe.
- Reduced motion.
- Captions/transcripts.
- 48 × 48 px touch targets.
- No time limits.
- Plain language (reading age 12–14).
- Focus visible and logical.
- Test with disabled users every sprint.

## 9.4 Privacy

- Location used only while navigating, unless live share is explicitly enabled.
- No background location by default.
- No advertising SDKs.
- No sale of personal data.
- Analytics use coarse location (city/borough) and no PII.
- Raw GPS traces not stored by default; trip completion stores route ID, distance, time, and coarse area.
- User can delete trip history.
- Live share links expire and can be revoked.
- Trusted contacts must consent.
- Data export/delete within 30 days.
- DPIA before launch.
- UK GDPR, EU GDPR, CCPA compliance.

## 9.5 Security

- TLS 1.3 in transit; AES-256 at rest.
- Supabase Row Level Security on all user tables.
- Service role keys only in Edge Functions; never in app.
- Signed URLs for user media.
- Secure storage for tokens.
- Rate limiting and abuse detection.
- Photo moderation and EXIF stripping.
- Audit logs for B2B access.
- Dependency scanning and SAST in CI.
- Annual penetration test.
- Incident response plan.

## 9.6 Offline

- Navigation continues without network for downloaded routes.
- Reports and completions queue with timestamps and client IDs.
- Offline banner always visible.
- No false live alerts.
- Map tiles cached with expiry.
- Storage cap 2 GB; user can manage.
- Clear “last updated” timestamps.

## 9.7 Battery

- Active navigation: <8% battery per 60 minutes on iPhone 13 baseline.
- Adaptive GPS sampling: 1 Hz when moving, lower when stationary.
- Screen dims between turns in battery saver.
- No background location unless live share is active.
- Map rendering paused when app backgrounded (except voice).

## 9.8 Localization

- Launch: en-GB.
- Phase 2: en-US, French, Spanish, German, Dutch.
- Externalized strings; no concatenation.
- RTL-ready layout.
- Metric/imperial.
- Local date/time formats.
- Translated accessibility terminology with community review.

## 9.9 Scalability

- Architecture supports 100k MAU without re-platforming.
- PostGIS spatial indexes; route graph tiled by region.
- CDN for map tiles and assets.
- Read replicas for B2B analytics.
- Background jobs for audits, moderation, and alerts.
- Feature flags for city-by-city rollout.

## 9.10 Compliance

- WCAG 2.2 AA.
- European Accessibility Act readiness.
- ADA / UK Equality Act considerations.
- UK GDPR / EU GDPR / CCPA.
- App Store and Google Play accessibility and privacy requirements.
- Map provider licensing.
- Photo consent and copyright.

# 10. Flutter technical architecture

## 10.1 Architecture principles

1. **Feature-first, not layer-first.** Each feature owns its data, domain, and presentation code.
2. **Offline is a first-class state.** Navigation must work without a connection.
3. **Accessibility is architectural.** Semantics, focus order, text scaling, and alternatives are designed into widgets, not bolted on.
4. **The map is not the product.** The access graph and route intelligence are the product; the map is one view.
5. **Deterministic where it matters.** Routing, access scoring, and safety logic are testable and explainable.
6. **No hidden state.** All user-visible state comes from a provider or local database.
7. **Composable design system.** Screens use shared tokens and components; no one-off colours, radii, or text styles.
8. **Observable by default.** Errors, performance, and key user journeys are instrumented without PII.
9. **Progressive disclosure.** Start simple; reveal detail on demand.
10. **Build for replacement.** Map provider, routing engine, analytics, and payments are behind interfaces.

## 10.2 Recommended stack

| Layer | Choice | Why |
|---|---|---|
| Framework | Flutter stable (latest at kickoff; Dart 3.9+) | Single codebase, strong accessibility semantics, excellent custom UI |
| State management | Riverpod 3.x with code generation | Compile-safe DI, testability, async state, no BuildContext coupling |
| Navigation | go_router | Declarative routes, deep links, shell routes, guards |
| Models | Freezed + json_serializable | Immutable models, unions, copyWith, JSON |
| Networking | Dio + Retrofit | Interceptors, retries, typed APIs, cancellation |
| Backend | Supabase (Auth, Postgres/PostGIS, Storage, Edge Functions, Realtime) | Fast MVP, RLS, spatial data, low ops |
| Routing service | Self-hosted Valhalla (or GraphHopper) | Custom access costing, open source, controllable |
| Maps | Mapbox Maps SDK (fallback: MapLibre + MapTiler) | Custom styles, offline regions, vector tiles |
| Local DB | Drift + SQLite | Typed queries, migrations, offline queue |
| Secure storage | flutter_secure_storage | Tokens and sensitive settings |
| Payments | RevenueCat | Cross-platform entitlements, trials, restore |
| Analytics | PostHog (EU cloud) | Privacy controls, feature flags, funnels |
| Error monitoring | Sentry | Crash and performance tracing |
| Push | FCM + APNs via Supabase Edge Function (OneSignal optional) | Control over payloads and privacy |
| Audio | just_audio + audio_session | Background audio, ducking, speed |
| Voice | flutter_tts + platform speech | On-device TTS; fallback to pre-recorded |
| Testing | flutter_test, Patrol, golden_toolkit, mocktail | Unit, widget, golden, integration |
| CI/CD | GitHub Actions + Codemagic/Fastlane | Automated quality gates and store delivery |
| Feature flags | PostHog or Supabase remote config | City-by-city rollout and experiments |

**Version policy:** pin exact versions in `pubspec.lock`; upgrade monthly; never mix major versions without a migration plan.

### Recommended Flutter packages

| Package | Purpose | Notes |
|---|---|---|
| `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator` | State management and DI | Use codegen; auto-dispose by default |
| `go_router` | Navigation and deep links | Stateful shell for tabs |
| `freezed`, `json_serializable`, `build_runner` | Immutable models and JSON | Sealed unions for route states |
| `dio`, `retrofit` | HTTP client and typed APIs | Interceptors, retries, cancellation |
| `supabase_flutter` | Auth, Postgres, Storage, Realtime | RLS-first architecture |
| `drift`, `sqlite3_flutter_libs` | Offline database | Typed queries, migrations, sync queue |
| `flutter_secure_storage` | Token storage | Keychain/Keystore |
| `mapbox_maps_flutter` | Map rendering | Fallback: `maplibre_gl` + MapTiler |
| `geolocator` | Foreground location | No background by default |
| `flutter_tts` | Spoken directions | Fallback to pre-recorded critical prompts |
| `just_audio`, `audio_session` | Audio guidance and ducking | Background playback |
| `permission_handler` | Permission flows | Rationale before OS prompt |
| `connectivity_plus` | Online/offline state | Combine with actual request failures |
| `flutter_svg` | Custom icons and illustrations | Bundle locally |
| `cached_network_image` | Place photos | Signed URLs, responsive sizes |
| `image_picker`, `camera`, `flutter_image_compress` | Barrier photos | Strip EXIF; compress to 2048 px |
| `purchases_flutter` | RevenueCat subscriptions | Entitlements, trials, restore |
| `posthog_flutter` | Analytics and flags | Disable session replay; no PII |
| `sentry_flutter` | Crash and performance monitoring | Release health |
| `firebase_core`, `firebase_messaging`, `flutter_local_notifications` | Push and local reminders | FCM/APNs via Edge Function |
| `url_launcher`, `share_plus` | Calls, links, share sheets | Native fallbacks |
| `app_links` | Universal/app links | Share and invite flows |
| `battery_plus`, `wakelock_plus` | Battery-aware navigation | Screen wake only during navigation |
| `package_info_plus`, `device_info_plus` | Diagnostics | No device fingerprinting |
| `flutter_native_splash`, `flutter_launcher_icons` | Brand launch assets | Generate platform assets |
| `patrol`, `golden_toolkit`, `mocktail` | Integration and UI testing | Device and golden coverage |
| `flutter_lints`, `custom_lint`, `riverpod_lint` | Static quality | Enforce project rules |

**Deliberately not included:** ad SDKs, social login trackers, session replay, location-history SDKs, generic UI kits that would override the Throughline design system.

## 10.3 Project structure

```text
lib/
├── main.dart
├── bootstrap.dart
├── app/
│   ├── app.dart
│   ├── router.dart
│   ├── routes.dart
│   ├── theme/
│   │   ├── throughline_theme.dart
│   │   ├── color_tokens.dart
│   │   ├── type_tokens.dart
│   │   ├── spacing_tokens.dart
│   │   └── theme_extensions.dart
│   └── di/
│       └── providers.dart
├── core/
│   ├── config/
│   │   ├── env.dart
│   │   ├── flavors.dart
│   │   └── constants.dart
│   ├── errors/
│   │   ├── failure.dart
│   │   ├── error_mapper.dart
│   │   └── error_reporter.dart
│   ├── network/
│   │   ├── api_client.dart
│   │   ├── interceptors.dart
│   │   └── connectivity.dart
│   ├── storage/
│   │   ├── database.dart
│   │   ├── secure_store.dart
│   │   └── cache_manager.dart
│   ├── location/
│   │   ├── location_service.dart
│   │   └── permissions.dart
│   ├── routing/
│   │   ├── route_engine.dart
│   │   ├── route_bundle.dart
│   │   └── access_score.dart
│   ├── analytics/
│   │   ├── analytics.dart
│   │   └── events.dart
│   ├── logging/
│   ├── accessibility/
│   │   ├── semantics.dart
│   │   ├── focus.dart
│   │   └── text_scale.dart
│   └── utils/
├── design_system/
│   ├── tokens/
│   ├── components/
│   │   ├── buttons/
│   │   ├── cards/
│   │   ├── inputs/
│   │   ├── navigation/
│   │   ├── sheets/
│   │   ├── feedback/
│   │   ├── map/
│   │   └── data_display/
│   ├── icons/
│   │   └── throughline_icons.dart
│   └── illustrations/
├── features/
│   ├── onboarding/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── plan/
│   ├── map/
│   ├── search/
│   ├── route_options/
│   ├── route_preview/
│   ├── navigation/
│   ├── places/
│   ├── reports/
│   ├── alerts/
│   ├── profile/
│   ├── settings/
│   ├── subscription/
│   ├── safety/
│   └── b2b/
├── l10n/
│   ├── app_en_GB.arb
│   └── app_en_US.arb
└── shared/
    ├── widgets/
    ├── models/
    └── extensions/
```

### Layer rules

- `presentation` may depend on `domain` and `design_system`; never on `data`.
- `domain` contains entities, repository interfaces, and use cases; no Flutter imports.
- `data` implements repositories and talks to Supabase, routing API, local DB, and device services.
- `core` contains cross-cutting services only; no feature-specific logic.
- `design_system` has no business logic; it can be storybooked/tested independently.

## 10.4 State management

### Approach

- **Riverpod 3.x** with `riverpod_annotation` and `riverpod_generator`.
- Use `AsyncNotifier` for screen controllers with async state.
- Use `Notifier` for synchronous state (filters, toggles, active profile).
- Use `StreamProvider` for location, connectivity, live alerts, and subscriptions.
- Use `autoDispose` by default; keep global providers only for auth, profile, theme, and entitlements.
- No `BuildContext` inside controllers.
- Side effects (navigation, snackbars, haptics) are handled in the widget via `ref.listen`, not inside providers.

### Provider taxonomy

| Provider | Scope | Example |
|---|---|---|
| `authControllerProvider` | Global | Session, guest upgrade |
| `profileControllerProvider` | Global | Access profiles, preferences |
| `entitlementProvider` | Global | Plus active |
| `connectivityProvider` | Global | Online/offline |
| `locationProvider` | Global | Current position, accuracy |
| `routeControllerProvider` | Auto-dispose | Route calculation |
| `navigationControllerProvider` | Route-scoped | Active trip state |
| `alertsControllerProvider` | Auto-dispose | Nearby alerts |
| `reportControllerProvider` | Auto-dispose | Report form |
| `placeControllerProvider` | Auto-dispose | Place detail |
| `paywallControllerProvider` | Auto-dispose | Products, purchase |

### State modelling

Use sealed classes for critical flows:

```dart
sealed class RouteState {
  const RouteState();
}
class RouteIdle extends RouteState { const RouteIdle(); }
class RouteLoading extends RouteState {
  const RouteLoading(this.step);
  final String step;
}
class RouteSuccess extends RouteState {
  const RouteSuccess(this.routes, this.recommended);
  final List<AccessRoute> routes;
  final AccessRoute recommended;
}
class RouteFailure extends RouteState {
  const RouteFailure(this.failure);
  final Failure failure;
}
```

### Caching

- Repository-level cache with TTL:
  - Places: 24 hours.
  - Route options: 5 minutes.
  - Alerts: 60 seconds.
  - Static line/route bundles: until version changes.
- Stale-while-revalidate for place details.
- Never cache a route as “live” after 5 minutes; revalidate alerts.

## 10.5 Navigation

- `go_router` with `StatefulShellRoute.indexedStack` for the four tabs.
- Typed routes generated with `go_router_builder`.
- Deep links handled by `app_links`.
- Route guards:
  - Onboarding incomplete → onboarding.
  - Active navigation → confirm before leaving.
  - Subscription required → paywall sheet, not a hard redirect.
- Android back:
  - Close top sheet/dialog.
  - If on a nested route, pop.
  - If on root tab, move to Plan before exiting.
  - If navigating, show end-trip confirmation.
- iOS swipe-back disabled during active navigation.
- Navigation state is persisted so a process kill can restore an active trip (with user confirmation).

### Route map

```text
/splash
/welcome
/onboarding/:step
/shell
  /plan
  /map
  /alerts
  /you
/place/:id
/route/options
/route/preview
/navigation
/report
/paywall
/share
/settings/accessibility
/settings/privacy
```

## 10.6 Design system in Flutter

### Tokens

- Colours, type, spacing, radii, elevation, and motion are defined in Dart classes and exposed through `ThemeExtension`.
- No raw hex colours in feature widgets.
- Text styles use semantic names (`bodyM`, `headingL`, `monoData`), not font sizes.
- All components accept `semanticLabel`, `focusNode`, and `traversalIndex` where relevant.
- Golden tests run in light/dark, 100%/200% text, high contrast.

### Reusable components

- `TlPrimaryButton`
- `TlSecondaryButton`
- `TlIconButton`
- `TlTextField`
- `TlSearchField`
- `TlChip`
- `TlFilterChip`
- `TlSegmentedControl`
- `TlRouteCard`
- `TlPlaceCard`
- `TlAlertCard`
- `TlAccessScoreBadge`
- `TlAttributePill`
- `TlVerificationStamp`
- `TlBottomDock`
- `TlAppBar`
- `TlBottomSheet`
- `TlDialog`
- `TlBanner`
- `TlToast`
- `TlEmptyState`
- `TlSkeleton`
- `TlErrorState`
- `TlMapPin`
- `TlRouteLine`
- `TlElevationProfile`
- `TlAudioPlayer`
- `TlPhotoStrip`
- `TlReportTypeGrid`
- `TlPaywallPlanCard`

### Widget rules

- Minimum 48 × 48 touch target.
- Use `Semantics` for custom painted widgets.
- Use `ExcludeSemantics` for decorative illustrations.
- Use `MergeSemantics` for cards with multiple labels.
- Never use `GestureDetector` alone for critical actions; use accessible buttons.
- Respect `MediaQuery.textScaler`; no fixed text heights.
- Use `FocusTraversalGroup` for forms and sheets.
- Use `AnimatedSwitcher` with reduced-motion fallback.

## 10.7 Networking and API integration

### Client

- Dio with interceptors:
  - Auth token injection.
  - Correlation ID.
  - Retry with exponential backoff for idempotent requests.
  - Connectivity check.
  - Error mapping.
  - Redacted logging.
- Retrofit-generated API interfaces.
- Supabase client for auth, Postgres REST, storage, and realtime.
- Routing API via a dedicated client with cancellation and timeouts.

### Error model

```dart
sealed class Failure {
  const Failure(this.message, {this.code, this.retryable = false});
  final String message;
  final String? code;
  final bool retryable;
}

class NetworkFailure extends Failure { ... }
class TimeoutFailure extends Failure { ... }
class AuthFailure extends Failure { ... }
class ValidationFailure extends Failure { ... }
class RoutingFailure extends Failure { ... }
class ServerFailure extends Failure { ... }
```

- User-facing copy is mapped from failure type, not raw server messages.
- Log correlation ID; never log PII or precise location.

### Idempotency

- `Idempotency-Key` header for report submission, trip completion, and live share creation.
- Client-generated UUID stored locally until acknowledged.
- Server stores key for 24 hours.

## 10.8 Local persistence and offline sync

### Drift tables

- `cached_places`
- `cached_routes`
- `route_steps`
- `alerts_snapshot`
- `trip_drafts`
- `sync_queue`
- `saved_items`
- `download_packs`

### Sync strategy

- **Reports:** queue locally; optimistic UI; retry with backoff; server returns canonical ID.
- **Trips:** local draft updated every 10 seconds; completion sent once; server deduplicates by client ID.
- **Alerts:** fetch on foreground and every 60 seconds during navigation; cached with timestamp.
- **Saved items:** local first; sync in background.
- **Conflicts:** last-write-wins for user preferences; server-authoritative for verification status.

### Offline route bundle

```json
{
  "version": 3,
  "route_id": "rt_123",
  "generated_at": "2026-12-04T10:00:00Z",
  "expires_at": "2026-12-11T10:00:00Z",
  "tiles": ["z14/x/y", "..."],
  "steps": [],
  "places": [],
  "alerts": [],
  "audio": [],
  "checksum": "sha256"
}
```

- Bundles are signed and checksummed.
- Expired bundles show “This saved route may be out of date.”
- Storage cap 2 GB; LRU eviction.

## 10.9 Maps, location, and routing

### Map

- Mapbox Maps SDK with custom style JSON.
- Fallback: MapLibre + MapTiler if licensing or cost changes.
- Custom layers:
  - Route line (teal + signal).
  - Verified/unverified segments.
  - Access POIs.
  - Alerts.
  - User location.
- Offline regions: Mapbox offline packs; MVP supports saved route corridors, not full city.
- Map rendering paused when backgrounded.

### Location

- `geolocator` for foreground location.
- Permission ladder: while using → allow once → deny.
- No background location by default.
- During live share, background location only with explicit “Always” permission and a persistent notification.
- Accuracy thresholds:
  - <20 m: good.
  - 20–50 m: caution.
  - >50 m: show “GPS weak” and step list.
- Location smoothing: Kalman filter or moving average; avoid jitter.

### Routing

- Valhalla self-hosted with custom costing profiles.
- Profile config:
  - `wheelchair`: max grade, step penalty, surface penalties, curb cuts, width.
  - `stroller`: step-free, lifts, smooth surface, avoid stairs.
  - `low_sensory`: quiet streets, low crowding, parks, avoid markets/main roads.
  - `low_vision`: tactile paving, crossings, lighting, simple intersections.
- Hard constraints rejected; soft costs weighted.
- Route response includes:
  - Geometry (encoded polyline).
  - Steps with access notes.
  - Access Score + reasons.
  - Alerts affecting the route.
  - Verification metadata.
- Fallback: if routing service is down, use cached route or a direct step list with a warning.

### Voice and haptics

- `flutter_tts` for spoken instructions; pre-recorded audio for critical phrases if TTS quality is poor.
- Haptic patterns via `HapticFeedback` and platform channels for custom patterns.
- Audio ducking via `audio_session`.
- Voice verbosity: minimal, normal, detailed.
- Screen-reader mode suppresses duplicate TTS; uses platform announcements.

## 10.10 Backend architecture

```text
Flutter app
├── Supabase Auth (JWT)
├── PostgREST (profiles, places, reports, trips, alerts)
├── Supabase Storage (photos, audio, audit assets)
├── Supabase Realtime (live alerts, share updates)
├── Edge Functions (share pages, webhooks, moderation)
└── Routing API (Valhalla + access graph)
        ├── PostGIS (segments, places, barriers)
        ├── Redis (route cache)
        └── Map tiles (Mapbox/MapTiler CDN)

B2B web dashboard
├── Supabase (read-only org scopes)
└── Analytics views / materialized views

Third parties
├── RevenueCat (subscriptions)
├── PostHog (analytics, flags)
├── Sentry (errors, performance)
├── FCM/APNs (push)
└── Moderation service (text/image)
```

### Why Supabase

- Postgres + PostGIS is ideal for spatial access data.
- Row Level Security enforces privacy at the database layer.
- Storage and Edge Functions reduce backend ops for MVP.
- Realtime supports live alerts and share updates.
- Easy to migrate to dedicated Postgres at scale.

### Why a separate routing service

- Routing is CPU/memory intensive and needs custom costing.
- It must be independently scalable and cacheable.
- It should not be coupled to CRUD APIs.
- Allows open-source Valhalla and future GraphHopper comparison.

## 10.11 Data model

### Core tables

```text
profiles
- id uuid pk (auth.users)
- display_name text
- avatar_url text
- home_city_id uuid
- locale text
- units text
- created_at timestamptz
- deletion_requested_at timestamptz

access_profiles
- id uuid pk
- user_id uuid fk
- name text
- movement_type text
- needs jsonb
- guidance jsonb
- is_primary bool
- created_at timestamptz

cities
- id uuid pk
- name text
- country_code text
- timezone text
- center geography(Point)
- status text

corridors
- id uuid pk
- city_id uuid fk
- name text
- boundary geography(Polygon)
- status text

places
- id uuid pk
- city_id uuid fk
- name text
- category text
- location geography(Point)
- address text
- entrance_location geography(Point)
- status text
- last_verified_at timestamptz
- confidence numeric

place_access
- place_id uuid fk
- step_free bool
- door_width_m numeric
- threshold_mm int
- accessible_toilet bool
- changing_table bool
- seating bool
- noise_level text
- lighting text
- staff_awareness text
- verified_by uuid
- verified_at timestamptz

segments
- id uuid pk
- city_id uuid fk
- corridor_id uuid fk
- geometry geography(LineString)
- length_m numeric
- surface text
- width_m numeric
- max_grade_pct numeric
- lit bool
- tactile_paving bool
- benches_nearby bool
- quiet_score int
- crowd_score int
- source text
- last_verified_at timestamptz
- confidence numeric

lifts
- id uuid pk
- place_id uuid
- location geography(Point)
- status text
- last_status_at timestamptz
- dimensions text
- voice_announcement bool
- braille bool

alerts
- id uuid pk
- type text
- severity text
- location geography(Point)
- segment_id uuid
- place_id uuid
- description text
- status text
- verified_count int
- expires_at timestamptz
- created_at timestamptz

reports
- id uuid pk
- user_id uuid
- type text
- severity text
- location geography(Point)
- photo_path text
- note text
- status text
- trust_score numeric
- created_at timestamptz

report_confirmations
- report_id uuid fk
- user_id uuid fk
- created_at timestamptz

trips
- id uuid pk
- user_id uuid fk
- access_profile_id uuid
- origin geography(Point)
- destination geography(Point)
- route_snapshot jsonb
- started_at timestamptz
- completed_at timestamptz
- status text
- distance_m numeric
- duration_s int
- access_score int

saved_items
- id uuid pk
- user_id uuid
- item_type text
- item_id uuid
- created_at timestamptz

trusted_contacts
- id uuid pk
- user_id uuid
- name text
- phone text
- email text
- consent_at timestamptz

live_shares
- id uuid pk
- trip_id uuid
- user_id uuid
- token text unique
- expires_at timestamptz
- last_location geography(Point)
- active bool

organizations
- id uuid pk
- name text
- type text
- plan text

audits
- id uuid pk
- organization_id uuid
- asset_type text
- asset_id uuid
- auditor_id uuid
- status text
- completed_at timestamptz
- report_url text

subscriptions
- user_id uuid pk
- entitlement text
- product_id text
- expires_at timestamptz
- platform text
- revenuecat_id text
```

### RLS rules

- Users can read published places, segments, alerts, and their own trips/reports.
- Users can insert reports; can update only their own unverified reports.
- Users can read their own profile, access profiles, saved items, trusted contacts, and live shares.
- Trusted contacts access live shares only via signed token, not user ID.
- B2B organizations can read only aggregated/audit data for their assets; never user-level data.
- Service role only in Edge Functions.
- No public bucket for user photos; signed URLs with short expiry.

### Indexes

- GiST on all geography columns.
- GIN on `needs` and full-text search.
- B-tree on status, city_id, expires_at, user_id.
- Partial index on active alerts.

## 10.12 API design

### Base

- `https://api.throughline.app/v1`
- JSON; UTC timestamps; metres; ISO 8601.
- Auth: Supabase JWT in `Authorization: Bearer`.
- Errors:

```json
{
  "error": {
    "code": "ROUTE_NOT_FOUND",
    "message": "No verified route matches these access needs.",
    "retryable": false,
    "correlation_id": "req_..."
  }
}
```

### Endpoints

| Method | Endpoint | Purpose |
|---|---|---|
| POST | `/routes` | Calculate access-aware routes |
| GET | `/routes/:id` | Get route snapshot |
| GET | `/places` | Search places by bbox/query |
| GET | `/places/:id` | Place detail + access |
| POST | `/reports` | Submit barrier report |
| POST | `/reports/:id/confirm` | Confirm barrier |
| POST | `/reports/:id/resolve` | Resolve barrier |
| GET | `/alerts` | Alerts by bbox/route |
| POST | `/trips` | Start trip |
| PATCH | `/trips/:id` | Update/complete trip |
| POST | `/trips/:id/share` | Create live share |
| DELETE | `/shares/:id` | Revoke share |
| GET | `/me` | Profile and entitlements |
| POST | `/me/export` | Request data export |
| DELETE | `/me` | Delete account |
| GET | `/orgs/:id/audits` | B2B audits |
| GET | `/orgs/:id/insights` | B2B aggregated insights |

### Route request example

```json
{
  "origin": {"lat": 51.5074, "lng": -0.1278},
  "destination": {"place_id": "pl_123"},
  "access_profile_id": "ap_456",
  "depart_at": "2026-12-04T14:30:00Z",
  "options": {
    "max_routes": 3,
    "avoid_stairs": true,
    "max_grade_pct": 8,
    "prefer_quiet": true
  }
}
```

### Route response example

```json
{
  "routes": [
    {
      "id": "rt_789",
      "title": "Step-free via Westminster",
      "distance_m": 1400,
      "duration_s": 1080,
      "access_score": 94,
      "access_label": "Excellent",
      "confidence": "high",
      "attributes": ["step_free", "lift", "bench", "toilet"],
      "warnings": [],
      "geometry": "encoded_polyline",
      "steps": [],
      "verified_at": "2026-12-02T09:00:00Z"
    }
  ],
  "alternatives": [],
  "alerts": []
}
```

### Rate limits

- Routes: 60/hour per user; 10/minute burst.
- Reports: 10/day per user.
- Places: 300/hour.
- Share creation: 20/day.
- B2B API: plan-based.

## 10.13 Security and privacy

### Data minimisation

- No raw GPS trace stored by default.
- Trip completion stores origin/destination at neighbourhood precision, route ID, distance, duration, and access score.
- Exact location is stored only for an active live share, with expiry.
- Report location is public at the barrier pin; user identity is private.
- Analytics events never include coordinates, names, emails, or free-text notes.

### Encryption

- TLS 1.3.
- Encryption at rest (Supabase/managed Postgres).
- User media in private buckets; signed URLs.
- Tokens in secure storage.
- Optional SQLCipher for local trip drafts and report queue.

### Consent

- Location permission explained before OS prompt.
- Analytics opt-out in settings; default depends on region.
- Live share requires explicit contact consent.
- Photo upload warns about faces/plates.
- B2B data is aggregated; no individual tracking.

### Security controls

- RLS on every table.
- JWT validation.
- Rate limiting and abuse detection.
- Input validation and output encoding.
- Photo moderation.
- Dependency scanning.
- SAST/DAST.
- Annual penetration test.
- Incident response and breach notification.

## 10.14 Performance optimisation

- **Startup:** defer non-critical init; lazy-load maps, analytics, and payments; cache profile and last city.
- **Maps:** vector tiles; limit layers; cluster pins; pause rendering in background; use `RepaintBoundary` around map overlays.
- **Lists:** `SliverList` with item keys; avoid large `Column`s.
- **Images:** request responsive sizes; WebP/AVIF; `cached_network_image`; compress uploads to 2048 px.
- **JSON:** parse in isolates for large route bundles.
- **Route bundles:** precompute steps and geometry; avoid recalculating in UI.
- **Animations:** 60/120 fps; use `AnimatedBuilder` sparingly; respect reduce motion.
- **Battery:** adaptive GPS; no background location; screen dimming.
- **App size:** split-debug-info, obfuscation, tree-shake icons, bundle only used fonts; target <90 MB download.
- **Jank:** profile on low-end Android; no layout thrash in map + sheet gestures.

### Performance budgets

| Area | Budget |
|---|---|
| Cold start | <2.5 s p95 |
| Route screen first frame | <1.2 s p95 |
| Map interaction | 60 fps target |
| Scroll jank | <1% dropped frames |
| Image memory | <150 MB peak |
| App download | <90 MB |
| Offline route open | <800 ms |
| Battery during navigation | <8%/hour |

## 10.15 Testing strategy

### Test pyramid

- **Unit:** domain logic, access score, validators, route state machine, sync queue. Target 70% coverage on domain/data.
- **Widget:** design system components, forms, empty/error states, text scaling.
- **Golden:** light/dark, high contrast, 100%/200% text, key screens.
- **Integration:** onboarding, search → route → navigate → arrive, report → confirm, share, purchase, offline.
- **End-to-end:** Patrol on iOS/Android with mock location and routing.
- **Accessibility:** automated semantics checks + manual VoiceOver/TalkBack + switch control + voice control.
- **Route QA:** GPX simulation; on-foot audits; 2 auditors per route.
- **Security:** RLS tests, auth bypass attempts, upload abuse, deep-link privacy.
- **Load:** 1,000 concurrent route requests; p95 <2 s.
- **Usability:** 8–10 participants per major milestone, including disabled users.

### Device matrix

- iPhone SE (3rd gen), iPhone 15, iPhone 15 Pro Max.
- Pixel 7a, Samsung Galaxy S23, low-end Android (2 GB RAM).
- iPad (10th gen).
- iOS 16+, Android 10+.
- Screen sizes 320–1024 dp.
- Text scaling 100%, 150%, 200%.
- Light, dark, high contrast.
- Reduce motion on/off.
- Network: 5G, 4G, 3G, offline, high latency.

### Accessibility testing

- VoiceOver and TalkBack full journey.
- Switch Control and Voice Access.
- Colour-blind simulation.
- Contrast checks.
- Focus order and modal traps.
- Captions/transcripts.
- Haptic alternatives.
- Plain-language review.
- Lived-experience panel review.

## 10.16 CI/CD and release

### Environments

- `dev` — local Supabase, seeded data, mock routing.
- `staging` — production-like, TestFlight/Play internal.
- `prod` — live.

### CI pipeline

1. Format check.
2. Static analysis (`flutter analyze`, custom_lint, riverpod_lint).
3. Unit + widget + golden tests.
4. Build Android/iOS.
5. Integration tests on emulator/simulator.
6. Accessibility checks.
7. Security/dependency scan.
8. Upload artifacts.

### Release

- GitHub Actions for CI.
- Codemagic or Fastlane for iOS signing and TestFlight.
- Android Play internal → closed → open → production.
- Staged rollout: 5% → 20% → 50% → 100%.
- Feature flags for city rollout and risky features.
- Rollback plan: remote kill switch for routing, alerts, and new features.
- Release notes in plain language.

### Branching

- Trunk-based development.
- Short-lived feature branches.
- Feature flags for incomplete work.
- Protected `main`; required reviews and checks.

## 10.17 Observability

- **Sentry:** crashes, ANRs, performance traces, release health.
- **PostHog:** funnels, retention, feature flags, experiments; no PII.
- **Supabase logs:** API latency, errors, slow queries.
- **Routing service:** request rate, p95 latency, cache hit rate, failure rate.
- **Alerts:** stale data, moderation backlog, report verification SLA.
- **Dashboards:** launch city coverage, route success, accessibility funnel, B2B usage.
- **On-call:** launch weeks only; severity levels; incident runbook.

---

# 11. Development roadmap

## 11.1 Phases and milestones

| Phase | Duration | Focus | Exit criteria |
|---|---|---|---|
| 0. Discovery & co-design | Weeks 1–3 | 12–15 interviews, 5 journey studies, 3 co-design workshops, city data audit, technical spike | Validated problem; prioritized needs; go/no-go on London coverage |
| 1. Brand & prototype | Weeks 4–7 | Brand system, design system, high-fidelity prototype, 8–10 usability tests, 10 route audits | Prototype passes task success; visual direction approved; route data model validated |
| 2. MVP build | Weeks 8–19 | Flutter app, routing API, access graph, reports, offline, subscription, accessibility | Feature-complete; internal alpha; 70%+ test coverage; WCAG audit passed |
| 3. Closed beta | Weeks 20–23 | 200 users, 10 corridors, 500 places, 1,000 reports, B2B pilot | D7 retention ≥25%; route success ≥80%; no critical safety issues |
| 4. Public launch | Weeks 24–25 | App Store/Play launch, PR, partnerships, support | Launch readiness checklist complete; crash-free ≥99.7% |
| 5. Expansion | Months 7–12 | Transit integration, 2nd city, B2B self-serve, offline routing | 3 cities; £250k ARR run rate; B2B pipeline |

**Total to public launch:** 24–25 weeks.

## 11.2 Feature prioritisation (RICE)

RICE = Reach × Impact × Confidence ÷ Effort. Scores are directional, not absolute.

| Feature | Reach | Impact | Confidence | Effort | RICE | Priority |
|---|---:|---:|---:|---:|---:|---|
| Access-aware routing | 100 | 3 | 95% | 10 | 28.5 | Must |
| Live barrier reports | 80 | 3 | 85% | 6 | 34.0 | Must |
| Voice + haptic guidance | 60 | 3 | 90% | 4 | 40.5 | Must |
| Place access details | 90 | 2 | 90% | 5 | 32.4 | Must |
| Subscription | 100 | 2 | 70% | 4 | 35.0 | Must |
| Offline saved routes | 40 | 2 | 85% | 5 | 13.6 | Should |
| Live share | 30 | 3 | 90% | 3 | 27.0 | Must |
| B2B dashboard | 20 | 3 | 70% | 7 | 6.0 | Should |
| AI photo triage | 30 | 2 | 50% | 6 | 5.0 | Later |
| Indoor navigation | 20 | 3 | 40% | 9 | 2.7 | Later |
| Social/community feed | 10 | 1 | 20% | 5 | 0.4 | No |

## 11.3 Delivery milestones

### Milestone 1 — Research complete

- 12 interviews.
- 5 journey studies.
- Personas validated.
- Data audit of 3 boroughs.
- Go/no-go on London.

### Milestone 2 — Design system

- Tokens in Figma and Flutter.
- 30 components.
- Light/dark/high contrast.
- Prototype of 8 core screens.
- Usability test report.

### Milestone 3 — Access graph v1

- 120 km verified segments.
- 500 places.
- 1,000 barriers.
- Routing profile for step-free.
- Data freshness dashboard.

### Milestone 4 — App alpha

- Onboarding.
- Route planning.
- Navigation.
- Reports.
- Place detail.
- Accessibility settings.
- Internal dogfood.

### Milestone 5 — Beta

- 200 users.
- 10 corridors.
- Offline.
- Subscription.
- Live share.
- B2B pilot.

### Milestone 6 — Launch

- App Store/Play.
- Support.
- Incident response.
- PR and partnerships.
- Metrics dashboard.

## 11.4 Acceptance criteria by epic

| Epic | Acceptance criteria |
|---|---|
| EP-01 Onboarding | 10/10 participants complete onboarding; 8/10 start a route in <2 min; screen-reader user completes without assistance |
| EP-02 Access graph | 120 km verified; 2 auditors per route; 90% of segments verified within 90 days; data source displayed |
| EP-03 Routing | 3 profiles; p95 <2 s; hard constraints never violated; score explanation available |
| EP-04 Navigation | Visual/voice/haptic; works offline; reroute <5 s; arrival detection; no crash in 60-min trip |
| EP-05 Reports | Report <45 s; duplicate detection; 2 confirmations publish; moderation SLA <1 h for critical |
| EP-06 Places | 500 places; 90% with entrance photo; verification date; report issue |
| EP-07 Safety | Share link <5 s; expiry; revoke; recipient web page works without app |
| EP-08 Subscription | Purchase/restore; entitlement sync; trial reminder; no dark patterns |
| EP-09 Accessibility | WCAG 2.2 AA; 200% text; VoiceOver/TalkBack; switch access; captions |
| EP-10 B2B | 3 pilot orgs; dashboard shows audits/reports; no PII; export |

## 11.5 Quality assurance plan

### Content QA

- Every route walked by two auditors.
- One auditor with lived experience of the access need.
- Accessibility check at 3 times of day (morning, afternoon, evening).
- Photo review for accuracy and consent.
- Legal review of route descriptions.
- Re-audit every 90 days or after a major report.

### App QA

- Automated test suite on every PR.
- Manual regression before release.
- Accessibility regression every sprint.
- Performance profiling every release.
- Offline/network chaos testing.
- Payment sandbox tests.
- Deep-link/privacy tests.
- Security review before launch.

### Beta QA

- 200 users across profiles.
- Weekly feedback sessions.
- In-app “report a problem.”
- Crash and route failure triage.
- Safety incident log.

## 11.6 Launch readiness checklist

- [ ] 120 km verified, 500 places, 1,000 barriers.
- [ ] 10 corridors signed off.
- [ ] 200 beta users; D7 ≥25%.
- [ ] WCAG 2.2 AA audit passed.
- [ ] Legal terms, privacy policy, DPIA.
- [ ] App Store/Play listings and screenshots.
- [ ] Support inbox and FAQ.
- [ ] Incident response runbook.
- [ ] B2B pilot contracts.
- [ ] Press kit and launch partners.
- [ ] Analytics and dashboards live.
- [ ] Rollback plan tested.

## 11.7 Success metrics

### North Star

**Verified accessible trips completed per weekly active user.**  
Target: **1.6 by month 3; 2.2 by month 6.**

### Funnel

| Stage | Target |
|---|---|
| Install → onboarding complete | 65% |
| Onboarding complete → first route started | 60% |
| First route started → completed | 70% |
| First route completed → account created | 40% |
| Account → first saved route | 55% |

### Retention

| Metric | Month 3 | Month 6 |
|---|---|---|
| D7 | 25% | 30% |
| D30 | 15% | 20% |
| M3 | 8% | 12% |

### Monetisation

| Metric | Target |
|---|---|
| Paywall view → trial | 8% |
| Trial → paid | 40% |
| Download → paid (day 35) | 2.5–3.5% |
| Annual plan share | 55% |
| Refund rate | <3% |
| B2B pilot → paid | 50% |

### Quality and safety

| Metric | Target |
|---|---|
| Crash-free sessions | ≥99.7% |
| Route success rate | ≥80% |
| Route reports | <2% |
| Serious safety incidents | 0 |
| Data freshness (90 days) | ≥90% |
| Moderation SLA (critical) | <1 hour |
| Accessibility audit | WCAG 2.2 AA |

### Community and supply

| Metric | Target |
|---|---|
| Verified places | 500 at launch; 2,000 by month 6 |
| Verified segments | 120 km at launch; 400 km by month 6 |
| Active community reporters | 10% of MAU |
| Verified reports per week | 200 by month 3 |
| Auditor retention | 70% at 3 months |

### B2B

| Metric | Target |
|---|---|
| Pilot organizations | 3 |
| Paid audits by month 6 | 5 |
| B2B ARR by month 12 | £250k |
| API partners by month 12 | 2 |

## 11.8 Go-to-market plan

### Pre-launch (weeks 18–24)

- Lived-experience advisory panel.
- 10 launch partners: disability charities, boroughs, transport groups, venues.
- Waitlist landing page.
- 10 “Access Lines” — curated accessible days out.
- Press previews with real users.
- App Store screenshots focused on clarity and trust.

### Launch (weeks 24–25)

- PR: “The app that tells you if the lift is actually working.”
- Partner co-marketing.
- Community events in London.
- B2B pilot announcements.
- Referral: one month Plus for both parties.

### Post-launch (months 7–12)

- Transit integration.
- Second city (Manchester).
- B2B self-serve.
- Community auditor program.
- Annual accessibility report.
- Expand to Amsterdam/New York via partners.

### ASO keywords

- accessible routes
- wheelchair accessible London
- step-free travel
- accessible toilets near me
- lift status
- disability travel
- stroller friendly routes
- quiet places London

## 11.9 Pricing experiments

- £3.99/month vs £4.99/month.
- £29.99/year vs £34.99/year.
- 7-day trial vs 14-day trial.
- B2B pilot £5k vs £10k.
- Free tier: one saved route vs three.

All experiments must respect the principle that safety and core access remain free.

---

# 12. Approval, open questions, and next steps

## 12.1 Decisions requested

| Decision | Recommendation |
|---|---|
| Concept and positioning | Approve “access is the route” strategy |
| Name | Approve **Throughline** as working title, subject to trademark clearance |
| Visual direction | Approve wayfinding modernism, signal yellow/ink/teal palette |
| MVP scope | Approve London, 10 corridors, 3 profiles, 500 places |
| Business model | Approve free core + Plus + B2B audits/API |
| Technical stack | Approve Flutter + Supabase + Valhalla + Mapbox |
| Roadmap | Approve 24–25-week path to public launch |
| Next step | Approve visual design system and prototype |

## 12.2 Open questions

1. **Name clearance:** Is “Throughline” available in the UK/EU for navigation software? Alternatives: Kerb, Passage, Wayline, Openline.
2. **Launch boroughs:** Which 6 boroughs? Recommend Camden, Islington, Southwark, Lambeth, Westminster, Hackney.
3. **Map provider:** Mapbox licensing vs MapLibre/MapTiler. Decision after cost/offline spike.
4. **Free tier boundary:** One saved route vs three. Recommend one saved route and unlimited live navigation.
5. **Data policy:** Should opt-in trip traces be stored for route quality? Recommend no raw traces; aggregate only.
6. **B2B pricing:** Pilot at £7,500 or £10,000? Recommend £7,500 for first 3 partners.
7. **Accessibility advisory board:** Compensation model and cadence.
8. **Legal review:** Liability disclaimers, emergency service language, data protection.
9. **Localization:** Launch en-GB only; confirm.
10. **Brand lock:** Final logo/icon after user testing.

## 12.3 What happens after approval

1. **Weeks 1–2:** Recruit lived-experience panel; start 12 interviews; commission brand refinement.
2. **Weeks 3–5:** Build Figma design system; prototype 8 core screens; run usability tests.
3. **Weeks 6–7:** Technical spike: routing engine, map style, offline bundle, screen reader.
4. **Weeks 8+:** Flutter implementation begins only after design and architecture sign-off.

## 12.4 Approval checklist

- [ ] I approve the problem, audience, and positioning.
- [ ] I approve the name and brand direction.
- [ ] I approve the MVP scope and launch city.
- [ ] I approve the business model and pricing.
- [ ] I approve the UX/UI system and screen architecture.
- [ ] I approve the Flutter/backend architecture.
- [ ] I approve the 24–25-week roadmap.
- [ ] I authorise visual design and prototyping to begin.

**Signature:** ______________________  
**Date:** ______________________

---

# Appendix A — Copy deck

## A.1 Onboarding

- “Every body has a way through.”
- “Find step-free routes, working lifts, quiet streets, and places that actually work for you.”
- “How do you move?”
- “What makes a route work?”
- “How should we guide you?”
- “Anything else?”
- “Find routes near you.”
- “A first way through.”

## A.2 Plan

- “Where to?”
- “Current location”
- “Routes that work”
- “Near you”
- “2 lift outages near you”
- “Step-free routes available”
- “Choose a starting point”

## A.3 Route

- “Step-free via Westminster”
- “18 min · 1.4 km · 1 lift · 2 benches”
- “Access 94 · Excellent”
- “Verified 2 days ago”
- “Why this route”
- “What to expect”
- “Before you go”
- “No verified route yet.”

## A.4 Navigation

- “Turn right in 40 m.”
- “Step-free. Pavement wide.”
- “Lift out of service ahead. Finding a step-free alternative.”
- “You’re 120 m off the route. Turn around when safe.”
- “You’re here.”

## A.5 Reports

- “Report a barrier”
- “What’s in the way?”
- “Blocks my route”
- “Makes it harder”
- “Minor inconvenience”
- “Thanks. This helps the next person.”
- “Someone already reported this. Confirm it instead?”

## A.6 Subscription

- “Keep access open.”
- “Core navigation is always free.”
- “Plus adds tools for longer, more complex journeys.”
- “Start 7-day free trial.”
- “Continue with Free.”
- “You haven’t been charged.”

## A.7 Privacy

- “We use your location while you navigate. We never sell it.”
- “Your access profile is private.”
- “Links expire automatically.”
- “You can stop sharing at any time.”
- “Export or delete your data in Settings.”

---

# Appendix B — Content style guide

## B.1 Voice

- Calm, exact, candid, warm.
- Short sentences.
- Active voice.
- Specific measurements and names.
- No jargon without explanation.
- No inspiration or pity.

## B.2 Access language

- “Disabled people” (UK default).
- “People with access needs” when broader.
- “Wheelchair user,” not “wheelchair-bound.”
- “Step-free,” not “handicapped accessible.”
- “Accessible toilet,” not “disabled toilet.”
- “Non-disabled,” not “normal.”
- Ask individuals for their preferred terms in user research.

## B.3 Data language

- “Verified 3 days ago by a community auditor.”
- “Reported 12 minutes ago. Not yet verified.”
- “We don’t have verified data for this entrance.”
- “This route may be out of date.”
- Never “100% accessible” or “guaranteed.”

## B.4 Error language

- Say what happened.
- Say what to do.
- Do not blame.
- Do not use “Oops.”
- Example: “We couldn’t calculate a route. Your settings are safe. Try again or call the venue.”

---

# Appendix C — Research sources and references

## C.1 Accessibility and ageing

- World Health Organization, *Disability and health* fact sheet: https://www.who.int/news-room/fact-sheets/detail/disability-and-health
- World Health Organization, *Ageing and health*: https://www.who.int/news-room/fact-sheets/detail/ageing-and-health
- W3C, *Web Content Accessibility Guidelines (WCAG) 2.2*: https://www.w3.org/TR/WCAG22/
- European Commission, *European Accessibility Act*: https://commission.europa.eu/strategy-and-policy/policies/justice-and-fundamental-rights/disability/union-equality-strategy-rights-persons-disabilities-2021-2030/european-accessibility-act_en
- U.S. Department of Justice, *ADA.gov*: https://www.ada.gov/
- UK Government, *Equality Act 2010*: https://www.legislation.gov.uk/ukpga/2010/15/contents

## C.2 Competitors and inspiration

- Google Maps: https://maps.google.com/
- Wheelmap: https://wheelmap.org/
- AccessAble: https://www.accessable.co.uk/
- SoundPrint: https://soundprint.info/
- Be My Eyes: https://www.bemyeyes.com/
- Citymapper: https://citymapper.com/
- Transit: https://transitapp.com/
- BlindSquare: https://blindsquare.com/
- OpenStreetMap: https://www.openstreetmap.org/
- TfL accessibility: https://tfl.gov.uk/transport-accessibility/
- Apple Human Interface Guidelines, Accessibility: https://developer.apple.com/design/human-interface-guidelines/accessibility
- Material Design, Accessibility: https://m3.material.io/foundations/accessible-design/overview

## C.3 Design and technology

- Material 3 Expressive: https://m3.material.io/
- Apple Liquid Glass: https://developer.apple.com/documentation/technologyoverviews/adopting-liquid-glass
- Flutter: https://flutter.dev/
- Riverpod: https://riverpod.dev/
- go_router: https://pub.dev/packages/go_router
- Supabase: https://supabase.com/
- PostGIS: https://postgis.net/
- Valhalla: https://valhalla.github.io/valhalla/
- Mapbox: https://www.mapbox.com/
- MapLibre: https://maplibre.org/
- RevenueCat: https://www.revenuecat.com/
- PostHog: https://posthog.com/
- Sentry: https://sentry.io/

## C.4 Research limitations

- No primary interviews were conducted before this PRD; the research is desk-based and must be validated.
- Competitor features and pricing can change; re-check before launch.
- Market sizing is illustrative and geography-led, not a TAM forecast.
- Legal review is required for accessibility claims, liability, and emergency language.
- The name “Throughline” is a working title pending trademark clearance.

---

# Appendix D — Assumptions register

| ID | Assumption | Risk | Validation |
|---|---|---|---|
| A1 | Disabled users will contribute barrier reports if the process is fast and trusted | Medium | Beta usage; report completion rate |
| A2 | Verifying 120 km of London routes is achievable in 12 weeks | High | Pilot audit velocity |
| A3 | Users will pay £3.99/month for offline and advanced features | Medium | Pricing test; trial conversion |
| A4 | B2B buyers will pay for continuous access data | Medium | 5 B2B interviews; 3 pilots |
| A5 | Mapbox/Valhalla can support custom wheelchair routing at acceptable cost | Medium | Technical spike |
| A6 | A 200-user beta is enough to validate D7 retention | Medium | Beta cohort analysis |
| A7 | Community reports can be trusted with 2 confirmations | Medium | False-positive rate |
| A8 | The brand can feel premium without alienating disabled users | Medium | Brand testing with panel |
| A9 | London is the best launch city | Medium | Data audit; partner commitments |
| A10 | Core navigation can remain free while B2B subsidizes | High | Unit economics model |

---

# Appendix E — Glossary

| Term | Meaning |
|---|---|
| Access graph | Routable network of segments, nodes, lifts, entrances, and barriers with access attributes |
| Access profile | A user’s movement type, needs, and preferences |
| Access Score | A 0–100, explainable score of how well a route fits a profile |
| Barrier | A temporary or permanent obstruction to access |
| Corridor | A verified geographic area of route coverage |
| Segment | A single routable piece of the access graph |
| Verification | Human confirmation of an access attribute or barrier |
| Confidence | How much trust to place in a data point |
| Stale | Data older than its verification window |
| Step-free | A route with no stairs; may still include ramps, lifts, or slopes |
| Plus | Paid consumer subscription |
| B2B | Organization-facing audit and API products |

---

# Appendix F — Final notes

Throughline is deliberately not a generic map, a disability directory, or a charity app. It is a **trust product**. The brand, the data model, the interface, and the business model all reinforce one promise:

> **Know before you go.**

The biggest risk is not competition. It is **trust**. Every design decision should make the product more transparent, more specific, and more accountable. If a route is unverified, say so. If a lift is broken, say so. If the app does not know, say so. That honesty is the moat.

The second biggest risk is **building for disabled people without disabled people**. The lived-experience panel, paid audits, co-design, and accessibility testing are not optional. They are the product development method.

No UI design or Flutter code should begin until this PRD is approved and the primary research plan is funded.

---

**End of document.**



