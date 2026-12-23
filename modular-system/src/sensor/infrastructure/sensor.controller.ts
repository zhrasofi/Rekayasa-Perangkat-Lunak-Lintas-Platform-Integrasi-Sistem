
import {
    Controller,
    Get,
    UseGuards,
} from '@nestjs/common';

import { AuthGuard } from '@nestjs/passport';
import { SensorService } from '../sensor.service.js';

@Controller('sensor')
@UseGuards(AuthGuard('jwt'))
export class SensorController {
    constructor(
        private readonly sensorService: SensorService,
    ) {}

    // Endpoint khusus untuk Mobile (BFF Mobile)
    @Get('mobile/dashboard')
    getMobileView() {
        return this.sensorService.getSummaryForMobile();
    }

    // Endpoint khusus untuk Web (BFF Web)
    @Get('web/analytics')
    getWebView() {
        return this.sensorService.getFullDetailsForWeb();
    }
}