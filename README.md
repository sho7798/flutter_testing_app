# testing_app

A Flutter weather application that lets users search for cities and view current weather conditions, built with the BLoC pattern using `flutter_bloc`.

## Overview

The app has two main screens:

- **City Search** (`CitySearchPage`): search for a city by name using the [Open-Meteo geocoding API](https://geocoding-api.open-meteo.com)
- **Weather Detail** (`WeatherDetailPage`): displays the current weather for the selected city using the [Open-Meteo forecast API](https://api.open-meteo.com)

## Features

- Feature-first folder structure under `lib/features/`
- State management with BLoC (`CitySearchBloc`) and Cubit (`WeatherDetailCubit`)
- Dependency injection with `get_it` (see `lib/features/locator/locator.dart`)
- Networking with `dio` and `retrofit`
- Code generation with `json_serializable` and `retrofit_generator` (run `dart run build_runner build --delete-conflicting-outputs` after changing models/services)
- Unit tests for blocs/cubits, models, and API services
- Widget test and integration test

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
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

### Run integration tests

```bash
flutter test integration_test/counter_integration_test.dart
flutter drive --driver=integration_test/driver.dart --target=integration_test/integration_test.dart
```

## Project Structure

- `lib/main.dart`: app entry point, service locator setup, and app providers
- `lib/common/url_const.dart`: API base URLs and endpoint constants
- `lib/features/locator/locator.dart`: `get_it` service locator registration
- `lib/features/search/`: city search feature (bloc, data, ui)
- `lib/features/weather_detail/`: weather detail feature (cubit, data, ui)
- `test/`: unit tests for blocs, models, and services
- `integration_test/`: app integration tests
- `pubspec.yaml`: project dependencies and metadata

## Notes

This project is configured as a private Flutter package and is not intended for publication to pub.dev.
