
export class LightStatus {
  isOn: boolean;
  brightness: number;

  constructor(isOn: boolean = false, brightness: number = 0) {
    this.isOn = isOn;
    this.brightness = brightness;
  }

  toggle(): void {
    this.isOn = !this.isOn;
  }
}