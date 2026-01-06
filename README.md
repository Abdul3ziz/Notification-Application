# Reminder & Notification Application

A comprehensive cross-platform reminder application with admin broadcast capabilities.

## Project Structure

```
├── mobile-app/          # Flutter mobile application (iOS & Android)
├── backend-api/         # Node.js REST API with PostgreSQL
├── admin-dashboard/     # React web-based admin console
└── docs/               # Setup and deployment documentation
```

## Features

### User Features
- Daily reminders with custom scheduling
- Rich notifications (text, images, links, sound)
- Recurring reminders with customizable times
- Categorized reminders (Work, Personal, Health)
- Multiple reminders per day
- Offline support with local storage
- Multilingual support (English & Arabic)
- Email and social authentication (Google, Apple, Twitter)

### Admin Features
- Web-based admin console
- Broadcast messages to all users
- Rich media support for broadcasts
- Analytics and delivery tracking
- Reporting (daily, monthly, yearly)

## Technology Stack

### Mobile App
- **Framework**: Flutter 3.x
- **Local Database**: Hive + SQLite
- **Notifications**:
  - iOS: UNUserNotificationCenter
  - Android: WorkManager + AlarmManager
- **Push**: Firebase Cloud Messaging (FCM)

### Backend
- **Runtime**: Node.js 18+ with Express
- **Database**: PostgreSQL 14+
- **Cache**: Redis
- **Storage**: AWS S3 / Cloud Storage
- **Authentication**: Firebase Auth

### Admin Dashboard
- **Framework**: React 18+
- **UI Library**: Material-UI
- **Charts**: Recharts
- **State Management**: React Context + Hooks

## Quick Start

See [docs/SETUP.md](docs/SETUP.md) for detailed setup instructions.

## Documentation

- [Setup Guide](docs/SETUP.md)
- [API Documentation](docs/API.md)
- [Mobile App Guide](docs/MOBILE_APP.md)
- [Admin Dashboard Guide](docs/ADMIN_DASHBOARD.md)
- [Deployment Guide](docs/DEPLOYMENT.md)

## License

Proprietary - All rights reserved
