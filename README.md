# GameLife

Retro-inspired life tracker that turns daily habits, health, and nutrition into a game-like progression system. Track tasks, log stats, scan food, and watch your daily progress animate in a pixel UI.

## Highlights

- Habit tasks with targets, streak-style completion, and configurable icons/colors.
- Daily trackers (numeric, text, scale, image) with history and graphs.
- Nutrition logging with saved meals, ingredients, and barcode scanning.
- Lock screen widget that mirrors daily progress (iOS).
- Local-first data stored in SQLite via Drift.
- Riverpod state management and a cohesive retro theme.

## Screens

- Daily dashboard with progress pie, tasks, and trackers.
- Statistics view with combined or split graphs.
- Nutrition center with saved meals, ingredients, and barcode scanner.

## Tech Stack

- Flutter + Dart 3
- Riverpod for state management
- Drift (SQLite) for persistence
- fl_chart for graphs
- home_widget for iOS lock screen widget
- mobile_scanner + OpenFoodFacts for barcode lookups

## Getting Started

### Prerequisites

- Flutter SDK (3.2+)
- Xcode for iOS builds, Android Studio for Android builds

### Install

```bash
flutter pub get
```

If you change any Drift models or Riverpod annotations, regenerate code:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Run

```bash
flutter run
```

## Configuration Notes

- iOS home widget App Group is set in [lib/main.dart](lib/main.dart#L17). Update `group.altuHomeWidget` to your own App Group ID.
- Daily notifications are scheduled at 12:00 local time in [lib/src/core/services/notification_service.dart](lib/src/core/services/notification_service.dart).

## Project Structure

```
lib/
	src/
		core/            // app-wide services, widgets, utilities
		features/
			tasks/         // habit tasks + daily progress
			stats/         // tracker graphs + entry management
			nutrition/     // food logging + recipes + barcode scanner
			settings/      // user preferences
```

## Tests

```bash
flutter test
```

## Roadmap Ideas

- Sync/backup
- Android widget parity
- More chart types and insights
