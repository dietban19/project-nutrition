import { defineConfig } from 'vitest/config';

export default defineConfig({
  resolve: { tsconfigPaths: true },
  test: {
    globals: true,
    root: './',
    setupFiles: ['./test/use-test-database.ts'],
    include: ['**/*.e2e-spec.ts'],
  },
});
