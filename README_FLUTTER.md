# FlixBox Flutter

A faithful Flutter port of the FlixBox OTT interface.

## Run

```sh
flutter pub get
flutter run
```

## Architecture

- `provider` for app state
- Repository interface for catalog API access
- Platform, catalog, and UI layers separated for SOLID maintainability
