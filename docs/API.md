# API Documentation

Base URL: `http://localhost:3000/api`

## Authentication

All authenticated endpoints require a Bearer token in the Authorization header:

```
Authorization: Bearer <your_jwt_token>
```

### POST /auth/register

Register a new user.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123",
  "displayName": "John Doe"
}
```

**Response:**
```json
{
  "token": "jwt_token_here",
  "user": {
    "id": "uuid",
    "email": "user@example.com",
    "displayName": "John Doe",
    "createdAt": "2024-01-06T12:00:00.000Z"
  }
}
```

### POST /auth/login

Login with email and password.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response:** Same as register

### POST /auth/social

Login with social provider (Google, Apple, Twitter).

**Request Body:**
```json
{
  "provider": "google",
  "token": "firebase_id_token"
}
```

**Response:** Same as register

## User Profile

### GET /user/profile

Get current user profile.

**Headers:** `Authorization: Bearer <token>`

**Response:**
```json
{
  "id": "uuid",
  "email": "user@example.com",
  "displayName": "John Doe",
  "preferredLanguage": "en",
  "createdAt": "2024-01-06T12:00:00.000Z",
  "lastLoginAt": "2024-01-06T13:00:00.000Z"
}
```

### PUT /user/profile

Update user profile.

**Request Body:**
```json
{
  "displayName": "Jane Doe",
  "preferredLanguage": "ar"
}
```

### PUT /user/fcm-token

Update FCM token for push notifications.

**Request Body:**
```json
{
  "fcmToken": "firebase_cloud_messaging_token"
}
```

## Reminders

### GET /reminders

Get all reminders for the current user.

**Query Parameters:**
- `page` (optional): Page number (default: 1)
- `limit` (optional): Items per page (default: 20)
- `categoryId` (optional): Filter by category
- `status` (optional): Filter by status (active, paused, completed)

**Response:**
```json
{
  "reminders": [
    {
      "id": "uuid",
      "title": "Take Medicine",
      "description": "Take daily vitamins",
      "scheduledTime": "2024-01-07T09:00:00.000Z",
      "recurrenceType": "daily",
      "categoryId": "uuid",
      "status": "active",
      "hasImage": false,
      "hasLink": false,
      "enableNotification": true,
      "createdAt": "2024-01-06T12:00:00.000Z"
    }
  ],
  "total": 10,
  "page": 1,
  "totalPages": 1
}
```

### GET /reminders/:id

Get a specific reminder.

**Response:** Single reminder object

### POST /reminders

Create a new reminder.

**Request Body:**
```json
{
  "title": "Take Medicine",
  "description": "Take daily vitamins",
  "scheduledTime": "2024-01-07T09:00:00.000Z",
  "recurrenceType": "daily",
  "categoryId": "uuid",
  "hasImage": false,
  "imageUrl": null,
  "hasLink": false,
  "linkUrl": null,
  "openInApp": false,
  "soundName": "default",
  "enableNotification": true,
  "notificationId": 12345
}
```

### PUT /reminders/:id

Update a reminder.

**Request Body:** Same as create (all fields optional)

### DELETE /reminders/:id

Delete a reminder.

**Response:**
```json
{
  "message": "Reminder deleted successfully"
}
```

## Categories

### GET /categories

Get all categories for the current user.

**Response:**
```json
{
  "categories": [
    {
      "id": "uuid",
      "name": "Work",
      "colorHex": "#2196F3",
      "iconName": "work",
      "isDefault": true,
      "reminderCount": 5,
      "createdAt": "2024-01-06T12:00:00.000Z"
    }
  ]
}
```

### POST /categories

Create a new category.

**Request Body:**
```json
{
  "name": "Personal",
  "colorHex": "#4CAF50",
  "iconName": "person"
}
```

### DELETE /categories/:id

Delete a category (cannot delete default categories).

## Broadcasts

### GET /broadcasts

Get all broadcasts.

**Query Parameters:**
- `page` (optional): Page number
- `limit` (optional): Items per page

**Response:**
```json
{
  "broadcasts": [
    {
      "id": "uuid",
      "title": "New Feature",
      "message": "Check out our new feature!",
      "imageUrl": "https://...",
      "linkUrl": "https://...",
      "scheduledAt": "2024-01-07T10:00:00.000Z",
      "sentAt": "2024-01-07T10:00:05.000Z",
      "totalUsers": 1000,
      "deliveredCount": 950,
      "failedCount": 50,
      "status": "sent",
      "createdAt": "2024-01-06T12:00:00.000Z"
    }
  ]
}
```

### POST /broadcasts (Admin only)

Create and send a broadcast notification.

**Request Body:**
```json
{
  "title": "New Feature",
  "message": "Check out our new feature!",
  "imageUrl": "https://example.com/image.jpg",
  "linkUrl": "https://example.com",
  "openInApp": false,
  "scheduledAt": "2024-01-07T10:00:00.000Z"
}
```

### PUT /broadcasts/:id/read

Mark a broadcast as read.

**Response:**
```json
{
  "message": "Marked as read"
}
```

## File Upload

### POST /upload

Upload a file (image, etc.).

**Request:** Multipart form data with file field

**Response:**
```json
{
  "url": "https://s3.amazonaws.com/bucket/file.jpg"
}
```

## Analytics (Admin only)

### GET /analytics/deliveries

Get broadcast delivery analytics.

**Query Parameters:**
- `startDate`: Start date (ISO 8601)
- `endDate`: End date (ISO 8601)
- `period`: Group by period (daily, monthly, yearly)

**Response:**
```json
{
  "analytics": [
    {
      "date": "2024-01-06",
      "totalBroadcasts": 5,
      "totalDelivered": 4750,
      "totalFailed": 250,
      "deliveryRate": 95.0
    }
  ]
}
```

## Error Responses

All errors follow this format:

```json
{
  "status": "error",
  "message": "Error description"
}
```

**Common Status Codes:**
- `400` - Bad Request (validation errors)
- `401` - Unauthorized (invalid or missing token)
- `403` - Forbidden (insufficient permissions)
- `404` - Not Found
- `409` - Conflict (duplicate resource)
- `429` - Too Many Requests (rate limit exceeded)
- `500` - Internal Server Error

## Rate Limiting

- Default: 100 requests per 15 minutes per IP
- Auth endpoints: 5 requests per minute
- Exceeding limits returns `429 Too Many Requests`
