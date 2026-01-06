import { Router } from 'express';
import { body } from 'express-validator';
import { validate } from '../middleware/validation';
import { authenticate } from '../middleware/auth';
import * as userController from '../controllers/user.controller';

const router = Router();

router.get('/profile', authenticate, userController.getProfile);

router.put(
  '/profile',
  authenticate,
  validate([
    body('displayName').optional().trim().isLength({ min: 1, max: 100 }),
    body('preferredLanguage').optional().isIn(['en', 'ar']),
  ]),
  userController.updateProfile
);

router.put(
  '/fcm-token',
  authenticate,
  validate([body('fcmToken').notEmpty()]),
  userController.updateFCMToken
);

export default router;
