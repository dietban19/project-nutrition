# Nutrition app

Evenplate (placeholder name) sets calorie and macro targets, logs food and weight, and adjusts targets each week.

| Folder | What it is |
|---|---|
| `mobile/` | The phone app: React Native with Expo |
| `api/` | The API: NestJS, with Prisma and PostgreSQL. `api/openapi.yaml` is the contract with the app |

## Set up once

You need [Node.js](https://nodejs.org) 22.18 or later, a free [Supabase](https://supabase.com) project, and Expo Go on your phone.

1. **Database.** Create a Supabase project. Choose a Canadian region if it is offered.
2. **Turn off its public API.** In Supabase, open Integrations > Data API and turn off **Enable Data API**. This app reaches the database only through its own API. With this left on, Supabase may also serve the tables directly to the internet.
3. **API.** In Supabase, click **Connect** and copy the **Session pooler** address. Then:

   ```
   cd api
   npm install
   cp .env.example .env
   ```

   Paste the address into `.env` as `DATABASE_URL`, with your database password in it. If the password has symbols such as `@` or `#`, [percent-encode](https://developer.mozilla.org/en-US/docs/Glossary/Percent-encoding) them. Then create the tables:

   ```
   npm run db:deploy
   ```

4. **App.**

   ```
   cd mobile
   npm install
   ```

## Run it

Use two terminals.

```
cd api
npm run start:dev
```

```
cd mobile
npm start
```

Scan the QR code with your phone (Camera on iPhone, Expo Go on Android). The phone and computer must be on the same Wi-Fi. The first screen says **Connected to the API** when everything works. You can also press `w` to open it in a browser.

If it can't reach the API, check that the API terminal is still running, and that your computer's firewall allows port 3000.

Expo Go works until Google sign-in is added. After that, the app needs its own development build.

## Check your changes

| | `api/` | `mobile/` |
|---|---|---|
| Types and build | `npm run build` | `npm run typecheck` |
| Lint | `npm run lint` | `npm run lint` |
| Tests | `npm run test:e2e` | None yet |

GitHub runs all of these on every pull request to `develop` or `main` (`.github/workflows/checks.yml`).

The API tests never use your Supabase database. They need a separate PostgreSQL database, set as `TEST_DATABASE_URL` in `api/.env`, and stop if it is missing. To run them on your computer, with PostgreSQL installed and running:

```
createdb nutrition_test
cd api
DATABASE_URL="postgresql://localhost:5432/nutrition_test" npm run db:deploy
npm run test:e2e
```

Run the `db:deploy` line again after each new migration. If your PostgreSQL needs a user name and password, add them to both addresses: `postgresql://USER:PASSWORD@localhost:5432/nutrition_test`.

## Change the database

Edit `api/prisma/schema.prisma`, then run `npm run db:migrate` in `api/` and commit the new folder in `prisma/migrations`.

## Secrets

This repository is public. Real keys and passwords go in `.env` files, which Git ignores.
