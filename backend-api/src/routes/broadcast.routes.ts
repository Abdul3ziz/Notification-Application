import { Router } from 'express';
import { body, query, param } from 'express-validator';
import { validate } from '../middleware/validation';
import { authenticate, requireAdmin } from '../middleware/auth';
import * as broadcastController from '../controllers/broadcast.controller';

const router = Router();

router.get(
  '/',
  authenticate,
  validate([
    query('page').optional().isInt({ min: 1 }),
    query('limit').optional().isInt({ min: 1, max: 100 }),
  ]),
  broadcastController.getBroadcasts
);

router.post(
  '/',
  authenticate,
  requireAdmin,
  validate([
    body('title').trim().notEmpty().isLength({ max: 200 }),
    body('message').trim().notEmpty().isLength({ max: 1000 }),
    body('imageUrl').optional().isURL(),
    body('linkUrl').optional().isURL(),
    body('openInApp').optional().isBoolean(),
    body('scheduledAt').optional().isISO8601(),
  ]),
  broadcastController.createBroadcast
);

router.put(
  '/:id/read',
  authenticate,
  validate([param('id').isUUID()]),
  broadcastController.markAsRead
);

export default router;
