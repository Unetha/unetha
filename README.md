# Liquid Glass Personal UI (Flutter)

A small, unbranded Android UI experiment inspired by Apple's Liquid Glass visual language. It is a standalone Flutter app screen, not an Android launcher and it does not replace Samsung One UI or system icons.

## What is included

- Frosted/translucent glass surfaces using Flutter `BackdropFilter`
- Gradient wallpaper with soft ambient light orbs
- Glass search bar, app tiles and floating bottom dock
- Focus mood toggle and tappable sample app tiles
- No third-party runtime packages

## Cloud APK build (no local Flutter installation)

This repository contains a GitHub Actions workflow at `.github/workflows/build-apk.yml`. It builds the app on GitHub-hosted cloud runners using Flutter 3.50.1 and a compatible Android Gradle toolchain.

1. Open the **Actions** tab.
2. Select **Build Android APK**.
3. Select **Run workflow** on the `main` branch.
4. Open the completed workflow run and download the `liquid-glass-android-apk` artifact.
5. Extract the artifact ZIP. It contains `app-release.apk`.
6. Transfer the APK to the Galaxy S24 Ultra and open it to install.

The workflow also runs the Flutter widget tests before building the release APK. The APK is signed with the default debug signing key for personal sideload testing; it is not intended for Play Store publishing.

## Local development (optional)

With Flutter 3.50.1 installed:

```bash
flutter pub get
flutter test
flutter run
flutter build apk --release
```

## Notes

- The cloud workflow generates missing Android Gradle wrapper files on its runner using `flutter create --platforms=android .`.
- The time and status icons are decorative UI elements; they do not read Android system status data.
- This is an app UI, not a full system-wide theme engine. Android does not allow an ordinary app to restyle other apps or the system UI globally.
