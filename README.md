<div align="center">

# 🏎️ JAA Rentals

### Luxury car-rental app — premium cars, premium experience

[![Flutter](https://img.shields.io/badge/Flutter-3.41-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.11-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20Android%20%7C%20Web-lightgrey)]()
[![License](https://img.shields.io/badge/License-Proprietary-red)]()

</div>

---

## 📖 Overview

**JAA Rentals** is a luxury car-rental experience. A glowing onboarding screen
leads into a dark, premium home feed of high-end vehicles with brand filters and
a search flow, finished with a floating glassy navigation bar — recreated
pixel-faithfully from the source Figma design.

> _"Premium cars. Enjoy the luxury."_

## ✨ Features

| Area | Description |
| --- | --- |
| 👋 **Onboarding** | Glowing iPhone mockup over a dark bottom sheet with CTA |
| 🚗 **Home feed** | Greeting header, search bar, brand chips and "Recently Viewed" car cards |
| ⭐ **Car cards** | Vehicle name, price and rating in a clean dark surface |
| 🔍 **Search** | Dedicated search screen for browsing the fleet |
| 🧊 **Glass bottom nav** | Floating blurred navigation shared across screens |
| 🎨 **Theming** | Dark `#111111` canvas with the signature `#FFF500` electric-yellow accent |

## 🛠️ Tech Stack

- **Flutter** (Material 3) — cross-platform UI
- **RadialGradient / BackdropFilter** — glow and glassmorphism effects
- **Shared components** — reusable bottom navigation across screens

## 📂 Project Structure

```
lib/
├── main.dart            # App entry, dark theme, routes to welcome
├── welcome_screen.dart  # Onboarding hero + get-started
├── home_screen.dart     # Car feed, brands, search row
├── search_screen.dart   # Fleet search
└── app_bottom_nav.dart  # Shared floating navigation bar
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `^3.11.5`
- A connected device, emulator or Chrome

### Run

```bash
flutter pub get      # install dependencies
flutter run          # launch on the default device
```

### Build release

```bash
flutter build apk --release      # Android
flutter build ios --release      # iOS
flutter build web --release      # Web
```

## 🧪 Testing

Widget tests cover onboarding render and the welcome → home navigation.

```bash
flutter test                       # run all tests
flutter test --reporter expanded   # verbose output
```

The latest run log is saved under [`logs/test_results.log`](logs/test_results.log).

## 📸 Screenshots

> Add device captures to `assets/screenshots/` and reference them here.

---

<div align="center">
<sub>Built with Flutter • Design recreated from Figma</sub>
</div>
