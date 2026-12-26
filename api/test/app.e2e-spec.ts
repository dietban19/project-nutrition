import 'dotenv/config';
import { randomUUID } from 'node:crypto';
import { INestApplication } from '@nestjs/common';
import { Test } from '@nestjs/testing';
import request from 'supertest';
import { App } from 'supertest/types.js';
import { AppModule } from '../src/app.module.js';
import { PrismaService } from '../src/prisma/prisma.service.js';

describe('API and database', () => {
  let app: INestApplication<App>;
  let prisma: PrismaService;

  beforeAll(async () => {
    const module = await Test.createTestingModule({
      imports: [AppModule],
    }).compile();
    app = module.createNestApplication();
    app.setGlobalPrefix('v1');
    await app.init();
    prisma = app.get(PrismaService);
  });

  afterAll(async () => {
    await app?.close();
  });

  it('GET /v1/health', () => {
    return request(app.getHttpServer())
      .get('/v1/health')
      .expect(200, { status: 'ok' });
  });

  it('refuses a custom food without an owner', async () => {
    await expect(
      prisma.food.create({ data: { source: 'CUSTOM', name: 'No owner' } }),
    ).rejects.toThrow(/foods_owner_matches_source/);
  });

  it('erases a user whose recipe uses their own food', async () => {
    const user = await prisma.user.create({
      data: {
        authUid: `test-${randomUUID()}`,
        foods: { create: { source: 'CUSTOM', name: 'Granola' } },
      },
      include: { foods: true },
    });
    const recipe = await prisma.recipe.create({
      data: {
        userId: user.id,
        name: 'Breakfast',
        servings: 1,
        items: {
          create: { foodId: user.foods[0].id, baseAmount: 60, position: 0 },
        },
      },
    });

    await prisma.user.delete({ where: { id: user.id } });

    expect(await prisma.recipe.count({ where: { id: recipe.id } })).toBe(0);
    expect(await prisma.food.count({ where: { ownerId: user.id } })).toBe(0);
  });
});
