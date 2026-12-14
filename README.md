# Bill Split

<p align="center">
  <img src="docs/screenshots/app_icon.png" alt="Bill Split app icon" width="120" />
</p>

<p align="center">
  <strong>Flutter Bill Split</strong> — forms, tips, tax, money formatting, and SQLite history.<br/>
  Built by <strong>RHproductions</strong> · <a href="mailto:ranahassan007@yahoo.com">ranahassan007@yahoo.com</a>
</p>

<p align="center">
  <img src="docs/screenshots/logo.png" alt="Bill Split logo" width="420" />
</p>

---

## Overview

**Bill Split** is an Android practice app made with **Flutter & Dart**. Enter a restaurant bill, choose people, tax and tip, then see each person’s share with proper currency formatting. Saved splits live in a local **SQLite** database.

| Feature | Details |
|---|---|
| Calculator | Bill · people · tax slider · tip presets / custom |
| Money formatting | Currency symbol, decimals, thousands separators |
| Database | `sqflite` split history |
| Settings | Currency, tip/tax defaults, round-up, auto-save |
| Pages | Calculator · History · Settings · How to use · Benefits · About |
| Branding | Custom app icon, logo, native splash |

---

## Screenshots

### Splash & branding

<p align="center">
  <img src="docs/screenshots/splash.png" alt="Splash screen" width="260" />
</p>

### Main screens

| Calculator | Branding |
|:---:|:---:|
| <img src="docs/screenshots/logo.png" alt="Bill Split logo" width="260" /> | <img src="docs/screenshots/app_icon.png" alt="App icon" width="160" /> |

---

## Features

### Calculator
- Bill total and people count (number forms)
- Tax percent slider
- Tip presets (10 / 15 / 18 / 20 / 25%) + custom tip
- Optional note (e.g. “Dinner with friends”)
- Navy summary card: per person, tax, tip, grand total
- Save to history · quick share summary

### Split history
- Every saved split is stored in SQLite
- Swipe to delete one row
- Clear all from the history screen

### Settings
- Currency (USD, EUR, GBP, PKR, INR, CAD, AUD)
- Show currency symbol
- Thousands separator
- Default tip & tax
- Round up per person
- Auto-save on quick share

### Info pages
- **How to use** — step-by-step guide
- **Benefits** — why this practice app helps
- **About** — app info + developer contact

---

## Tech stack

- Flutter / Dart
- Material 3 UI
- `sqflite` + `path` + `path_provider`
- `shared_preferences`
- `intl` (money formatting)
- `url_launcher`
- `flutter_launcher_icons`
- `flutter_native_splash`

---

## Project structure

```text
lib/
  main.dart
  theme/app_theme.dart
  models/split_record.dart
  database/split_database.dart
  services/settings_service.dart
  screens/
    split_screen.dart
    history_screen.dart
    settings_screen.dart
    how_to_use_screen.dart
    benefits_screen.dart
    about_screen.dart
  widgets/
    app_drawer.dart
    brand_logo.dart
assets/branding/
  app_icon.png
  logo.png
  splash.png
docs/screenshots/
```

---

## Requirements

- Flutter SDK (stable)
- Android Studio
- Android device or emulator (USB debugging enabled for a physical phone)

---

## Getting started

### 1. Open the project

```bash
cd bill_split
flutter pub get
```

Android Studio → **File → Open** → select the folder with `pubspec.yaml`.

### 2. Run on emulator / phone

```bash
flutter devices
flutter run
```

### 3. If `flutter run` crashes on Windows (DartWorker)

Build an APK and install with `adb` (works well on Oppo / USB):

```bash
flutter clean
flutter pub get
flutter build apk --debug
adb devices
adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

### 4. Java / Gradle notes (Windows)

If you see Java/Gradle incompatibility errors, point Flutter to Android Studio’s JDK:

```bash
flutter config --jdk-dir="C:\Program Files\Android\Android Studio\jbr"
```

This project is configured for modern Flutter Android tooling:

- Gradle **9.5.0**
- Android Gradle Plugin **9.3.1**
- `android.builtInKotlin=false`
- `android.newDsl=false`

See [`FIX_JAVA_GRADLE.md`](FIX_JAVA_GRADLE.md) and [`RUN_ON_OPPO.md`](RUN_ON_OPPO.md).

---

## How to use the app

1. Enter the bill total and number of people.
2. Adjust tax and tip (presets or custom).
3. Read each person’s share on the navy card.
4. Tap **Save split to history** (or enable auto-save in Settings).
5. Open the menu (☰) for History, Settings, How to use, Benefits, About.

---

## Developer

| | |
|---|---|
| Studio | **RHproductions** |
| Email | [ranahassan007@yahoo.com](mailto:ranahassan007@yahoo.com) |
| GitHub | [@ranahassan007](https://github.com/ranahassan007) |

---

## License

This project is provided for learning and portfolio practice.  
You may use and modify it for personal / educational work with credit to **RHproductions**.

---

<p align="center">
  Made with Flutter by <strong>RHproductions</strong>
</p>
