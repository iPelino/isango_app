# Isango App

Isango is a Flutter application for campus event discovery and submission at UR. The app features user authentication, event browsing, saving, and submission capabilities with a Material 3 design system.

## Features

- User authentication (login/signup with university email validation)
- Event discovery with category filtering
- Event calendar and reminders
- Save/bookmark events
- Submit new events
- User profile with role information
- Settings management

## Project Structure

```
lib/
  app.dart - Main app configuration
  main.dart - Entry point
  core/
    constants/ - Routes and configuration
    theme/ - Colors, spacing, typography, border radius
  screens/ - All screen implementations
  widgets/ - Reusable components (bottom navigation)
```

## Getting Started

1. Run `flutter doctor` to verify Flutter installation
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the app

## Build Information

- Minimum Flutter version: Check pubspec.yaml
- Supported platforms: Android, iOS, Web
- Uses Material 3 design system
