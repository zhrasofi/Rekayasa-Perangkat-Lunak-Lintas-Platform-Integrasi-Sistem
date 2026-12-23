
import { Controller, Get, Post } from '@nestjs/common';
import { LightControlService } from '../application/light-control.service.js';

@Controller('light-control')
export class LightControlController {
  constructor(
    private readonly lightControlService: LightControlService,
  ) {}

  // Endpoint Mobile
  @Get('mobile')
  getMobileStatus() {
    return this.lightControlService.getMobileStatus();
  }

  // Endpoint Web
  @Get('web')
  getWebStatus() {
    return this.lightControlService.getWebStatus();
  }

  // Endpoint Toggle Lampu
  @Post('toggle')
  toggleLight() {
    return this.lightControlService.toggleLight();
  }
}