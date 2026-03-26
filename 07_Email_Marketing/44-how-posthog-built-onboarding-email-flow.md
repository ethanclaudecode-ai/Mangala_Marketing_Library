# How PostHog Built Their Onboarding Email Flow (with Performance Data)

**Source:** https://posthog.com/blog/how-we-built-email-onboarding

---

![Featured Image](./media/44-how-posthog-built-onboarding-email-flow_1.jpg)
![Content Image](./media/44-how-posthog-built-onboarding-email-flow_2.jpg)
![Content Image](./media/44-how-posthog-built-onboarding-email-flow_3.jpg)
![Content Image](./media/44-how-posthog-built-onboarding-email-flow_4.jpg)

## Overview

PostHog's iterative journey through 7 major versions of their email onboarding flow — a rare look at real performance data and lessons learned over years.

## The Evolution

### Version 1.0 (2022) — Simple Start
- Powered by Mailchimp
- No welcome emails, monthly changelog only for 660 opted-in users
- Imported 30,000+ users (allowed by T&Cs, zero complaints)
- Problem: Mailchimp pricing skyrocketed due to volume

### Version 2.0 (2022-2023) — Welcome + Ingestion Checks
- Moved to Customer.io (transparent pricing)
- Added welcome email (1-hour delay after signup, so users have data)
- Added checks after 24, 96, 168 hours for ingestion
- Problem: Ingestion checks were unreliable, users got wrong emails

### Version 3.0 (2023) — More Product Coverage
- Added more product feature emails
- Conversion: user login within one week of opening email
- **Performance:** 56% open rate, 7.4% CTR, 3% conversion, 0.6% unsubscribe

### Version 3.1 — Personal Recommendations
- Role-based emails (engineers → Product for Engineers newsletter, founders → startup program)
- **Engineer email: 68% open rate, 16% CTR** — best performing!
- Earned replies from users (fed back into improvements)

### Version 3.3 — Experiments
- Removed founder email (too successful, cannibalized revenue)
- Most subtle copy changes proved inconclusive
- Lottie's hedgehog art outperformed screenshots by 1-2% CTR

### Version 4.0 — Complex & Growing
- 28 separate emails (max 6 per user over several weeks)
- Changed conversion to "user enabling billing within one week"
- **Performance:** 52% open, 4% CTR, 6% conversion, 0.4% unsubscribe
- ICP scoring via HubSpot (later removed — felt too salesy)

### Version 5.0 — Personalized by Product Choice
- 53+ emails, 38 timed events
- Based on in-app onboarding choice (analytics/replays/flags/surveys)
- Added time block: stop after 2 emails if not activated (6-week pause)
- **Performance:** 50% open, 2.4% CTR, 3.5% conversion, 0.4% unsubscribe

### Version 6.0 — Simplified + Personality
- Linear flow, simpler architecture
- More sassy/anarchic tone (called out product names, used memes)
- 50%+ emails from founder's personal address
- Told users exactly how many emails to expect (1/week for 6 weeks)
- **Performance:** 52% open, 3.1% CTR, 2.2% conversion, 0.3% unsubscribe

### Version 7.0 (2025) — Cross-Sell Focus
- Emphasized cross-sell for complementary products
- Tied flow to in-app onboarding events
- 100% emails from founder (automated but personal)
- New dark-mode compatible design
- Meme-heavy

## Key Benchmarks
- **Open rate:** >40% OK, >50% goal
- **CTR:** >4% OK, >6% goal
- **Conversion:** >3% OK, >5% goal
- **Unsubscribe:** <1% OK, 0% goal

## 5 Definite Learnings

1. **Email works for engineers** — if it adds value and is well-written, low unsubscribe rates disprove the myth
2. **You can send more emails than you think** — low unsubscribe rate + transparent about count + genuinely useful content
3. **Users prefer fun art to screenshots** — cute hedgehog wins every time (small margin)
4. **Personalization matters** — right content, right time, right way (not just name tags)
5. **Delayed welcome email** — let users ingest data first, then send guidance
