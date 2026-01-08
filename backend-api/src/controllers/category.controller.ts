import { Response } from 'express';
import { AuthRequest } from '../middleware/auth';
import Category from '../models/Category';
import Reminder from '../models/Reminder';
import { AppError } from '../middleware/errorHandler';

export const getCategories = async (req: AuthRequest, res: Response) => {
  try {
    const categories = await Category.findAll({
      where: { userId: req.userId },
      order: [['createdAt', 'ASC']],
    });

    // Get reminder count for each category
    const categoriesWithCounts = await Promise.all(
      categories.map(async (category) => {
        const reminderCount = await Reminder.count({
          where: { categoryId: category.id, userId: req.userId },
        });
        return {
          ...category.toJSON(),
          reminderCount,
        };
      })
    );

    res.json({ categories: categoriesWithCounts });
  } catch (error) {
    throw error;
  }
};

export const createCategory = async (req: AuthRequest, res: Response) => {
  try {
    const { name, colorHex, iconName } = req.body;

    const category = await Category.create({
      userId: req.userId!,
      name,
      colorHex,
      iconName,
      isDefault: false,
    });

    res.status(201).json(category);
  } catch (error) {
    throw error;
  }
};

export const deleteCategory = async (req: AuthRequest, res: Response) => {
  try {
    const { id } = req.params;

    const category = await Category.findOne({
      where: { id, userId: req.userId },
    });

    if (!category) {
      throw new AppError('Category not found', 404);
    }

    if (category.isDefault) {
      throw new AppError('Cannot delete default category', 400);
    }

    await category.destroy();

    res.json({ message: 'Category deleted successfully' });
  } catch (error) {
    throw error;
  }
};
