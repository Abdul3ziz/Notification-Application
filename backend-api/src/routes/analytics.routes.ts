import { Router } from 'express';
import { authenticate, requireAdmin } from '../middleware/auth';

const router = Router();

// Placeholder for analytics routes
router.get('/deliveries', authenticate, requireAdmin, (req, res) => {
  res.json({ message: 'Analytics endpoint - to be implemented' });
});

export default router;
