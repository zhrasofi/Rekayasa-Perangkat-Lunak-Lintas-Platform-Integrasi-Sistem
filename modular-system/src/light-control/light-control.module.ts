import { Module } from '@nestjs/common';
import { LightControlController } from './infrastructure/light-control.controller.js';
import { LightControlService } from './application/light-control.service.js';

@Module({
  controllers: [LightControlController],
  providers: [LightControlService],
  exports: [LightControlService],
})
export class LightControlModule {}