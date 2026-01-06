import { Response } from 'express';
import { AuthRequest } from '../middleware/auth';
import Reminder from '../models/Reminder';
import { AppError } from '../middleware/errorHandler';
import { Op } from 'sequelize';

export const getReminders = async (req: AuthRequest, res: Response) => {
  try {
    const { page = 1, limit = 20, categoryId, status } = req.query;

    const where: any = { userId: req.userId };
    if (categoryId) where.categoryId = categoryId;
    if (status) where.status = status;

    const reminders = await Reminder.findAndCountAll({
      where,
      limit: Number(limit),
      offset: (Number(page) - 1) * Number(limit),
      order: [['scheduledTime', 'ASC']],
    });

    res.json({
      reminders: reminders.rows,
      total: reminders.count,
      page: Number(page),
      totalPages: Math.ceil(reminders.count / Number(limit)),
    });
  } catch (error) {
    throw error;
  }
};

export const getReminderById = async (req: AuthRequest, res: Response) => {
  try {
    const { id } = req.params;

    const reminder = await Reminder.findOne({
      where: { id, userId: req.userId },
    });

    if (!reminder) {
      throw new AppError('Reminder not found', 404);
    }

    res.json(reminder);
  } catch (error) {
    throw error;
  }
};

export const createReminder = async (req: AuthRequest, res: Response) => {
  try {
    const reminderData = {
      ...req.body,
      userId: req.userId,
    };

    const reminder = await Reminder.create(reminderData);

    res.status(201).json(reminder);
  } catch (error) {
    throw error;
  }
};

export const updateReminder = async (req: AuthRequest, res: Response) => {
  try {
    const { id } = req.params;

    const reminder = await Reminder.findOne({
      where: { id, userId: req.userId },
    });

    if (!reminder) {
      throw new AppError('Reminder not found', 404);
    }

    await reminder.update(req.body);

    res.json(reminder);
  } catch (error) {
    throw error;
  }
};

export const deleteReminder = async (req: AuthRequest, res: Response) => {
  try {
    const { id } = req.params;

    const reminder = await Reminder.findOne({
      where: { id, userId: req.userId },
    });

    if (!reminder) {
      throw new AppError('Reminder not found', 404);
    }

    await reminder.destroy();

    res.json({ message: 'Reminder deleted successfully' });
  } catch (error) {
    throw error;
  }
};
