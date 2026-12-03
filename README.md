```html
<table>
  <tr>
    <td valign="middle">
      <h1>💚 Masrofy | مصروفي</h1>
      <p><strong>A personal finance tracker built with Flutter.</strong></p>
      <p>Organize income, expenses, debts, and savings goals in one place.</p>
    </td>
    <td align="right" width="170">
      <img
        src="assets/images/launcher_icon.png"
        alt="Masrofy app icon"
        width="132"
        style="border-radius: 24px;"
      />
    </td>
  </tr>
</table>

<p align="center">
  <img
    src="https://github.com/user-attachments/assets/6d5eec7f-3645-4372-bfbc-c221a17e4c3f"
    alt="Masrofy application preview"
    width="100%"
  />
</p>

---

## 📱 About Masrofy

**Masrofy** is a personal finance application designed to help users keep track of their money through a clear dashboard and focused tools for everyday financial records.

The project is built with Flutter and Dart, follows a feature-oriented structure with Clean Architecture layers, and stores app data locally on the device.

## ✨ Features

- **Dashboard:** View balance, income, and expense summaries, with an option to hide or show financial values.
- **Expense Tracking:** Add and delete expenses with an amount, category, date, and optional note.
- **Income Management:** Add, edit, and delete income records.
- **Debt Tracking:** Add, edit, and delete debts, and follow paid and remaining amounts.
- **Savings Goals:** Create, update, and delete goals, and track active and completed goals.
- **Transactions:** View income and expense records together, ordered by date.
- **Reports:** Review income and expenses over available date ranges, with an expense breakdown by category.
- **Appearance:** Switch between light and dark themes.
- **Localization:** Arabic and English language support.

## 🧱 Architecture

Masrofy uses **Clean Architecture principles** with a feature-oriented project structure.

The main layers are:

- **Presentation:** Pages, reusable widgets, Cubits, and UI states.
- **Domain:** Entities, repository contracts, and use cases.
- **Data:** Models, local data sources, and repository implementations.

This separation keeps UI concerns, application logic, and data handling organized. The exact folder arrangement can vary slightly between features.

## 🗃️ Local Data Storage

The application uses **SharedPreferences** for local persistence. Financial records are serialized as JSON and stored on the device.

The current implementation is local-first; this repository does not include a remote API or cloud database integration.

## 🛠️ Tech Stack

### Main Technologies

- [Flutter](https://flutter.dev/) — UI framework
- [Dart](https://dart.dev/) — Programming language
- [flutter_bloc](https://pub.dev/packages/flutter_bloc) — State management with Cubit
- [go_router](https://pub.dev/packages/go_router) — Navigation
- [easy_localization](https://pub.dev/packages/easy_localization) — Arabic and English localization
- [shared_preferences](https://pub.dev/packages/shared_preferences) — Local key-value storage
- [font_awesome_flutter](https://pub.dev/packages/font_awesome_flutter) — Icons
- [image_picker](https://pub.dev/packages/image_picker) — Image selection component

### UI and Project Assets

- Material 3
- Cairo font family
- Light and dark themes
- App launcher icon and native splash configuration

## 📂 Project Structure

The code is organized by feature, with shared application components under `core`.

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
```

## 🌍 Localization

The app includes Arabic and English translations stored in:

- `assets/translations/ar.json`
- `assets/translations/en.json`

## 🚀 Getting Started

### Prerequisites

- Flutter SDK compatible with the Dart SDK constraint in `pubspec.yaml` (`^3.13.5`)
- Android Studio or VS Code
- An emulator or a connected device

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/elsankary02/Masrofy.git
   ```

2. Open the project directory:

   ```bash
   cd Masrofy
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

## 🚧 Project Status

Masrofy is under development. The repository currently includes local income, expense, debt, and goal management flows, along with dashboard, transaction, and reporting features. The project does not currently provide cloud synchronization or remote API integration.

## 👨‍💻 Developer

**Mohamed Ibrahim (ElSankary)**

- GitHub: [@elsankary02](https://github.com/elsankary02)

---

<p align="center">
  Made with ❤️ using Flutter
  <br />
  <strong>Masrofy — Your Money, Your Control. 💚</strong>
</p>
```
