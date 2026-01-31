# Keystores Directory

This directory is for storing your Android signing keystores.

## Generating a Keystore

Run the following command to generate a release keystore:

```bash
keytool -genkey -v \
  -keystore reminder-app-release.jks \
  -keyalias reminder-app \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000
```

You will be prompted for:
- Keystore password (remember this!)
- Key password (can be same as keystore password)
- Your name, organization, and location details

## Important Notes

1. **NEVER commit keystores to version control**
2. **Back up your keystore securely** - you need the same keystore for all app updates
3. **Remember your passwords** - there's no way to recover them
4. If you lose your keystore, you cannot update your app on Google Play

## After Generating

1. Move the generated `.jks` file to this directory
2. Update `android/key.properties` with your passwords
3. Add `*.jks` to `.gitignore` (already configured)
