import { DataTypes, Model, Optional } from 'sequelize';
import sequelize from '../config/database';

interface BroadcastDeliveryAttributes {
  id: string;
  broadcastId: string;
  userId: string;
  status: 'delivered' | 'failed';
  isRead: boolean;
  readAt?: Date;
  errorMessage?: string;
  createdAt?: Date;
  updatedAt?: Date;
}

interface BroadcastDeliveryCreationAttributes extends Optional<BroadcastDeliveryAttributes, 'id' | 'createdAt' | 'updatedAt'> {}

class BroadcastDelivery extends Model<BroadcastDeliveryAttributes, BroadcastDeliveryCreationAttributes> implements BroadcastDeliveryAttributes {
  public id!: string;
  public broadcastId!: string;
  public userId!: string;
  public status!: 'delivered' | 'failed';
  public isRead!: boolean;
  public readAt?: Date;
  public errorMessage?: string;

  public readonly createdAt!: Date;
  public readonly updatedAt!: Date;
}

BroadcastDelivery.init(
  {
    id: {
      type: DataTypes.UUID,
      defaultValue: DataTypes.UUIDV4,
      primaryKey: true,
    },
    broadcastId: {
      type: DataTypes.UUID,
      allowNull: false,
      references: {
        model: 'broadcasts',
        key: 'id',
      },
      onDelete: 'CASCADE',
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
    status: {
      type: DataTypes.ENUM('delivered', 'failed'),
      allowNull: false,
    },
    isRead: {
      type: DataTypes.BOOLEAN,
      defaultValue: false,
    },
    readAt: {
      type: DataTypes.DATE,
      allowNull: true,
    },
    errorMessage: {
      type: DataTypes.TEXT,
      allowNull: true,
    },
  },
  {
    sequelize,
    tableName: 'broadcast_deliveries',
    modelName: 'BroadcastDelivery',
    indexes: [
      {
        fields: ['broadcast_id'],
      },
      {
        fields: ['user_id'],
      },
      {
        fields: ['status'],
      },
    ],
  }
);

export default BroadcastDelivery;
