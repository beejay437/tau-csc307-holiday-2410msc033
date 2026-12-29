# TAU-CSC 307 Holiday Practical Assignment

This repository holds my four Flutter apps for CSC 307: Mobile App Development with Flutter.

| Field | Value |
| --- | --- |
| Full name | Bolaji Akintunde Ayomide |
| Matric number | 24/10MSC033 |
| Department | Mathematics and Science (300 Level) |
| University | Thomas Adewumi University |
| GitHub | [@beejay437](https://github.com/beejay437) |
| Flutter version | 3.50.4 (stable) |
| Dart version | 3.14.4 |

## Apps

| App | Description | Folder | Status |
| --- | --- | --- | --- |
| 1 | Student Digital ID & Profile Card | `app1_profile_card/` | Done |
| 2 | Smart Unit & CGPA Calculator | `app2_unit_converter/` | Done |
| 3 | Personal Expense & Budget Tracker | `app3_expense_tracker/` | Done |
| 4 | Offline Notes & Task Manager | `app4_notes_app/` | Done |

## Project layout

```
tau-csc307-holiday-2410msc033/
├── README.md
├── app1_profile_card/
│   ├── assets/fonts/
│   ├── lib/ (data, models, screens, theme, widgets, main.dart)
│   ├── test/
│   └── screenshots/
├── app2_unit_converter/
│   ├── assets/fonts/
│   ├── lib/ (models, screens, services, theme, widgets, main.dart)
│   ├── test/
│   └── screenshots/
├── app3_expense_tracker/
│   ├── assets/fonts/
│   ├── lib/ (data, models, screens, services, theme, utils, widgets, main.dart)
│   ├── test/
│   └── screenshots/
└── app4_notes_app/
    ├── assets/fonts/
    ├── lib/ (data, models, screens, services, theme, utils, widgets, main.dart)
    ├── test/
    └── screenshots/
```

## How to run an app

```
cd app1_profile_card
flutter pub get
flutter run -d chrome
```

Replace `app1_profile_card` with the folder of the app you want to run. Run an app's tests with `flutter test` inside its folder.

## Screenshots

### App 1: Student Digital ID & Profile Card

| Light mode | Dark mode |
| --- | --- |
| ![Light mode](app1_profile_card/screenshots/light.png) | ![Dark mode](app1_profile_card/screenshots/dark.png) |

Phone-width layout:

![Mobile layout](app1_profile_card/screenshots/mobile.png)

Features: responsive layout (badge beside details on wide screens, stacked on phones), working Light/Dark toggle, tap-to-copy contacts, fonts bundled in `assets/fonts` (Barlow, Barlow Condensed and DM Mono, all under the SIL Open Font License).

### App 2: Smart Unit & CGPA Calculator

| Unit converter | CGPA calculator |
| --- | --- |
| ![Unit converter](app2_unit_converter/screenshots/convert.png) | ![CGPA calculator](app2_unit_converter/screenshots/cgpa.png) |

Input validation on the CGPA form:

![Validation errors](app2_unit_converter/screenshots/validation.png)

Features:

- Unit converter with four categories (length, mass, temperature, volume), live results, a swap button and a list of the value in every unit.
- Feet and inches, and pounds and ounces, can be typed in two boxes (for example 6 ft 1 in).
- CGPA calculator on the 5-point scale: add and remove courses, validated inputs (credit units must be a whole number from 0 to 10, and 0-unit courses are not counted), and a ruler showing the class of degree.
- Follows the device's light or dark setting.
- Unit and widget tests for the conversions, the CGPA formula and the validators.

### App 3: Personal Expense & Budget Tracker

| Home | Add expense | Add income |
| --- | --- | --- |
| ![Home](app3_expense_tracker/screenshots/home.png) | ![Add expense](app3_expense_tracker/screenshots/add.png) | ![Add income](app3_expense_tracker/screenshots/add-income.png) |

| Swipe to delete with Undo | Filtered to expenses |
| --- | --- |
| ![Undo](app3_expense_tracker/screenshots/undo.png) | ![Filter](app3_expense_tracker/screenshots/filter.png) |

Features:

- Home summary with balance, income and expenses (in naira), and a "Where it went" breakdown of spending by category.
- A separate Add transaction screen with validated title and amount, a category picker and a date picker.
- Filtering by type (all, income, expenses) and by category.
- Swipe a row left to delete it; an Undo message puts it back in the same place.
- Starts with sample data. Unit tests for totals, filters, formatting and validators.

### App 4: Offline Notes & Task Manager

| Home | Live search |
| --- | --- |
| ![Home](app4_notes_app/screenshots/home.png) | ![Search](app4_notes_app/screenshots/search.png) |

| Editor | Delete with Undo |
| --- | --- |
| ![Editor](app4_notes_app/screenshots/editor.png) | ![Undo](app4_notes_app/screenshots/undo.png) |

Features:

- Full create, read, update and delete: a New button opens the editor, tapping a card edits it, and a card can be deleted from the editor or by swiping it left (with Undo).
- Notes and tasks: tasks have a tick box, and finished tasks move to the bottom. Notes can be pinned to the top.
- Real-time search in titles and text, with the matching letters highlighted, plus an All / Notes / Tasks filter.
- Local persistence with `shared_preferences` (`SharedPreferencesAsync`): every change is saved as JSON and loaded again when the app starts, so notes survive a restart.
- Tests for saving and loading, search and filtering, and a widget test that saves a note, restarts the app and checks the note is still there.