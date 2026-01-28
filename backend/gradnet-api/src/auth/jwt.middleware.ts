import { Injectable, UnauthorizedException } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';

@Injectable()
export class JwtMiddleware {
  constructor(private jwtService: JwtService) {}

  use(req: any, res: any, next: () => void) {
    const auth = req.headers['authorization'];
    if (!auth) throw new UnauthorizedException('No token');

    const token = auth.replace('Bearer ', '');

    try {
      const payload = this.jwtService.verify(token);
      req.user = payload;   // 🔥 attach user
      next();
    } catch {
      throw new UnauthorizedException('Invalid token');
    }
  }
}
