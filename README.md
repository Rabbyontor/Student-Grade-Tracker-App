# Student Grade Tracker

A Flutter application that allows students to add subjects, enter marks, view grades, and see a summary of their academic performance.

## Features

- Add subjects with marks
- Automatic grade calculation
- Form validation
- Swipe to delete subjects
- Summary page
- Live average calculation
- Overall grade
- Passing subject list
- Light/Dark Theme
- Provider State Management

## Grade Rules

| Marks | Grade |
|-------|-------|
| 80-100 | A |
| 65-79 | B |
| 50-64 | C |
| Below 50 | F |

## State Management

Provider

## Packages Used

- provider

## Run Project

```bash
flutter pub get
flutter run
```

## Folder Structure

```
lib/
│
├── models/
├── providers/
├── screens/
├── themes/
├── widgets/
└── main.dart
```

## Assignment Requirements Completed

- Subject class with private `_mark`
- Grade Getter
- Provider
- Form Validation
- BottomNavigationBar
- ListView.builder
- Dismissible
- Summary Screen
- Custom Theme
- `.where()` used
- No hardcoded colors