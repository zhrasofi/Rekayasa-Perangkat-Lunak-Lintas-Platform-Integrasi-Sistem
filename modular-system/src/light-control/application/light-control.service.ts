
import { Injectable } from '@nestjs/common';
import { LightStatus } from '../domain/light-status.entity.js';

@Injectable()
export class LightControlService {
  private lightStatus = new LightStatus(false, 0);

  // Untuk aplikasi Mobile
  getMobileStatus() {
    return {
      isOn: this.lightStatus.isOn,
      brightness: this.lightStatus.brightness,
    };
  }

  // Untuk Dashboard Web
  getWebStatus() {
    return {
      isOn: this.lightStatus.isOn,
      brightness: this.lightStatus.brightness,
    };
  }

  // Untuk mengubah status lampu
  toggleLight() {
    this.lightStatus.toggle();

    this.lightStatus.brightness = this.lightStatus.isOn ? 70 : 0;

    return this.getWebStatus();
  }
}