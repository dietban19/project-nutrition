# User Stories and Journeys

Status: Draft 1, 2026-12-26
Related: [requirements.md](requirements.md), [roadmap.md](roadmap.md)

IDs in brackets refer to requirements.md.

## 1. Personas

These are assumptions to test with real people, not research findings.

| Persona                           | Goal                 | Frustration                                          |
| --------------------------------- | -------------------- | ---------------------------------------------------- |
| **Maya, 34**, office worker       | Lose weight steadily | Does not know what to change when progress stalls    |
| **Dev, 23**, new to the gym       | Gain muscle          | Misses his protein target and runs out of meal ideas |
| **Ruth, 58**, health-conscious    | Maintain her weight  | Finds tracking apps cluttered and judgmental         |
| **Sam, 16**, student (1.0, gated) | Eat well for sport   | Sees diet advice online that is not meant for teens  |

## 2. User journeys

### Journey A: First day (MVP)

1. Maya installs the app and creates an account.
2. She enters her date of birth. The app confirms she is an adult.
3. She reads why health data is needed and gives consent.
4. She enters height, weight, activity and goal, then completes the safety check.
5. She sees her targets and how they were calculated.
6. She searches for her breakfast, sets the amount and logs it.
7. The home screen shows what she has eaten and what remains.

**Other paths:** under the minimum age, sign-up stops and no health data is saved. If the safety check rules out targets, the app explains why and suggests professional support.

### Journey B: Normal day (MVP)

1. Dev weighs himself and enters it. The chart updates.
2. He re-logs his usual breakfast from recent foods.
3. He searches for lunch, finds no match and creates a custom food.
4. He checks his remaining protein before dinner.
5. He logs dinner and marks the day as fully logged.

**Other paths:** if food search is unavailable, recent and custom foods still work.

### Journey C: Weekly check-in (MVP)

1. After 14 days or more, Maya opens her weekly check-in.
2. It compares her average weight for the last two weeks with her goal.
3. It suggests 100 kcal less and explains why.
4. She accepts. The new target starts tomorrow and past days stay the same.

**Other paths:** with too few weigh-ins or logged days, the target stays and the app says what is missing. If she declines, nothing changes.

### Journey D: What should I cook? (1.0)

1. Dev has 700 kcal and 45 g of protein left.
2. He opens recipes and sees the best fits first.
3. He filters out peanuts and anything over 30 minutes.
4. He picks a recipe, sets one serving, cooks it and logs it in one tap.

### Journey E: Trial to subscription (1.0)

1. Ruth sees the price, trial length and renewal date before starting.
2. She uses the app during the trial.
3. She subscribes or cancels through her app store.
4. If she cancels, she can still view, export and delete her data.

### Journey F: Leaving (MVP)

1. Ruth opens settings and exports her data.
2. She chooses to delete her account, sees what will be removed and confirms.
3. She is signed out and receives a confirmation email.

## 3. MVP stories

Priority: **Must** is needed for the beta. **Should** is cut first if time runs out.

### Account and profile

**US-01 (Must): As a new user, I want to create an account so my data is saved.** [FR-01]

- Given a valid email and password, when I sign up, then my account is created.
- Given an email already in use, then the message does not reveal whether that account exists.
- Given I forgot my password, then I can reset it by email.

**US-02 (Must): As the owner, I want age checked first so the beta stays adults-only.** [FR-02]

- Given a birth date under 18, then sign-up stops and no health data is stored.
- Given someone turns 18 today, then they can continue.

**US-03 (Must): As a user, I want to enter my details and goal so my targets fit me.** [FR-03, FR-05]

- Given I use pounds and feet, then values convert correctly and display in my units.
- Given an impossible value, then I see which field to correct.
- Given my BMI is under 18.5, then the weight-loss goal is unavailable.

**US-04 (Must): As a user, I want a safety check so I do not get unsuitable targets.** [FR-06, HS-02, HS-07]

- Given I select any listed situation, then I get no targets and see supportive next steps.
- Then only the outcome is stored, not which situation I selected.

**US-05 (Should): As a user, I want to edit my profile so targets stay relevant.** [FR-04]

- Given I change my goal, then I preview the new targets before saving.

### Targets

**US-06 (Must): As a user, I want daily calorie and macro targets so I know what to aim for.** [FR-07, FR-09]

- Given the test example in requirements.md, then I see 2,350 kcal, 128 g protein, 78 g fat and 283 g carbs.
- Given a result below the lower limit, then the limit is used and explained.

**US-07 (Must): As a user, I want to know how targets were set so I can trust them.** [FR-08, HS-01]

- When I tap "How is this calculated?", then I see the inputs, method and non-medical notice.

### Food log

**US-08 (Must): As a user, I want to search for a food so I can log it without looking up nutrition.** [FR-10]

- Given I type 2 or more letters, then matching foods appear with calories per amount.
- Given no results, then I can create a custom food.
- Given the source fails, then I see a retry option plus recent and custom foods.

**US-09 (Must): As a user, I want to log an amount so totals match what I ate.** [FR-11, FR-13, FR-17]

- Given a food has 200 kcal per 100 g, when I log 150 g, then 300 kcal is added.
- Then remaining calories and macros update immediately.
- Given a nutrient is missing from the source, then it shows as unknown, not zero.

**US-10 (Must): As a user, I want to fix or delete an entry so mistakes do not affect my day.** [FR-12]

- When I change or delete an entry, then the day's totals update.

**US-11 (Must): As a user, I want custom foods so I can log things search does not have.** [FR-14]

- Given I enter a name, serving, calories and macros, then I can log it and reuse it.
- Then no other user can see it.

**US-12 (Should): As a user, I want recent foods so logging is fast.** [FR-15]

- Given I logged a food before, then I can log it again in 3 taps or fewer.

**US-13 (Must): As a user, I want to mark a day complete so partial days do not mislead my check-in.** [FR-16]

- Given a day is not marked, then it does not count toward the 5 required days.

### Weight and weekly program

**US-14 (Must): As a user, I want to record my weight each day so I can follow my trend.** [FR-19]

- Given I already entered a weight today, then a new one replaces it after I confirm.

**US-15 (Must): As a user, I want a weight chart with an average so daily swings do not worry me.** [FR-20]

- Then I see daily points and a 7-day average.
- Given missing days, then the average uses available entries and does not invent values.

**US-16 (Must): As a user, I want a weekly adjustment so my plan follows my real progress.** [FR-21, FR-22]

- Given fewer than 14 days of use, then the target does not change.
- Given too little data, then I see exactly what is missing.
- Given my goal is to lose and my average fell 0.1%, then the app suggests 100 kcal less, within the limit.
- Given my goal is to lose and my average fell 1.2%, then the app suggests 100 kcal more.
- Then nothing changes until I accept.

### Data control

**US-17 (Must): As a user, I want to delete my account so I control my data.** [FR-31]

- Then I can do it entirely inside the app, and I am told when removal finishes.

**US-18 (Should): As a user, I want to export my data so I can keep a copy.** [FR-30]

- Then the file has my profile, targets, food log and weights.

**US-19 (Must): As a user, I want my records kept private.** [SP-05]

- Given another user's record ID, when I request it, then access is refused.

## 4. Version 1.0 stories

| ID    | Story                                                                                 | Requirements   |
| ----- | ------------------------------------------------------------------------------------- | -------------- |
| US-20 | As a user, I want recipes ranked by my remaining macros so I know what to cook        | FR-24          |
| US-21 | As a user, I want to filter by diet, allergen and time so results suit me             | FR-25, HS-06   |
| US-22 | As a user, I want to scale and log a recipe so I do not enter each ingredient         | FR-26          |
| US-23 | As a user, I want to save favourites so I can cook them again                         | FR-27          |
| US-24 | As a user, I want to see trial terms clearly so I am not surprised by a charge        | FR-32, FR-33   |
| US-25 | As a former subscriber, I want to reach my history so I do not lose my records        | FR-34          |
| US-26 | As a user, I want optional reminders so I remember to log                             | FR-23          |
| US-27 | As a teen, I want balanced-eating guidance made for my age so I am not pushed to diet | TN-01 to TN-06 |

## 5. Later stories

| ID    | Story                                                                  | Requirements              |
| ----- | ---------------------------------------------------------------------- | ------------------------- |
| US-28 | As a user, I want AI to create a recipe from my macros and ingredients | FR-28, FR-29, SP-12       |
| US-29 | As a user, I want to scan a barcode to log packaged food               | FR-18                     |
| US-30 | As a user, I want weight to sync with my phone's health app            | Requirement to be written |

## 6. Definition of done

A story is done when its acceptance criteria pass on iOS and Android, its rules have automated tests, error and empty states work, screen reader labels exist, and no health data appears in logs.
