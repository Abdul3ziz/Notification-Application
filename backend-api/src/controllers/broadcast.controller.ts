import { Response } from 'express';
import { AuthRequest } from '../middleware/auth';
import Broadcast from '../models/Broadcast';
import BroadcastDelivery from '../models/BroadcastDelivery';
import User from '../models/User';
import { AppError } from '../middleware/errorHandler';
import { sendPushNotification } from '../config/firebase';

export const getBroadcasts = async (req: AuthRequest, res: Response) => {
  try {
    const { page = 1, limit = 20 } = req.query;

    const broadcasts = await Broadcast.findAndCountAll({
      limit: Number(limit),
      offset: (Number(page) - 1) * Number(limit),
      order: [['createdAt', 'DESC']],
    });

    res.json({
      broadcasts: broadcasts.rows,
      total: broadcasts.count,
      page: Number(page),
      totalPages: Math.ceil(broadcasts.count / Number(limit)),
    });
  } catch (error) {
    throw error;
  }
};

export const createBroadcast = async (req: AuthRequest, res: Response) => {
  try {
    const { title, message, imageUrl, linkUrl, openInApp, scheduledAt } = req.body;

    // Get all active users with FCM tokens
    const users = await User.findAll({
      where: { isActive: true },
      attributes: ['id', 'fcmToken'],
    });

    const broadcast = await Broadcast.create({
      adminId: req.userId!,
      title,
      message,
      imageUrl,
      linkUrl,
      openInApp: openInApp || false,
      scheduledAt: scheduledAt || new Date(),
      totalUsers: users.length,
      status: 'scheduled',
      deliveredCount: 0,
      failedCount: 0,
    });

    // Send notifications immediately if not scheduled for later
    if (!scheduledAt || new Date(scheduledAt) <= new Date()) {
      await sendBroadcastNotifications(broadcast, users);
    }

    res.status(201).json(broadcast);
  } catch (error) {
    throw error;
  }
};

export const markAsRead = async (req: AuthRequest, res: Response) => {
  try {
    const { id } = req.params;

    const delivery = await BroadcastDelivery.findOne({
      where: {
        broadcastId: id,
        userId: req.userId,
      },
    });

    if (delivery) {
      await delivery.update({
        isRead: true,
        readAt: new Date(),
      });
    }

    res.json({ message: 'Marked as read' });
  } catch (error) {
    throw error;
  }
};

async function sendBroadcastNotifications(broadcast: Broadcast, users: User[]) {
  const tokens = users.map(u => u.fcmToken).filter(Boolean) as string[];

  if (tokens.length === 0) {
    await broadcast.update({
      status: 'sent',
      sentAt: new Date(),
      failedCount: users.length,
    });
    return;
  }

  try {
    await broadcast.update({ status: 'sending' });

    const result = await sendPushNotification(
      tokens,
      broadcast.title,
      broadcast.message,
      {
        broadcastId: broadcast.id,
        linkUrl: broadcast.linkUrl || '',
        openInApp: broadcast.openInApp.toString(),
      },
      broadcast.imageUrl
    );

    // Create delivery records
    const deliveries = users.map((user, index) => ({
      broadcastId: broadcast.id,
      userId: user.id,
      status: result.responses[index]?.success ? 'delivered' : 'failed',
      errorMessage: result.responses[index]?.error?.message,
    }));

    await BroadcastDelivery.bulkCreate(deliveries as any);

    await broadcast.update({
      status: 'sent',
      sentAt: new Date(),
      deliveredCount: result.successCount,
      failedCount: result.failureCount,
    });
  } catch (error) {
    await broadcast.update({ status: 'failed' });
    throw error;
  }
}

export default { getBroadcasts, createBroadcast, markAsRead };
