import { Router } from 'express';
import { body, param } from 'express-validator';
import { validate } from '../middleware/validation';
import { authenticate } from '../middleware/auth';
import * as categoryController from '../controllers/category.controller';

const router = Router();

router.get('/', authenticate, categoryController.getCategories);

router.post(
  '/',
  authenticate,
  validate([
    body('name').trim().notEmpty().isLength({ max: 50 }),
    body('colorHex').matches(/^#[0-9A-F]{6}$/i),
    body('iconName').optional().trim().isLength({ max: 50 }),
  ]),
  categoryController.createCategory
);

router.delete(
  '/:id',
  authenticate,
  validate([param('id').isUUID()]),
  categoryController.deleteCategory
);

export default router;
