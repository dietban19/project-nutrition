import 'dotenv/config';
import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module.js';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);
  app.setGlobalPrefix('v1');
  app.enableShutdownHooks();
  if (process.env.NODE_ENV !== 'production') {
    // Lets the browser preview of the app call the API. Phones do not need this.
    app.enableCors({ origin: /^http:\/\/localhost:\d+$/ });
  }
  await app.listen(process.env.PORT ?? 3000);
}
await bootstrap();
