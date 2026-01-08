import { Request, Response } from 'express';
import jwt from 'jsonwebtoken';
import User from '../models/User';
import { AppError } from '../middleware/errorHandler';
import { verifyFirebaseToken } from '../config/firebase';

export const register = async (req: Request, res: Response) => {
  try {
    const { email, password, displayName } = req.body;

    const existingUser = await User.findOne({ where: { email } });
    if (existingUser) {
      throw new AppError('Email already registered', 409);
    }

    const passwordHash = await User.hashPassword(password);

    const user = await User.create({
      email,
      passwordHash,
      displayName,
      authProvider: 'email',
      isAdmin: false,
      isActive: true,
    });

    const token = jwt.sign(
      { userId: user.id },
      process.env.JWT_SECRET!,
      { expiresIn: process.env.JWT_EXPIRATION || '7d' } as jwt.SignOptions
    );

    res.status(201).json({
      token,
      user: {
        id: user.id,
        email: user.email,
        displayName: user.displayName,
        photoUrl: user.photoUrl,
        preferredLanguage: user.preferredLanguage,
        createdAt: user.createdAt,
      },
    });
  } catch (error) {
    throw error;
  }
};

export const login = async (req: Request, res: Response) => {
  try {
    const { email, password } = req.body;

    const user = await User.findOne({ where: { email } });
    if (!user || !user.isActive) {
      throw new AppError('Invalid credentials', 401);
    }

    if (user.authProvider !== 'email') {
      throw new AppError(`Please sign in with ${user.authProvider}`, 400);
    }

    const isValidPassword = await user.validatePassword(password);
    if (!isValidPassword) {
      throw new AppError('Invalid credentials', 401);
    }

    await user.update({ lastLoginAt: new Date() });

    const token = jwt.sign(
      { userId: user.id },
      process.env.JWT_SECRET!,
      { expiresIn: process.env.JWT_EXPIRATION || '7d' } as jwt.SignOptions
    );

    res.json({
      token,
      user: {
        id: user.id,
        email: user.email,
        displayName: user.displayName,
        photoUrl: user.photoUrl,
        preferredLanguage: user.preferredLanguage,
        createdAt: user.createdAt,
      },
    });
  } catch (error) {
    throw error;
  }
};

export const socialLogin = async (req: Request, res: Response) => {
  try {
    const { provider, token: firebaseToken } = req.body;

    // Verify Firebase token
    const decodedToken = await verifyFirebaseToken(firebaseToken);
    const email = decodedToken.email;

    if (!email) {
      throw new AppError('Email not provided by auth provider', 400);
    }

    let user = await User.findOne({ where: { email } });

    if (!user) {
      // Create new user
      user = await User.create({
        email,
        displayName: decodedToken.name || email.split('@')[0],
        photoUrl: decodedToken.picture,
        authProvider: provider as 'google' | 'apple' | 'twitter',
        isAdmin: false,
        isActive: true,
      });
    } else {
      // Update existing user
      await user.update({
        lastLoginAt: new Date(),
        photoUrl: decodedToken.picture || user.photoUrl,
      });
    }

    const token = jwt.sign(
      { userId: user.id },
      process.env.JWT_SECRET!,
      { expiresIn: process.env.JWT_EXPIRATION || '7d' } as jwt.SignOptions
    );

    res.json({
      token,
      user: {
        id: user.id,
        email: user.email,
        displayName: user.displayName,
        photoUrl: user.photoUrl,
        preferredLanguage: user.preferredLanguage,
        createdAt: user.createdAt,
      },
    });
  } catch (error) {
    throw error;
  }
};
