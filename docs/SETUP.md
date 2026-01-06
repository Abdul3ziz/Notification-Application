# Setup Guide

This guide will help you set up the Reminder & Notification Application on your development machine.

## Prerequisites

- Node.js 18+ and npm
- PostgreSQL 14+
- Redis
- Flutter SDK 3.x
- Android Studio / Xcode (for mobile development)
- Firebase project with Cloud Messaging enabled
- AWS account (for S3 file storage)

## Backend Setup

### 1. Install Dependencies

```bash
cd backend-api
npm install
```

### 2. Database Setup

Create a PostgreSQL database:

```bash
createdb reminder_app
```

### 3. Environment Configuration

Copy the example environment file:

```bash
cp .env.example .env
```

Update `.env` with your configuration:

```env
# Database
DB_HOST=localhost
DB_PORT=5432
DB_NAME=reminder_app
DB_USER=your_postgres_user
DB_PASSWORD=your_postgres_password

# JWT
JWT_SECRET=your_secure_random_string_here

# Firebase
FIREBASE_PROJECT_ID=your_firebase_project_id
FIREBASE_CLIENT_EMAIL=your_firebase_client_email
FIREBASE_PRIVATE_KEY="your_firebase_private_key"

# AWS S3
AWS_ACCESS_KEY_ID=your_aws_access_key
AWS_SECRET_ACCESS_KEY=your_aws_secret_key
AWS_S3_BUCKET=your_bucket_name

# Social Auth (optional)
GOOGLE_CLIENT_ID=your_google_client_id
APPLE_CLIENT_ID=your_apple_client_id
TWITTER_API_KEY=your_twitter_api_key
```

### 4. Run Migrations

```bash
npm run migrate
```

### 5. Start the Server

Development mode:
```bash
npm run dev
```

Production mode:
```bash
npm run build
npm start
```

The API will be available at `http://localhost:3000`

## Mobile App Setup

### 1. Install Dependencies

```bash
cd mobile-app
flutter pub get
```

### 2. Firebase Configuration

#### Android
1. Download `google-services.json` from Firebase Console
2. Place it in `android/app/`

#### iOS
1. Download `GoogleService-Info.plist` from Firebase Console
2. Place it in `ios/Runner/`

### 3. Update API Configuration

Edit `lib/config/app_config.dart` and update the API URL:

```dart
static const String apiBaseUrl = 'http://YOUR_SERVER_IP:3000/api';
```

### 4. Run the App

Android:
```bash
flutter run
```

iOS:
```bash
cd ios
pod install
cd ..
flutter run
```

## Admin Dashboard Setup

### 1. Install Dependencies

```bash
cd admin-dashboard
npm install
```

### 2. Environment Configuration

Copy the example environment file:

```bash
cp .env.example .env
```

Update `.env`:

```env
VITE_API_BASE_URL=http://localhost:3000/api
VITE_FIREBASE_API_KEY=your_firebase_api_key
VITE_FIREBASE_PROJECT_ID=your_firebase_project_id
```

### 3. Start Development Server

```bash
npm run dev
```

The dashboard will be available at `http://localhost:3001`

## Firebase Setup

### 1. Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project
3. Enable Authentication (Email, Google, Apple)
4. Enable Cloud Messaging
5. Download service account key for backend
6. Download configuration files for mobile apps

### 2. Enable Authentication Providers

- **Email/Password**: Enable in Firebase Console
- **Google**: Configure OAuth consent screen and add credentials
- **Apple**: Configure Sign in with Apple (iOS only)
- **Twitter**: Add Twitter API credentials

## Redis Setup

### Installation

macOS (Homebrew):
```bash
brew install redis
brew services start redis
```

Ubuntu:
```bash
sudo apt-get install redis-server
sudo systemctl enable redis-server
sudo systemctl start redis-server
```

Docker:
```bash
docker run -d -p 6379:6379 redis:alpine
```

## Verification

### Test Backend

```bash
curl http://localhost:3000/health
```

Expected response:
```json
{
  "status": "OK",
  "timestamp": "2024-01-06T12:00:00.000Z"
}
```

### Test Mobile App

1. Launch the app
2. Register a new account
3. Create a test reminder
4. Verify notification appears

### Test Admin Dashboard

1. Navigate to `http://localhost:3001`
2. Login with admin credentials
3. Verify dashboard loads

## Troubleshooting

### Database Connection Issues

- Verify PostgreSQL is running: `pg_isready`
- Check credentials in `.env`
- Ensure database exists: `psql -l`

### Firebase Issues

- Verify service account JSON is valid
- Check Firebase console for API limits
- Ensure Cloud Messaging is enabled

### Mobile App Issues

- Run `flutter doctor` to check setup
- Clear build cache: `flutter clean`
- Rebuild: `flutter pub get && flutter run`

### Redis Connection Issues

- Check Redis is running: `redis-cli ping`
- Verify port 6379 is not in use
- Check Redis logs for errors

## Next Steps

- [API Documentation](./API.md)
- [Mobile App Guide](./MOBILE_APP.md)
- [Admin Dashboard Guide](./ADMIN_DASHBOARD.md)
- [Deployment Guide](./DEPLOYMENT.md)
