
import { NestFactory } from '@nestjs/core';
import { AppModule, ObserveInstrument } from './app.module.js';

async function bootstrap() {
  // Inisialisasi aplikasi NestJS
  const app = await NestFactory.create(AppModule, {
    instrument: ObserveInstrument,
  });

  // Konfigurasi keamanan CORS
  app.enableCors({
    origin: '*',
    methods: 'GET,HEAD,PUT,PATCH,POST,DELETE',
    allowedHeaders: 'Content-Type, Authorization',
  });

  // Menjalankan server pada port 3000
  await app.listen(process.env.PORT ?? 3000);
}

await bootstrap();