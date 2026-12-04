# NexaHome

A Flutter smart-home dashboard prototype for monitoring rooms, connected devices, and home automations.

## Features

- Home overview with device status, quick controls, and recent activity
- Responsive room gallery with room-level device details
- Create, enable, pause, and delete automation routines
- Light and dark themes
- Adjustable text scale and reduced-motion accessibility setting
- Material 3 styling with reusable theme, spacing, radius, and section components
- Android and iOS Flutter project targets

## Requirements

- Flutter SDK compatible with Dart 3.13 or newer
- Android Studio or Xcode for device deployment

## Run locally

```bash
flutter pub get
flutter run
```

The current application uses local demo data to demonstrate the dashboard experience; it does not connect to physical smart-home devices.

## Project structure

- `lib/screens` — home, room, automation, and settings screens
- `lib/models` — room and automation domain models
- `lib/core/theme` — application colors and themes
- `lib/data` — demo data used by the prototype

## Author

Redwan Ibney Hasan
