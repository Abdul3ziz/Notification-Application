import { DataTypes, Model, Optional } from 'sequelize';
import sequelize from '../config/database';

interface ReminderAttributes {
  id: string;
  userId: string;
  categoryId?: string;
  title: string;
  description?: string;
  scheduledTime: Date;
  recurrenceType: 'none' | 'daily' | 'weekly' | 'monthly' | 'custom';
  customDays?: number[];
  status: 'active' | 'paused' | 'completed';
  hasImage: boolean;
  imageUrl?: string;
  hasLink: boolean;
  linkUrl?: string;
  openInApp: boolean;
  soundName?: string;
  enableNotification: boolean;
  notificationId: number;
  lastTriggeredAt?: Date;
  createdAt?: Date;
  updatedAt?: Date;
}

interface ReminderCreationAttributes extends Optional<ReminderAttributes, 'id' | 'createdAt' | 'updatedAt'> {}

class Reminder extends Model<ReminderAttributes, ReminderCreationAttributes> implements ReminderAttributes {
  public id!: string;
  public userId!: string;
  public categoryId?: string;
  public title!: string;
  public description?: string;
  public scheduledTime!: Date;
  public recurrenceType!: 'none' | 'daily' | 'weekly' | 'monthly' | 'custom';
  public customDays?: number[];
  public status!: 'active' | 'paused' | 'completed';
  public hasImage!: boolean;
  public imageUrl?: string;
  public hasLink!: boolean;
  public linkUrl?: string;
  public openInApp!: boolean;
  public soundName?: string;
  public enableNotification!: boolean;
  public notificationId!: number;
  public lastTriggeredAt?: Date;

  public readonly createdAt!: Date;
  public readonly updatedAt!: Date;
}

Reminder.init(
  {
    id: {
      type: DataTypes.UUID,
      defaultValue: DataTypes.UUIDV4,
      primaryKey: true,
    },
    userId: {
      type: DataTypes.UUID,
      allowNull: false,
      references: {
        model: 'users',
        key: 'id',
      },
      onDelete: 'CASCADE',
    },
    categoryId: {
      type: DataTypes.UUID,
      allowNull: true,
      references: {
        model: 'categories',
        key: 'id',
      },
      onDelete: 'SET NULL',
    },
    title: {
      type: DataTypes.STRING,
      allowNull: false,
    },
    description: {
      type: DataTypes.TEXT,
      allowNull: true,
    },
    scheduledTime: {
      type: DataTypes.DATE,
      allowNull: false,
    },
    recurrenceType: {
      type: DataTypes.ENUM('none', 'daily', 'weekly', 'monthly', 'custom'),
      defaultValue: 'none',
    },
    customDays: {
      type: DataTypes.ARRAY(DataTypes.INTEGER),
      allowNull: true,
    },
    status: {
      type: DataTypes.ENUM('active', 'paused', 'completed'),
      defaultValue: 'active',
    },
    hasImage: {
      type: DataTypes.BOOLEAN,
      defaultValue: false,
    },
    imageUrl: {
      type: DataTypes.STRING,
      allowNull: true,
    },
    hasLink: {
      type: DataTypes.BOOLEAN,
      defaultValue: false,
    },
    linkUrl: {
      type: DataTypes.STRING,
      allowNull: true,
    },
    openInApp: {
      type: DataTypes.BOOLEAN,
      defaultValue: false,
    },
    soundName: {
      type: DataTypes.STRING,
      allowNull: true,
    },
    enableNotification: {
      type: DataTypes.BOOLEAN,
      defaultValue: true,
    },
    notificationId: {
      type: DataTypes.INTEGER,
      allowNull: false,
    },
    lastTriggeredAt: {
      type: DataTypes.DATE,
      allowNull: true,
    },
  },
  {
    sequelize,
    tableName: 'reminders',
    modelName: 'Reminder',
    indexes: [
      {
        fields: ['user_id'],
      },
      {
        fields: ['category_id'],
      },
      {
        fields: ['scheduled_time'],
      },
      {
        fields: ['status'],
      },
    ],
  }
);

export default Reminder;
