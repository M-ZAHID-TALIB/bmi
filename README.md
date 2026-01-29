# BMI Calculator (Flutter)

A simple, cross-platform Body Mass Index (BMI) calculator built with Flutter.

## Overview

This app lets users enter height and weight to calculate their BMI and view a
short interpretation of the result. The project includes a small, focused UI
with a home screen for input and a results screen for displaying the BMI.

## Key Features

- Calculate BMI from height and weight
- Simple, responsive UI
- Separate screens for input and results (`lib/screens/home_screen.dart`, `lib/screens/result_screen.dart`)
- Clean BMI calculation logic in `lib/utils/bmi_calculator.dart`

## Project Structure (important files)

- `lib/main.dart` — App entry point
- `lib/screens/splash_screen.dart` — Optional splash screen shown at startup
- `lib/screens/home_screen.dart` — Input UI for height & weight
- `lib/screens/result_screen.dart` — Shows BMI value and interpretation
- `lib/utils/bmi_calculator.dart` — BMI calculation logic and helper functions

## Setup & Run

Prerequisites: Flutter SDK installed and a target device or emulator available.

1. Install dependencies:

```
flutter pub get
```

2. Run the app on a connected device or emulator:

```
flutter run
```

To run on a specific device use `flutter run -d <device-id>`.

## Development Notes

- The BMI logic is intentionally small and testable in `lib/utils/bmi_calculator.dart`.
- UI code lives in `lib/screens/` and is easy to extend with themes or additional
  input validation.

## Contribution

Contributions, bug reports, and feature requests are welcome. Open an issue
or submit a pull request with a clear description of the change.

## License

Add your preferred license here (for example, MIT). If this is a personal or
learning project you can keep it simple or omit a formal license.

## Project Details

**Architecture & Data Flow:**

- The app is a small Flutter application with a straightforward widget tree.
- Entry point: `lib/main.dart` which sets up routes and the app theme.
- UI screens live in `lib/screens/`. The primary flow is:
  - `home_screen.dart` — collect user inputs (height and weight).
  - `result_screen.dart` — display the computed BMI and a short interpretation.
- Business logic is separated into `lib/utils/bmi_calculator.dart`. The UI
  widgets call a small API in that file (e.g., `calculateBMI(height, weight)`)
  which returns a numeric BMI and a category string.

**BMI Calculation (formula & units):**

- BMI is computed as: $\text{BMI} = \dfrac{weight\ (kg)}{height\ (m)^2}$.
- The app expects height in meters and weight in kilograms. If inputs are
  collected in other units (cm, lbs), convert them before calling the
  calculation helper.
- Example: 70 kg and 1.75 m → BMI = 70 / (1.75^2) ≈ 22.86 (Normal weight).

**Interpretation categories (common ranges):**

- Underweight: BMI < 18.5
- Normal weight: 18.5 ≤ BMI < 25
- Overweight: 25 ≤ BMI < 30
- Obesity: BMI ≥ 30

**UI Walkthrough & UX notes:**

- `home_screen.dart` contains simple inputs (text fields or sliders) for height
  and weight and a button to calculate. Validate user input (non-empty,
  positive numbers) before navigation.
- `result_screen.dart` displays the BMI to 1-2 decimal places and an
  interpretation message. Consider adding contextual tips or a color-coding
  (green/yellow/red) to make results clearer.

**Testing & Validation:**

- Unit tests: Add tests for `lib/utils/bmi_calculator.dart` to verify the
  calculation and category mapping for boundary values (18.5, 25, 30).
- Widget tests: Verify that entering known values on `home_screen.dart` leads
  to the expected `result_screen.dart` output.

**Extensibility & Suggestions:**

- Add unit-selection controls (metric/imperial) and perform conversions in a
  single helper so the UI remains simple.
- Persist user preferences (last used units) using `shared_preferences`.
- Support accessibility: larger touch targets, proper labels, and color-contrast
  checks for any color coding used.

**Where to edit:**

- UI: [lib/screens/home_screen.dart](lib/screens/home_screen.dart#L1)
- Results: [lib/screens/result_screen.dart](lib/screens/result_screen.dart#L1)
- Logic: [lib/utils/bmi_calculator.dart](lib/utils/bmi_calculator.dart#L1)

If you want, I can also:

- Add unit-conversion and metric/imperial toggle.
- Create basic unit and logic tests under `test/`.
- Commit these changes and run `flutter test` locally.
