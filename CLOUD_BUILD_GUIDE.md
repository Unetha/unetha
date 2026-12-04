# Build and download the Android APK

The repository includes a GitHub Actions workflow that builds the Android APK in the cloud. No Flutter, Dart, Android Studio, or Android SDK installation is needed on your Windows laptop.

## Get the APK
1. Open the repository's **Actions** tab.
2. Select **Build Android APK**.
3. Select **Run workflow** on the `main` branch (the workflow also runs automatically when code is pushed to `main`).
4. Open the latest completed run.
5. Download the artifact named `liquid-glass-android-apk`.
6. Extract the downloaded ZIP. It contains `app-release.apk`.
7. Transfer `app-release.apk` to your Galaxy S24 Ultra and open it.
8. Approve Android's "Install unknown apps" prompt for the app you used to open the APK, if requested.

## Signing and use
The release APK uses the default debug signing key to make personal sideload installation possible. It is not intended for Play Store publishing. The Actions artifact is retained for 14 days, so download it before it expires.
