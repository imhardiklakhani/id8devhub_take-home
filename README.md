
# Field Visits

An offline-first Flutter application for field agents to log shop visits, manage daily visits, and synchronize data when internet connectivity is available.

## Features

- View today's visits with sync status.
- Log a new visit with shop name, outcome and note.
- Save visits locally without internet.
- Automatic synchronization when connectivity is restored.
- Manual sync and retry failed visits.
- Daily visit summary.

## Technology Stack

- Flutter & Dart
- State Management: BLoC (Cubit)
- Architecture: MVVM + Clean Architecture
- Local Database: Sqflite (SQLite)
- Networking: Dio
- Dependency Injection: GetIt
- Connectivity: Connectivity Plus
- Serialization: JSON Serializable
- Testing: Flutter Test

## Scenarios Handled

- Logging visits without internet connectivity.
- Data persistence after app restart or force-stop.
- Automatic sync on internet reconnection.
- Pending, Synced and Failed sync states.
- API failures and request timeouts.
- Internet disconnection during synchronization.
- Retry failed sync requests.
- Prevention of concurrent sync operations.
- Synchronization of previous days' unsent visits.
- Form validation and database error handling.

## API Integration

- Method: POST
- Endpoint: https://jsonplaceholder.typicode.com/posts

JSONPlaceholder is a mock API used to demonstrate synchronization. It does not permanently store submitted data. Use fictional visit data only.

## Screenshots

| No Visits | Log New Visit |
| :---: | :---: |
| ![No Visits](docs/screenshots/no_visits.png) | ![Log New Visit](docs/screenshots/log_visit.png) |

| Pending Visit | Failed Visit |
| :---: | :---: |
| ![Pending Visit](docs/screenshots/pending_visit.png) | ![Failed Visit](docs/screenshots/failed_visit.png) |

## Demo Video

[Watch App Demo](docs/video/app_demo.mp4)

## Download APK

[Download Android APK](docs/apk/field_visits.apk)

## Run Locally

Tested with Flutter 3.47.3 and Dart 3.13.3.

```bash
flutter pub get
flutter run
```

## Run Tests

```bash
flutter test
```

## Future Improvements

- Integration with a real backend.
- Background synchronization with exponential backoff.
- Server-side idempotency to prevent duplicate records.
- Shop photo attachment support.
- Additional automated test coverage.
