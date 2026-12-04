# GST Calculator

A small offline Flutter Android app. Enter a price before GST, edit the GST percentage, and the GST amount and final price update as you type.

## Features
- Editable GST percentage (starts at 18% as a changeable default).
- Live GST amount and total calculation.
- INR formatting with Indian comma grouping.
- GST rounded to the nearest paisa.
- Copy final total and reset controls.
- No network permission or third-party runtime packages.

## Formula
GST amount = price before GST × GST percentage ÷ 100  
Total = price before GST + GST amount

## Cloud build
The repository's GitHub Actions workflow builds this app on GitHub-hosted runners. It runs the automated tests and uploads `app-release.apk` as the `gst-calculator-apk` artifact. No Flutter installation is needed on your PC.

## Local development (optional)
With Flutter installed:
```bash
flutter pub get
flutter test
flutter analyze
flutter run
flutter build apk --release
```
