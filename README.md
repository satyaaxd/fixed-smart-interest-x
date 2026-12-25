# Fixed Smart Interest X

A Flutter app for tracking contacts, loans, interest and payments. It stores records locally with SQLite and includes transaction, payment and analytics screens.

## Run locally

Install Flutter with Android support. This snapshot contains the Dart source and package manifest. Generate the missing Android runner in a development checkout, then start an emulator or connect a device.

```sh
flutter create --platforms=android .
flutter pub get
flutter run
```

The SQLite implementation uses `sqflite`. The repository has no web database adapter.
