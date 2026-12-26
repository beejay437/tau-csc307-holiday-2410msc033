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
| 2 | Smart Unit & CGPA Calculator | `app2_unit_converter/` | Not started |
| 3 | Personal Expense & Budget Tracker | `app3_expense_tracker/` | Not started |
| 4 | Offline Notes & Task Manager | `app4_notes_app/` | Not started |

## Project layout

```
tau-csc307-holiday-2410msc033/
├── README.md
├── app1_profile_card/
│   ├── assets/fonts/
│   ├── lib/
│   │   ├── data/
│   │   ├── models/
│   │   ├── screens/
│   │   ├── theme/
│   │   ├── widgets/
│   │   └── main.dart
│   ├── test/
│   └── screenshots/
├── app2_unit_converter/
├── app3_expense_tracker/
└── app4_notes_app/
```

## How to run an app

```
cd app1_profile_card
flutter pub get
flutter run -d chrome
```

Replace `app1_profile_card` with the folder of the app you want to run.

## Screenshots

### App 1: Student Digital ID & Profile Card

| Light mode | Dark mode |
| --- | --- |
| ![Light mode](app1_profile_card/screenshots/light.png) | ![Dark mode](app1_profile_card/screenshots/dark.png) |

Phone-width layout:

![Mobile layout](app1_profile_card/screenshots/mobile.png)

Features: responsive layout (badge beside details on wide screens, stacked on phones), working Light/Dark toggle, tap-to-copy contacts, fonts bundled in `assets/fonts` (Barlow, Barlow Condensed and DM Mono, all under the SIL Open Font License).