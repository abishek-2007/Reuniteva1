# Reuniteva

A responsive **Flutter** application built with **Dart** and **Material 3**, structured for Android devices across phone, foldable, and tablet screen sizes.

## Project Structure

```text
Reuniteva/
├── android/                  # Android Gradle & manifest configuration
├── assets/
│   ├── icons/                # App icons
│   └── images/               # Static images & illustrations
├── lib/
│   ├── main.dart             # App entry point & theme wiring
│   ├── models/               # Data models (ReunitevaItem, AppUser)
│   ├── screens/              # App screens (Home, Explore, Report, Detail, Profile, Shell)
│   ├── services/             # Data & business logic service layer
│   ├── themes/               # Material 3 light/dark themes & design tokens
│   └── widgets/              # Reusable & responsive UI components
├── test/
│   └── widget_test.dart      # Widget smoke tests
├── analysis_options.yaml     # Dart linter rules
└── pubspec.yaml              # Dependencies & asset declarations
```

## Responsive Android Design

- Uses `LayoutBuilder` and `MediaQuery` breakpoints via `ResponsiveLayout`:
  - **Compact (< 600dp):** Single-column layout with bottom `NavigationBar`.
  - **Medium (600–839dp):** 2-column grid with adaptive `NavigationRail`.
  - **Expanded (≥ 840dp):** 3-column grid with centered max-width content and `NavigationRail`.
- Supports **Light** and **Dark** themes (with in-app toggle on Profile).

## Getting Started

```bash
cd Reuniteva
flutter pub get
flutter run
```

## Running Tests & Analysis

```bash
flutter analyze
flutter test
```
