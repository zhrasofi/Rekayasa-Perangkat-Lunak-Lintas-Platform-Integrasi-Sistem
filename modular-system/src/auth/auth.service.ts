import { Injectable, UnauthorizedException } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';

@Injectable()
export class AuthService {
  constructor(private jwtService: JwtService) {}

  async login(username: string, password: string) {
    if (username !== 'admin' || password !== 'password123') {
      throw new UnauthorizedException('Username atau password salah');
    }

    const payload = {
      sub: '1',
      username: username,
      role: 'admin',
    };

    return {
      access_token: await this.jwtService.signAsync(payload),
    };
  }
}