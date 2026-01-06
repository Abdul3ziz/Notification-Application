import { DataTypes, Model, Optional } from 'sequelize';
import sequelize from '../config/database';

interface BroadcastAttributes {
  id: string;
  adminId: string;
  title: string;
  message: string;
  imageUrl?: string;
  linkUrl?: string;
  openInApp: boolean;
  soundName?: string;
  scheduledAt: Date;
  sentAt?: Date;
  totalUsers: number;
  deliveredCount: number;
  failedCount: number;
  status: 'scheduled' | 'sending' | 'sent' | 'failed';
  createdAt?: Date;
  updatedAt?: Date;
}

interface BroadcastCreationAttributes extends Optional<BroadcastAttributes, 'id' | 'createdAt' | 'updatedAt'> {}

class Broadcast extends Model<BroadcastAttributes, BroadcastCreationAttributes> implements BroadcastAttributes {
  public id!: string;
  public adminId!: string;
  public title!: string;
  public message!: string;
  public imageUrl?: string;
  public linkUrl?: string;
  public openInApp!: boolean;
  public soundName?: string;
  public scheduledAt!: Date;
  public sentAt?: Date;
  public totalUsers!: number;
  public deliveredCount!: number;
  public failedCount!: number;
  public status!: 'scheduled' | 'sending' | 'sent' | 'failed';

  public readonly createdAt!: Date;
  public readonly updatedAt!: Date;
}

Broadcast.init(
  {
    id: {
      type: DataTypes.UUID,
      defaultValue: DataTypes.UUIDV4,
      primaryKey: true,
    },
    adminId: {
      type: DataTypes.UUID,
      allowNull: false,
      references: {
        model: 'users',
        key: 'id',
      },
    },
    title: {
      type: DataTypes.STRING,
      allowNull: false,
    },
    message: {
      type: DataTypes.TEXT,
      allowNull: false,
    },
    imageUrl: {
      type: DataTypes.STRING,
      allowNull: true,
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
    scheduledAt: {
      type: DataTypes.DATE,
      allowNull: false,
    },
    sentAt: {
      type: DataTypes.DATE,
      allowNull: true,
    },
    totalUsers: {
      type: DataTypes.INTEGER,
      defaultValue: 0,
    },
    deliveredCount: {
      type: DataTypes.INTEGER,
      defaultValue: 0,
    },
    failedCount: {
      type: DataTypes.INTEGER,
      defaultValue: 0,
    },
    status: {
      type: DataTypes.ENUM('scheduled', 'sending', 'sent', 'failed'),
      defaultValue: 'scheduled',
    },
  },
  {
    sequelize,
    tableName: 'broadcasts',
    modelName: 'Broadcast',
    indexes: [
      {
        fields: ['admin_id'],
      },
      {
        fields: ['scheduled_at'],
      },
      {
        fields: ['status'],
      },
    ],
  }
);

export default Broadcast;
