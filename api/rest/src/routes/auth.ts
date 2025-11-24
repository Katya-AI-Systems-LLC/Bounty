import { Router } from 'express';
import { login, register, refreshToken } from '../controllers/auth';

export const authRouter = Router();

authRouter.post('/login', login);
authRouter.post('/register', register);
authRouter.post('/refresh', refreshToken);

