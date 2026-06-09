# onboarding

A Flutter onboarding screen with a custom illustration and a Get Started button.

## Features

- Custom painted onboarding graphic
- Full-screen onboarding layout
- Material theming with seeded color palette
- Minimal single-screen user flow

## Getting Started

1. Open a terminal in the `onboarding` folder.
2. Run `flutter pub get` to install dependencies.
3. Start the app with `flutter run -d chrome` or `flutter run -d <device-id>`.

## Project Structure

- `lib/main.dart` — app entry point and onboarding screen implementation
- `lib/main.dart` contains `OnboardingApp`, `OnboardingScreen`, and `BoardArtistPainter`

## Notes

- The `Get Started` button currently has an empty `onPressed` callback.
- The onboarding screen is implemented using a custom painter to draw the board illustration.
