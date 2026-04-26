# Laza — Flutter E-Commerce App

A Flutter e-commerce app for browsing products, managing a cart, and switching between English and Arabic with light/dark theme support.

---

## Features

- Sign up form with inline validation and animated transition to home
- Product listing fetched from FakeStore API with local caching
- Auto-scrolling banner, responsive grid, and product detail screen
- Shopping cart with live total, remove items, and clear cart
- Light / dark theme toggle
- English / Arabic language toggle

---

## Tech Stack

- **State management** — `flutter_bloc` (Cubit)
- **HTTP** — `dio`
- **Cache** — `shared_preferences`
- **Images** — `cached_network_image`
- **Localization** — `flutter_localizations` + ARB files

---

## Getting Started

```bash
# Install dependencies
flutter pub get

# Generate localization files
flutter gen-l10n

# Run the app
flutter run
```

---

## Localization

All strings are in `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`. To add a new string, add the key to both files then run `flutter gen-l10n`.
