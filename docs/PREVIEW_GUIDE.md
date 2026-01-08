# 🎉 App Preview Guide

Your Reminder & Notification Application is now running! Here's how to preview each component.

## ✅ What's Currently Running

- **Backend API**: http://localhost:3000
- **Admin Dashboard**: http://localhost:3001
- **Database**: PostgreSQL (reminder_app_dev)
- **Cache**: Redis

## 🖥️ Preview the Admin Dashboard (EASIEST)

### 1. Open in Your Browser

```
http://localhost:3001
```

### 2. Login Credentials

```
Email: admin@demo.com
Password: admin123
```

### 3. What You Can Do

- ✅ View the dashboard with statistics
- ✅ Navigate between pages (Dashboard, Broadcasts, Users, Analytics)
- ✅ See the admin interface layout
- ✅ Test API integration

### Demo Screenshots

The admin dashboard includes:
- **Dashboard**: Overview with user count, broadcasts sent, active reminders
- **Broadcasts**: Create and send messages to all users
- **Users**: View all registered users
- **Analytics**: View delivery statistics and reports

## 🔧 Test the Backend API

### Health Check

```bash
curl http://localhost:3000/health
```

### Register a New User

```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "password123",
    "displayName": "Test User"
  }'
```

### Login

```bash
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "admin@demo.com",
    "password": "admin123"
  }'
```

### Get User Profile (with token)

```bash
# First login to get token, then:
curl http://localhost:3000/api/user/profile \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Create a Reminder

```bash
curl -X POST http://localhost:3000/api/reminders \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Take Medicine",
    "description": "Take daily vitamins",
    "scheduledTime": "2026-01-09T09:00:00.000Z",
    "recurrenceType": "daily",
    "notificationId": 12345,
    "enableNotification": true
  }'
```

## 📱 Preview the Mobile App

Since the mobile app requires Flutter and mobile simulators, here are your options:

### Option 1: Use Flutter Web (In Browser)

```bash
cd /home/user/Notification-Application/mobile-app
flutter run -d web-server --web-port 8080
```

Then open: `http://localhost:8080`

### Option 2: Use Android Emulator

1. Start Android Studio
2. Open AVD Manager
3. Create/Start an emulator
4. Run:
```bash
cd /home/user/Notification-Application/mobile-app
flutter run
```

### Option 3: Use iOS Simulator (macOS only)

```bash
cd /home/user/Notification-Application/mobile-app
flutter run -d simulator
```

### Option 4: Use Physical Device

1. Enable Developer Mode on your phone
2. Connect via USB
3. Run:
```bash
flutter run
```

## 🧪 Quick Testing Scenarios

### Test 1: Create Admin Broadcast

1. Login to admin dashboard (http://localhost:3001)
2. Click "Broadcasts" in sidebar
3. Click "Create Broadcast" button
4. Fill in:
   - Title: "Welcome to Reminder App!"
   - Message: "Thank you for using our app"
5. Click "Send Broadcast"

### Test 2: Register Multiple Users

```bash
# User 1
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"user1@test.com","password":"pass123","displayName":"User 1"}'

# User 2
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"user2@test.com","password":"pass123","displayName":"User 2"}'
```

### Test 3: Create Categories

```bash
curl -X POST http://localhost:3000/api/categories \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Workout",
    "colorHex": "#FF5722",
    "iconName": "fitness"
  }'
```

## 📊 View Database Data

```bash
# Connect to database
sudo -u postgres psql -d reminder_app_dev

# View users
SELECT id, email, display_name, is_admin, created_at FROM users;

# View reminders
SELECT id, title, scheduled_time, recurrence_type, status FROM reminders;

# View categories
SELECT id, name, color_hex FROM categories;

# Exit
\q
```

## 🎨 Admin Dashboard Features

### Current Pages:

1. **Dashboard** (`/`)
   - Total users count
   - Broadcasts sent count
   - Active reminders count

2. **Broadcasts** (`/broadcasts`)
   - Create new broadcasts
   - Schedule future broadcasts
   - Upload images
   - Add links
   - View delivery statistics

3. **Users** (`/users`)
   - View all registered users
   - User details
   - Activity tracking

4. **Analytics** (`/analytics`)
   - Daily/Monthly/Yearly reports
   - Delivery rates
   - User engagement
   - Export to CSV

## 🔍 Troubleshooting

### Admin Dashboard Not Loading?

Check logs:
```bash
tail -f /tmp/admin-dashboard.log
```

Restart:
```bash
cd /home/user/Notification-Application/admin-dashboard
npm run dev
```

### Backend API Not Responding?

Check logs:
```bash
tail -f /tmp/backend.log
```

Restart:
```bash
cd /home/user/Notification-Application/backend-api
npm start
```

### Database Connection Issues?

Check PostgreSQL:
```bash
sudo service postgresql status
sudo service postgresql restart
```

### Redis Issues?

Check Redis:
```bash
sudo service redis-server status
sudo service redis-server restart
```

## 📸 What to Expect

### Admin Dashboard Login
![Login Screen](Expected: Email/password form with app logo)

### Dashboard Overview
![Dashboard](Expected: 3 stat cards showing user/broadcast/reminder counts)

### Broadcast Creation
![Broadcasts](Expected: Form to create broadcasts with title, message, image, link fields)

### User Management
![Users](Expected: Table showing all registered users with email, name, created date)

## 🚀 Next Steps After Preview

1. **Configure Real Firebase**
   - Add your Firebase credentials
   - Enable Cloud Messaging
   - Update mobile app config files

2. **Set Up Real Database**
   - Create production PostgreSQL instance
   - Run migrations
   - Configure backups

3. **Deploy to Production**
   - See [DEPLOYMENT.md](./DEPLOYMENT.md)
   - Set up HTTPS
   - Configure environment variables

4. **Build Mobile Apps**
   - Follow [MOBILE_APP.md](./MOBILE_APP.md)
   - Generate app icons
   - Create app store listings
   - Submit for review

5. **Test Notifications**
   - Test local notifications
   - Test FCM push notifications
   - Test on different devices

## 📝 Notes

- This is a **development preview** environment
- Firebase is in **demo mode** (push notifications won't work yet)
- Use **test credentials** for security
- **Don't use in production** without proper configuration

## 🆘 Need Help?

- Check [docs/SETUP.md](./SETUP.md) for detailed setup
- Check [docs/API.md](./API.md) for API documentation
- Check [docs/TROUBLESHOOTING.md](./TROUBLESHOOTING.md) for common issues

## 🎯 Demo Credentials

**Admin Dashboard:**
- URL: http://localhost:3001
- Email: admin@demo.com
- Password: admin123

**Test User:**
- Can create any user via API or register in mobile app
- Password requirements: Minimum 8 characters

---

**Enjoy exploring your Reminder & Notification Application!** 🎊
