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
<img width="500" height="410" alt="6" src="https://github.com/user-attachments/assets/76cb1c74-107c-4e40-9337-37e657d4c07e" />
<img width="503" height="415" alt="5" src="https://github.com/user-attachments/assets/cf1f276d-eb19-414d-bcfb-6cee9e4cf0f2" />
<img width="498" height="415" alt="4" src="https://github.com/user-attachments/assets/8c215d71-8354-4137-b256-3c4f463bde32" />
<img width="500" height="412" alt="3" src="https://github.com/user-attachments/assets/5459aab0-fce9-45cb-b49b-a59038da4e92" />
<img width="497" height="360" alt="2" src="https://github.com/user-attachments/assets/d707afad-79aa-4b24-a02c-3c28fabf3c96" />
<img width="501" height="412" alt="1" src="https://github.com/user-attachments/assets/a1abe4b5-787e-4d67-abfd-5876e9f4a4af" />
<img width="494" height="556" alt="7" src="https://github.com/user-attachments/assets/c4eec784-eb24-409d-90ed-ea6ed2583cd8" />

## Localization

All strings are in `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`. To add a new string, add the key to both files then run `flutter gen-l10n`.
