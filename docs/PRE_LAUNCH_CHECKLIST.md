# 🚀 Pre-Launch Checklist

Use this checklist to ensure everything is ready before submitting your app to the App Store and Google Play Store.

## ✅ Phase 1: Accounts & Setup (Days 1-2)

### Developer Accounts
- [ ] **Apple Developer Account** registered and active ($99/year)
  - URL: https://developer.apple.com/account
  - Payment method added
  - Agreement signed

- [ ] **Google Play Developer Account** registered and active ($25 one-time)
  - URL: https://play.google.com/console
  - Payment completed
  - Identity verified

### Domain & Hosting
- [ ] **Domain name** purchased (e.g., remindernotify.app)
- [ ] **SSL certificate** configured (HTTPS)
- [ ] **Backend API** deployed and accessible
- [ ] **Admin dashboard** deployed
- [ ] **Privacy policy** page published at remindernotify.app/privacy
- [ ] **Terms of service** page published at remindernotify.app/terms
- [ ] **Support page** or email configured

---

## ✅ Phase 2: Backend & Infrastructure (Days 3-5)

### Production Backend
- [ ] Backend deployed to production server
- [ ] Database configured (PostgreSQL production instance)
- [ ] Redis configured (production instance)
- [ ] Environment variables set correctly
- [ ] CORS configured for production domains
- [ ] Rate limiting enabled
- [ ] Error logging configured
- [ ] Backup strategy in place
- [ ] Health endpoint responding: https://api.remindernotify.app/health

### Firebase Configuration
- [ ] **Production Firebase project** created (NOT demo)
- [ ] **Authentication** enabled:
  - [ ] Email/Password
  - [ ] Google Sign-In
  - [ ] Apple Sign-In
  - [ ] Twitter Login
- [ ] **Cloud Messaging** enabled
- [ ] **APNs key** uploaded (for iOS)
- [ ] **google-services.json** downloaded (Android)
- [ ] **GoogleService-Info.plist** downloaded (iOS)
- [ ] Firebase credentials added to backend `.env`
- [ ] Test notifications working

### File Storage
- [ ] AWS S3 bucket created (or alternative)
- [ ] Bucket configured for public read access
- [ ] Credentials added to backend
- [ ] File upload tested

---

## ✅ Phase 3: Mobile App Configuration (Days 6-8)

### General Configuration
- [ ] Update API endpoint in `lib/config/app_config.dart`:
  ```dart
  static const String apiBaseUrl = 'https://api.remindernotify.app/api';
  ```
- [ ] App name set in `pubspec.yaml`
- [ ] Version number set: `version: 1.0.0+1`
- [ ] All placeholder text replaced with final content

### Android Configuration
- [ ] Package name updated in `android/app/build.gradle`:
  ```gradle
  applicationId "com.remindernotify.app"
  ```
- [ ] `google-services.json` added to `android/app/`
- [ ] Keystore created:
  ```bash
  keytool -genkey -v -keystore ~/reminder-app-key.jks \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -alias reminder-app
  ```
- [ ] `android/key.properties` created with keystore info
- [ ] Deep linking configured in `AndroidManifest.xml`
- [ ] App icon added (see Assets section below)

### iOS Configuration
- [ ] Bundle Identifier set in Xcode
- [ ] `GoogleService-Info.plist` added to `ios/Runner/`
- [ ] Deep linking configured in `Info.plist`
- [ ] App icon added (see Assets section below)
- [ ] Signing certificates configured in Xcode
- [ ] Provisioning profiles configured

---

## ✅ Phase 4: App Assets (Days 9-10)

### App Icon
- [ ] **1024x1024** PNG created (no transparency, square)
- [ ] Icon recognizable at small sizes
- [ ] Follows platform guidelines
- [ ] No text overlays (optional guideline)
- [ ] Generated for all sizes (use script or tool)

### Screenshots
#### iOS Screenshots
- [ ] **6.5" Display** (iPhone 14 Pro Max): 1284 x 2778 px (2-8 screenshots)
- [ ] **5.5" Display** (iPhone 8 Plus): 1242 x 2208 px (2-8 screenshots)
- [ ] **12.9" iPad Pro**: 2048 x 2732 px (optional, 2-8 screenshots)

#### Android Screenshots
- [ ] **Phone**: 1080 x 1920 px minimum (2-8 screenshots)
- [ ] **7" Tablet**: 1200 x 1920 px (optional, 2-8 screenshots)
- [ ] **10" Tablet**: 1920 x 2560 px (optional, 2-8 screenshots)
- [ ] **Feature Graphic**: 1024 x 500 px (required for Google Play)

### Screenshot Content
- [ ] Show key features
- [ ] Include app in different states
- [ ] Add captions/text overlays explaining features
- [ ] Use real content (not lorem ipsum)
- [ ] Showcase both languages if bilingual
- [ ] No competitor names or logos
- [ ] High quality, not blurry

---

## ✅ Phase 5: App Store Listings (Days 11-12)

### Apple App Store Connect
- [ ] App created in App Store Connect
- [ ] App Information filled:
  - [ ] Name: "Reminder App"
  - [ ] Subtitle (30 chars)
  - [ ] Primary Language: English
  - [ ] Category: Productivity
  - [ ] Secondary Category (optional): Lifestyle

- [ ] Privacy Policy URL added
- [ ] Support URL added
- [ ] Marketing URL added (optional)
- [ ] App description written (4000 chars max)
- [ ] Keywords added (100 chars, comma-separated)
- [ ] Screenshots uploaded (all required sizes)
- [ ] App icon uploaded (1024x1024)
- [ ] Age rating completed
  - Answer questionnaire
  - Likely result: 4+
- [ ] Copyright information added
- [ ] Demo account credentials provided (if needed)

### Google Play Console
- [ ] App created in Play Console
- [ ] Store listing filled:
  - [ ] App name: "Reminder App"
  - [ ] Short description (80 chars)
  - [ ] Full description (4000 chars)
  - [ ] App icon (512x512)
  - [ ] Feature graphic (1024x500)
  - [ ] Screenshots (2-8 per device type)

- [ ] Categorization:
  - [ ] App category: Productivity
  - [ ] Tags selected

- [ ] Contact details:
  - [ ] Email
  - [ ] Website
  - [ ] Phone (optional)

- [ ] Privacy Policy URL
- [ ] Store settings:
  - [ ] App access confirmed
  - [ ] Ads declaration (No ads)
  - [ ] Target audience set
  - [ ] News app declaration (No)

- [ ] Content rating completed
  - [ ] Questionnaire filled
  - [ ] Certificate received

---

## ✅ Phase 6: Testing (Days 13-15)

### Functional Testing
- [ ] User registration works
- [ ] Login works (email)
- [ ] Social login works (Google, Apple)
- [ ] Create reminder works
- [ ] Edit reminder works
- [ ] Delete reminder works
- [ ] Notifications appear on time
- [ ] Notifications work when app is closed
- [ ] Recurring reminders work correctly
- [ ] Categories work
- [ ] Image upload works
- [ ] Links in notifications work
- [ ] Language switching works
- [ ] Offline mode works
- [ ] Background sync works

### Device Testing
- [ ] Tested on iOS (multiple devices/simulators)
- [ ] Tested on Android (multiple devices/emulators)
- [ ] Tested on tablets
- [ ] Tested on different OS versions
- [ ] Tested with different screen sizes
- [ ] Tested in portrait and landscape

### Edge Cases
- [ ] Poor network connectivity handled
- [ ] Airplane mode works
- [ ] App works after device restart
- [ ] Notifications work after device restart
- [ ] Low storage scenario handled
- [ ] Permission denials handled gracefully
- [ ] App doesn't crash with invalid data
- [ ] API errors handled properly

### Performance
- [ ] App starts quickly (< 3 seconds)
- [ ] Smooth scrolling
- [ ] No memory leaks
- [ ] Battery usage acceptable
- [ ] Network usage optimized
- [ ] No ANR (Application Not Responding) on Android
- [ ] No crashes

### Security
- [ ] API uses HTTPS
- [ ] Passwords not stored in plain text
- [ ] Authentication tokens secured
- [ ] No sensitive data in logs
- [ ] User data encrypted where appropriate

---

## ✅ Phase 7: Build & Submit (Days 16-18)

### Android Build
- [ ] Run build script: `./build_android.sh`
- [ ] Build completes successfully
- [ ] AAB file generated: `build/app/outputs/bundle/release/app-release.aab`
- [ ] Test on device before uploading
- [ ] Upload to Play Console → Production → Create new release
- [ ] Release notes added
- [ ] Reviewed all settings
- [ ] **Submitted for review**

### iOS Build
- [ ] Run build script: `./build_ios.sh`
- [ ] Open `ios/Runner.xcworkspace` in Xcode
- [ ] Select "Any iOS Device" as target
- [ ] Product → Archive
- [ ] Archive created successfully
- [ ] Distribute App → App Store Connect
- [ ] Upload completes
- [ ] Wait for processing (5-15 minutes)
- [ ] Build appears in App Store Connect
- [ ] Build selected in app version
- [ ] All metadata confirmed
- [ ] **Submitted for review**

---

## ✅ Phase 8: Post-Submission (Days 19-25)

### Monitoring
- [ ] Check App Store Connect for status updates
- [ ] Check Play Console for status updates
- [ ] Monitor email for review feedback
- [ ] Respond quickly to any rejection reasons

### Preparation for Launch
- [ ] Marketing materials ready
- [ ] Social media accounts set up
- [ ] Press release prepared (optional)
- [ ] Launch announcement ready
- [ ] Support team briefed
- [ ] Monitoring tools configured (Crashlytics, Analytics)

### After Approval
- [ ] Test download from App Store
- [ ] Test download from Play Store
- [ ] Verify app works as expected
- [ ] Post launch announcement
- [ ] Monitor crash reports
- [ ] Monitor user reviews
- [ ] Respond to user feedback
- [ ] Plan first update

---

## ⚠️ Common Mistakes to Avoid

1. **Missing Privacy Policy** - Must be accessible before submission
2. **Wrong Bundle ID/Package Name** - Can't change after first upload
3. **Not testing on real devices** - Simulators don't catch everything
4. **Forgot to update API endpoint** - App won't work in production
5. **Missing Firebase config files** - Push notifications won't work
6. **Not signing Android build** - Can't upload to Play Store
7. **Misleading screenshots** - Must match actual app
8. **Incomplete testing** - Causes rejections
9. **No demo account** - Required by Apple if app needs login
10. **Forgetting to enable notifications permission** - Core feature won't work

---

## 📞 Support Resources

- **Apple Developer Support**: https://developer.apple.com/support/
- **App Store Review Guidelines**: https://developer.apple.com/app-store/review/guidelines/
- **Google Play Support**: https://support.google.com/googleplay/android-developer
- **Google Play Policy**: https://play.google.com/about/developer-content-policy/

---

## 🎯 Timeline Summary

| Phase | Days | Key Milestones |
|-------|------|----------------|
| **Setup** | 1-2 | Accounts created, domain purchased |
| **Backend** | 3-5 | API deployed, Firebase configured |
| **App Config** | 6-8 | Apps configured, tested locally |
| **Assets** | 9-10 | Icons, screenshots created |
| **Listings** | 11-12 | Store metadata completed |
| **Testing** | 13-15 | Comprehensive testing done |
| **Build** | 16-18 | Apps built and submitted |
| **Review** | 19-25 | Waiting for approval |

**Total Time: ~3-4 weeks**

---

## ✨ Final Check Before Submission

Answer these questions. All should be "YES":

1. Have you tested the app on real devices? **YES / NO**
2. Does the app work offline as advertised? **YES / NO**
3. Do notifications work when app is closed? **YES / NO**
4. Is the privacy policy accessible and accurate? **YES / NO**
5. Are all screenshots showing actual app features? **YES / NO**
6. Have you tested all social login methods? **YES / NO**
7. Is the backend API using HTTPS? **YES / NO**
8. Have you checked for crashes and ANRs? **YES / NO**
9. Does the app description match functionality? **YES / NO**
10. Have you provided demo credentials (if needed)? **YES / NO**

If any answer is "NO", address it before submitting!

---

**Good luck with your launch! 🚀**

**Remember**: First submission is a learning experience. If rejected, don't worry - address the issues and resubmit!
