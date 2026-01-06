import { Response } from 'express';
import { AuthRequest } from '../middleware/auth';
import User from '../models/User';
import { AppError } from '../middleware/errorHandler';

export const getProfile = async (req: AuthRequest, res: Response) => {
  try {
    const user = await User.findByPk(req.userId!);

    if (!user) {
      throw new AppError('User not found', 404);
    }

    res.json({
      id: user.id,
      email: user.email,
      displayName: user.displayName,
      photoUrl: user.photoUrl,
      preferredLanguage: user.preferredLanguage,
      createdAt: user.createdAt,
      lastLoginAt: user.lastLoginAt,
    });
  } catch (error) {
    throw error;
  }
};

export const updateProfile = async (req: AuthRequest, res: Response) => {
  try {
    const { displayName, preferredLanguage } = req.body;

    const user = await User.findByPk(req.userId!);
    if (!user) {
      throw new AppError('User not found', 404);
    }

    await user.update({
      displayName: displayName || user.displayName,
      preferredLanguage: preferredLanguage || user.preferredLanguage,
    });

    res.json({
      id: user.id,
      email: user.email,
      displayName: user.displayName,
      photoUrl: user.photoUrl,
      preferredLanguage: user.preferredLanguage,
    });
  } catch (error) {
    throw error;
  }
};

export const updateFCMToken = async (req: AuthRequest, res: Response) => {
  try {
    const { fcmToken } = req.body;

    const user = await User.findByPk(req.userId!);
    if (!user) {
      throw new AppError('User not found', 404);
    }

    await user.update({ fcmToken });

    res.json({ message: 'FCM token updated successfully' });
  } catch (error) {
    throw error;
  }
};
