import { config } from 'dotenv';

// Runs before the tests load the app, so the app connects to the test database.
const { parsed } = config({ quiet: true });
const url = process.env.TEST_DATABASE_URL;

if (!url) {
  throw new Error(
    'TEST_DATABASE_URL is missing. The tests need their own database: see "Check your changes" in README.md.',
  );
}

if (
  url === parsed?.DATABASE_URL ||
  /\.supabase\.(co|com)$/.test(new URL(url).hostname)
) {
  throw new Error(
    'TEST_DATABASE_URL points to the development database. Use a separate database for the tests.',
  );
}

process.env.DATABASE_URL = url;
