import { Router } from 'express';
import { body, query, param } from 'express-validator';
import { validate } from '../middleware/validation';
import { authenticate } from '../middleware/auth';
import * as reminderController from '../controllers/reminder.controller';

const router = Router();

router.get(
  '/',
  authenticate,
  validate([
    query('page').optional().isInt({ min: 1 }),
    query('limit').optional().isInt({ min: 1, max: 100 }),
    query('categoryId').optional().isUUID(),
    query('status').optional().isIn(['active', 'paused', 'completed']),
  ]),
  reminderController.getReminders
);

router.get(
  '/:id',
  authenticate,
  validate([param('id').isUUID()]),
  reminderController.getReminderById
);

router.post(
  '/',
  authenticate,
  validate([
    body('title').trim().notEmpty().isLength({ max: 200 }),
    body('description').optional().trim().isLength({ max: 1000 }),
    body('scheduledTime').isISO8601(),
    body('recurrenceType').isIn(['none', 'daily', 'weekly', 'monthly', 'custom']),
    body('categoryId').optional().isUUID(),
    body('notificationId').isInt(),
  ]),
  reminderController.createReminder
);

router.put(
  '/:id',
  authenticate,
  validate([
    param('id').isUUID(),
    body('title').optional().trim().notEmpty().isLength({ max: 200 }),
    body('description').optional().trim().isLength({ max: 1000 }),
    body('scheduledTime').optional().isISO8601(),
    body('status').optional().isIn(['active', 'paused', 'completed']),
  ]),
  reminderController.updateReminder
);

router.delete(
  '/:id',
  authenticate,
  validate([param('id').isUUID()]),
  reminderController.deleteReminder
);

export default router;
