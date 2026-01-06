import { Router } from 'express';
import { body } from 'express-validator';
import { validate } from '../middleware/validation';
import { strictRateLimiter } from '../middleware/rateLimiter';
import * as authController from '../controllers/auth.controller';

const router = Router();

router.post(
  '/register',
  strictRateLimiter,
  validate([
    body('email').isEmail().normalizeEmail(),
    body('password').isLength({ min: 8 }),
    body('displayName').optional().trim().isLength({ min: 1, max: 100 }),
  ]),
  authController.register
);

router.post(
  '/login',
  strictRateLimiter,
  validate([
    body('email').isEmail().normalizeEmail(),
    body('password').notEmpty(),
  ]),
  authController.login
);

router.post(
  '/social',
  strictRateLimiter,
  validate([
    body('provider').isIn(['google', 'apple', 'twitter']),
    body('token').notEmpty(),
  ]),
  authController.socialLogin
);

export default router;
