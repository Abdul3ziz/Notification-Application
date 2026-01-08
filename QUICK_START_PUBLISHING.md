# 🚀 Quick Start: Publishing Your App

**Want to publish fast? Follow this streamlined guide.**

## Before You Start

You need:
1. Apple Developer Account ($99/year) - Sign up at https://developer.apple.com
2. Google Play Developer Account ($25) - Sign up at https://play.google.com/console
3. A domain name for your backend
4. About 2-4 weeks of time

---

## Step 1: Deploy Backend (Day 1-2)

### Easiest: Use Heroku

```bash
cd backend-api

# Install Heroku CLI
npm install -g heroku

# Deploy
heroku create your-app-api
heroku addons:create heroku-postgresql:hobby-dev
heroku addons:create heroku-redis:hobby-dev

# Set environment variables
heroku config:set NODE_ENV=production
heroku config:set JWT_SECRET=$(openssl rand -base64 32)
# ... set other variables (see .env.example)

# Deploy
git push heroku main
```

**Your API is now at**: `https://your-app-api.herokuapp.com`

---

## Step 2: Setup Firebase (Day 2)

1. Go to https://console.firebase.google.com
2. Create project: "Reminder App Production"
3. Enable Authentication (Email, Google, Apple)
4. Enable Cloud Messaging
5. Add iOS app → Download `GoogleService-Info.plist`
6. Add Android app → Download `google-services.json`
7. Upload APNs key (iOS): Get from Apple Developer → Certificates → Keys

---

## Step 3: Configure App (Day 3)

### Update API Endpoint
Edit `mobile-app/lib/config/app_config.dart`:
```dart
static const String apiBaseUrl = 'https://your-app-api.herokuapp.com/api';
```

### Add Firebase Files
```bash
# Android
cp google-services.json mobile-app/android/app/

# iOS
cp GoogleService-Info.plist mobile-app/ios/Runner/
```

### Update Package Names
**Android**: Edit `android/app/build.gradle`
```gradle
applicationId "com.yourcompany.reminderapp"
```

**iOS**: Open Xcode → Runner → General → Bundle Identifier
```
com.yourcompany.reminderapp
```

---

## Step 4: Create Keystore (Android - Day 3)

```bash
cd mobile-app

# Create keystore
keytool -genkey -v -keystore ~/reminder-app-key.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias reminder-app

# Create key.properties
cp android/key.properties.example android/key.properties

# Edit android/key.properties with your keystore info
```

---

## Step 5: Test Everything (Day 4-5)

```bash
# Test on device
flutter run --release

# Check:
- Registration works
- Login works
- Reminders work
- Notifications appear
- Offline mode works
```

---

## Step 6: Create Assets (Day 6-7)

### App Icon (Required)
- Create 1024x1024 PNG
- No transparency, square
- Use online generator for all sizes: https://icon.kitchen

### Screenshots (Required)
- iOS: Capture in simulator (Cmd+S)
- Android: Capture in emulator

Need at least:
- iOS: 6.5" (1284x2778) - 2 screenshots minimum
- Android: Phone (1080x1920) - 2 screenshots minimum

---

## Step 7: Build Apps (Day 8)

### Android
```bash
cd mobile-app
./build_android.sh

# Output: build/app/outputs/bundle/release/app-release.aab
```

### iOS (macOS only)
```bash
cd mobile-app
./build_ios.sh

# Then in Xcode:
# Product → Archive → Distribute → App Store Connect
```

---

## Step 8: Create Store Listings (Day 9)

### Apple App Store

1. Go to https://appstoreconnect.apple.com
2. My Apps → + → New App
3. Fill in:
   - Name: Reminder App
   - Language: English
   - Bundle ID: com.yourcompany.reminderapp
   - SKU: REMINDER001

4. Add info:
   - Description (copy from docs/app-store-metadata/APP_STORE_LISTING.md)
   - Screenshots
   - Privacy Policy URL
   - Category: Productivity

### Google Play

1. Go to https://play.google.com/console
2. Create App
3. Fill in store listing (use template from docs)
4. Upload screenshots
5. Complete content rating

---

## Step 9: Submit (Day 10)

### Apple
1. Upload build from Xcode
2. Wait ~10 minutes for processing
3. Select build in App Store Connect
4. Click "Submit for Review"

**Review time**: 1-7 days

### Google
1. Upload AAB file
2. Create release
3. Add release notes
4. Review and rollout

**Review time**: 1-3 days

---

## Step 10: Wait & Monitor

- Check email for review updates
- Monitor App Store Connect / Play Console
- If rejected, fix issues and resubmit
- Once approved, test downloads!

---

## Need Help?

📚 **Full Guides:**
- [Complete Publishing Guide](./docs/PUBLISHING_GUIDE.md)
- [Pre-Launch Checklist](./docs/PRE_LAUNCH_CHECKLIST.md)
- [Deployment Guide](./docs/DEPLOYMENT.md)

💬 **Support:**
- Check documentation first
- Review Apple/Google guidelines
- Search Stack Overflow
- Check our issues on GitHub

---

## Quick Troubleshooting

**Build fails?**
- Run `flutter clean && flutter pub get`
- Check Firebase files are in place
- Verify keystore configuration

**App rejected?**
- Read rejection reason carefully
- Fix the specific issue
- Test thoroughly
- Resubmit

**Notifications not working?**
- Verify Firebase configuration
- Check APNs key uploaded (iOS)
- Test on real device
- Check notification permissions

---

## Estimated Costs

- Apple Developer: $99/year
- Google Play: $25 one-time
- Backend Hosting: $10-30/month (starts free on Heroku)
- Domain: $10-15/year
- **Total Year 1**: ~$150-200 + monthly hosting

---

## Timeline

| Week | Tasks |
|------|-------|
| **Week 1** | Setup accounts, deploy backend, configure Firebase |
| **Week 2** | Configure apps, create assets, test thoroughly |
| **Week 3** | Build apps, create store listings, submit |
| **Week 4** | Review period, respond to feedback, launch! |

---

## Success Checklist ✅

Before submitting, ensure:
- [ ] Backend is live and accessible via HTTPS
- [ ] Firebase is configured (not demo)
- [ ] App tested on real devices
- [ ] Privacy policy is published
- [ ] Screenshots show actual app
- [ ] All features work offline
- [ ] No crashes or major bugs

---

**Ready to launch? You've got this! 🚀**

Questions? Check the full guides in the `docs/` folder.
