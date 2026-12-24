# TAU-CSC 307 Holiday Flutter Apps

Flutter coursework repository for CSC 307.

- **Name:** Iyanda Isaac Akorede
- **Matric Number:** 24/10MSS066
- **Department:** Software Engineering (300 Level)
- **University:** Thomas Adewumi University
- **Flutter Version:** 3.47.9 (Dart 3.13.7)

## Directory layout

```text
tau-csc307-holiday-24-10mss066/
├── README.md
├── app1_profile_card/       # Student Digital ID & Profile Card
└── app3_expense_tracker/    # Personal Expense & Budget Tracker
```

---

## App 1: Student Digital ID & Profile Card (`app1_profile_card`)

A responsive digital campus ID built with a cool slate and cobalt palette using bundled DM Sans and Fira Code fonts.

- Horizontal ID header card with `CircleAvatar` monogram, full name, matric number badge, department, and level.
- Bio card and grouped Material `ListTile` contact list (`Email`, `Phone`, `GitHub`) with tap-to-copy `SnackBar` feedback.
- Light/Dark mode `Switch` in the top `AppBar`.
- Student record is centralized in `app1_profile_card/lib/models/student_profile.dart`.

| Light mode | Dark mode |
| :---: | :---: |
| ![Isaac App 1 Light](app1_profile_card/screenshots/light_mode.png) | ![Isaac App 1 Dark](app1_profile_card/screenshots/dark_mode.png) |

```bash
cd app1_profile_card
flutter pub get
flutter test
flutter run
```

---

## App 3: Personal Expense & Budget Tracker (`app3_expense_tracker`)

A multi-screen holiday spending tracker formatted in Naira (`₦`).

- **Home screen:** Live remaining balance, total income, and total expenses summary card, type filter chips (`All`, `Income`, `Expense`), category filter chips (`Food`, `Transport`, `Data`, `Books`, `Allowance`, `Other`), and a `ListView.builder` transaction feed.
- **Add Transaction screen:** Separate route opened via `Navigator.push` with Income/Expense selector, validated title and positive amount fields, category dropdown, and date selection via `showDatePicker`.
- **Swipe-to-delete:** `Dismissible` rows remove entries with a 4-second Undo `SnackBar` that restores the deleted transaction.

| Home summary and list | Add transaction screen |
| :---: | :---: |
| ![Isaac App 3 Home](app3_expense_tracker/screenshots/budget_home.png) | ![Isaac App 3 Add](app3_expense_tracker/screenshots/add_transaction.png) |

```bash
cd app3_expense_tracker
flutter pub get
flutter test
flutter run
```
