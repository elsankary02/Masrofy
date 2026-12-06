<div align="center">

# 💚 Masrofy | مصروفي

**A personal finance tracker built with Flutter.**

Organize your income, expenses, debts, and savings goals in one place.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/image/masrofy-dark.svg">
  <img alt="Masrofy App Showcase" src="assets/image/masrofy-light.svg" width="100%">
</picture>

![Flutter](https://img.shields.io/badge/Flutter-Dart%203.13.5-02569B?logo=flutter&logoColor=white)
![State](https://img.shields.io/badge/State-Cubit%20(flutter__bloc)-0F5132)
![Localization](https://img.shields.io/badge/Locale-Arabic%20%7C%20English-C59B27)
![Themes](https://img.shields.io/badge/Theme-Light%20%26%20Dark-13221B)

</div>

---

## Screens

<p align="center">
  <a href="https://raw.githubusercontent.com/elsankary02/masrofy/master/assets/images/masrofy-showcase.png">
    <img
      src="https://raw.githubusercontent.com/elsankary02/masrofy/master/assets/images/masrofy-showcase.png"
      alt="Masrofy application preview"
      width="100%"
    />
  </a>
</p>

## Features

| Module | What it does |
| --- | --- |
| **Dashboard** | View your balance, income, and expense summaries, with an option to hide or show financial values. |
| **Expenses** | Add and delete expenses with an amount, category, date, and optional note. |
| **Income** | Add, edit, and delete income records. |
| **Debts** | Manage debts, track paid amounts, and monitor what remains. |
| **Savings Goals** | Create, update, and delete goals, and track active and completed goals. |
| **Transactions** | View income and expense records together, ordered by date. |
| **Reports** | Review income and expenses over available date ranges, with an expense breakdown by category. |
| **Appearance** | Switch between light and dark themes. |
| **Localization** | Use the app in Arabic or English. |

**Local-first:** Financial records are stored locally on the device using SharedPreferences, with JSON serialization. The current project does not include cloud synchronization or a remote database.

Also: full Arabic and English localization, Material 3 UI, Cairo typography, and persisted light/dark theme preferences.

## Tech stack

| Area | Packages / Technologies |
| --- | --- |
| Framework & Language | `Flutter`, `Dart` |
| State management | `flutter_bloc` (Cubit) |
| Navigation | `go_router` |
| Localization | `easy_localization` |
| Local storage | `shared_preferences` |
| Image selection | `image_picker` |
| Icons | `font_awesome_flutter` |
| UI | Material 3 |
| Typography | Cairo |
| App configuration | `flutter_native_splash`, `flutter_launcher_icons` |

## Architecture

Feature-oriented structure using **Clean Architecture principles**. Features are organized into data, domain, and presentation layers, while shared application code lives in `core/`.

```text
lib/
├── core/
│   ├── router/
│   ├── services/
│   ├── theme/
│   ├── utils/
│   └── widgets/
│
├── features/
│   ├── auth/
│   ├── debts/
│   ├── expense/
│   ├── goals/
│   ├── income/
│   ├── main/
│   │   └── tabs/
│   │       ├── home_tab/
│   │       ├── more_tab/
│   │       ├── reports_tab/
│   │       └── transactions_tab/
│   ├── notification/
│   └── splash/
│
├── app.dart
└── main.dart

assets/
├── fonts/
├── images/
└── translations/
    ├── ar.json
    └── en.json
```

The architecture separates the main responsibilities:

- **Presentation:** Screens, reusable widgets, Cubits, and UI states.
- **Domain:** Entities, repository contracts, and use cases.
- **Data:** Models, local data sources, and repository implementations.

The exact folder arrangement can vary slightly between features.

## Local Data Storage

Masrofy uses **SharedPreferences** for local persistence.

- Financial records are serialized as JSON.
- Data is stored locally on the device.
- The app currently works without a remote API or cloud database.

## Getting started

**Requirements:**

- Flutter SDK compatible with the Dart SDK constraint in `pubspec.yaml` (`^3.13.5`).
- Android Studio or VS Code.
- An Android emulator or connected device.

**Installation:**

```bash
git clone https://github.com/elsankary02/Masrofy.git
cd Masrofy
flutter pub get
flutter run
```

## Project Status

Masrofy is currently under development.

The project includes local income, expense, debt, and savings-goal management, alongside dashboard, transaction, and reporting features.

Cloud synchronization and remote API integration are not currently implemented.

## Author

**Mohamed Ibrahim (ElSankary)**

- [GitHub](https://github.com/elsankary02)

---

<div align="center">

Made with ❤️ using Flutter

**Masrofy — Your Money, Your Control. 💚**

</div>
