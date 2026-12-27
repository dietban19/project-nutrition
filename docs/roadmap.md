# Roadmap

Status: Draft 1, 2026-12-26
Related: [requirements.md](requirements.md), [user-stories.md](user-stories.md)

## 1. Constraints

- One developer, about 10 hours a week
- MVP in about 4 weeks: **40 hours**
- Public launch in about 3 months: **130 hours in total**

The MVP fits only if scope stays fixed and infrastructure stays simple. Hour figures are planning estimates; compare them with actual time each week.

## 2. Timeline

| Stage               | Dates            | Hours | Result                                  |
| ------------------- | ---------------- | ----- | --------------------------------------- |
| 1. MVP              | Dec 28 to Jan 24 | 40    | Adults-only core loop on test builds    |
| 2. Beta and recipes | Jan 25 to Feb 21 | 40    | Closed beta, then macro-matched recipes |
| 3. Launch           | Feb 22 to Mar 28 | 50    | Subscription, reviews, public release   |
| 4. After launch     | From Mar 29      | Open  | AI recipes, barcodes, health sync       |

## 3. Stage 1: MVP

| Week               | Work                                                                                                      | Stories             | Hours |
| ------------------ | --------------------------------------------------------------------------------------------------------- | ------------------- | ----- |
| 1: Dec 28 to Jan 3 | Rough screens for the core loop; repo, Expo app, NestJS API, database, basic CI, one deployed environment | None                | 10    |
| 2: Jan 4 to 10     | Managed sign-in, age check, profile, safety check, targets with tests                                     | US-01 to 04, 06, 07 | 10    |
| 3: Jan 11 to 17    | Food search with caching, food log, custom foods, daily totals                                            | US-08 to 11, 13     | 10    |
| 4: Jan 18 to 24    | Weight chart, weekly adjustment, deletion, access tests, test builds                                      | US-14 to 17, 19     | 10    |

US-05, US-12 and US-18 (the "Should" stories) have no hours in this plan. Do them in Stage 2 unless work finishes early.

**Start in week 1, because these involve waiting:**

- Apple and Google developer accounts
- USDA API key
- A list of at least 15 adult Android testers and several iPhone testers
- First contact with a dietitian and a privacy lawyer

**Exit check:** the full loop works on a real iPhone and Android phone, calculation tests pass, and one user cannot reach another's data.

## 4. Stage 2: Beta and recipes

| Week            | Work                                                                                  | Hours |
| --------------- | ------------------------------------------------------------------------------------- | ----- |
| 5: Jan 25 to 31 | Start Google closed test and TestFlight; add export, recent foods and profile editing | 10    |
| 6: Feb 1 to 7   | Fix the biggest beta problems; choose a recipe source and confirm its licence         | 10    |
| 7: Feb 8 to 14  | Recipe data, nutrition calculation, ranking by remaining macros                       | 10    |
| 8: Feb 15 to 21 | Filters, allergen warnings, servings, one-tap logging, favourites                     | 10    |

New personal Google Play accounts need at least 12 testers opted in for 14 days in a row before applying for public release ([Google's rule](https://support.google.com/googleplay/android-developer/answer/14151465?hl=en)). Starting in week 5 keeps this off the critical path.

**Recipe starting point:** 50 to 100 checked recipes are enough to test whether ranking by macros is useful.

**Exit check:** testers reach a weekly check-in and use at least one matched recipe. If week-2 logging is well below 40%, fix logging before adding more.

## 5. Stage 3: Launch

| Week             | Work                                                                  | Hours |
| ---------------- | --------------------------------------------------------------------- | ----- |
| 9: Feb 22 to 28  | Subscription, free trial, restore, access after cancellation          | 10    |
| 10: Mar 1 to 7   | Dietitian and legal feedback; teen decision; privacy policy and terms | 10    |
| 11: Mar 8 to 14  | Reminders, accessibility, security checks, backup restore test        | 10    |
| 12: Mar 15 to 21 | Store pages, final beta fixes, submit to both stores                  | 10    |
| 13: Mar 22 to 28 | Fix review issues, release, monitor                                   | 10    |

**Teen decision (Mar 7):** the plan has no hours for building a teen mode. If both professional approvals are in place by then, choose between delaying launch to build it or adding it in the first update. **Default: launch 18+, then add teens.**

**Launch check:**

- [ ] All Must stories pass on both platforms
- [ ] Dietitian has approved the adult calculation rules
- [ ] Privacy policy and terms have been reviewed
- [ ] Account deletion works end to end
- [ ] Purchase, trial, restore and cancel tested in both stores
- [ ] Backup restored successfully
- [ ] No health data in logs or analytics
- [ ] Alerts and a support email are working

## 6. Stage 4: After launch

Suggested order:

1. **Teen mode**, if approved and not already released
2. **AI recipes:** nutrition calculated from the food database, allergen checks, per-user limits
3. **Barcode scanning**, after choosing a source with good Canadian coverage
4. **Apple Health and Health Connect sync**
5. More countries and languages

## 7. Technology plan

The proposed list is reasonable for a mature product but too large for 40 hours. Use the smallest set that supports the MVP.

| Decision               | Technology                                                                    | Reason                                                                   |
| ---------------------- | ----------------------------------------------------------------------------- | ------------------------------------------------------------------------ |
| **Use now**            | TypeScript, React Native, Expo, NestJS, PostgreSQL, Prisma, Jest, Git, GitHub | Core of the app                                                          |
| **Use now**            | Cloud Run, Cloud SQL, Docker                                                  | One small environment. Cloud SQL bills while idle, so set a budget alert |
| **Keep minimal**       | GitHub Actions                                                                | Lint, type check and tests only                                          |
| **Keep minimal**       | Figma                                                                         | Rough core screens only                                                  |
| **Replace for now**    | Jira, Confluence                                                              | GitHub Issues and these files are enough for one person                  |
| **Add later**          | Terraform                                                                     | Useful once a second environment is needed                               |
| **Add later**          | Gemini                                                                        | Only when AI recipes start; call it directly from NestJS                 |
| **Drop unless needed** | Agno                                                                          | It is a Python framework, so it would add a second backend language      |
| **Drop unless needed** | MCP, RAG                                                                      | A structured request plus a database query should cover AI recipes       |
| **Add**                | Managed authentication                                                        | Saves time and avoids handling passwords                                 |
| **Add at Stage 3**     | A subscription service or library                                             | Handles purchase differences between stores                              |

## 8. Risks

| Risk                                                 | Effect                               | Response                                                                                |
| ---------------------------------------------------- | ------------------------------------ | --------------------------------------------------------------------------------------- |
| Scope is too big for 40 hours                        | MVP slips                            | Cut "Should" stories first, then chart polish. Never cut safety or access checks        |
| Recipes, the main differentiator, are not in the MVP | Beta shows a fairly ordinary tracker | Tell testers what is coming; build recipes immediately after                            |
| Food data lacks Canadian products                    | Logging is frustrating               | Custom foods now; record failed searches without user identity; compare a second source |
| Targets harm someone                                 | Injury, store rejection, liability   | Limits, safety check, dietitian review                                                  |
| Teen dieting risk                                    | Serious health and legal harm        | Separate teen experience and launch gate                                                |
| Google testers drop out                              | Public release delayed               | Recruit 15 or more and start in week 5                                                  |
| Professional reviews take longer or cost more        | Launch slips                         | Contact in week 1; get quotes before Stage 2                                            |
| Store review rejects the app                         | Launch slips                         | Submit in week 12, leaving a week for fixes                                             |

## 9. Next actions

1. Answer the open questions in [requirements.md](requirements.md#12-open-questions).
2. Create the developer accounts and request the USDA key.
3. Ask 5 likely users how they track food and choose meals now.
4. Sketch the core screens: onboarding, today, food search, weight, weekly check-in.
5. Create a GitHub issue for each Must story.
