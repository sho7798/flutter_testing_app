# testing_app

A simple Flutter counter application demonstrating the BLoC pattern using `flutter_bloc`.

## Overview

This app shows a counter screen with three buttons:

- `Increment`: increases the counter value by 1
- `Decrement`: decreases the counter value by 1
- `Reset`: resets the counter value to 0

The counter state is managed by `CounterBloc` in `lib/counter_bloc/counter_bloc.dart`.

## Features

- Counter state managed with the BLoC pattern
- Stateless UI in `lib/main.dart`
- Unit tests for bloc behavior
- Integration test for the full app flow

## Getting Started

### Prerequisites

- Flutter SDK installed: https://docs.flutter.dev/get-started/install
- A supported device or emulator configured

### Install dependencies

install Flutter Enhancement plugin on Android Studio

```bash
flutter pub get
```

### Run the app

```bash
flutter run
```

### Run widget & unit tests

```bash
brew install lcov
genhtml --version

dart pub global activate coverage
flutter test
flutter test –coverage
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

### Run integration tests

```bash
flutter test integration_test/counter_integration_test.dart
flutter drive --driver=integration_test/driver.dart --target=integration_test/integration_test.dart
```

## Project Structure

- `lib/main.dart`: app entry point and UI
- `lib/counter_bloc/counter_bloc.dart`: BLoC implementation for counter events and state
- `test/counter_bloc/counter_bloc_test.dart`: bloc unit tests
- `integration_test/counter_integration_test.dart`: full app integration test
- `pubspec.yaml`: project dependencies and metadata

## Notes

This project is configured as a private Flutter package and is not intended for publication to pub.dev.
