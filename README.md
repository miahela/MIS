# MIS: Flutter lab exercises

Lab work from a university course on mobile development. Each folder is a separate small Flutter app, and labs 3 to 5 build the same idea up step by step, from a plain exam list to an exam planner with notifications and a map.

This is student coursework, kept here to show how I learned Flutter. It isn't a finished product.

<!-- Add docs/screenshot.png and link it here: ![Exam planner](docs/screenshot.png) -->

## What's inside

The apps are in `Labaratoriski vezbi`, which is Macedonian for "lab exercises".

| Folder | App | What it practices |
| --- | --- | --- |
| `Lab2` | Outfit quiz that goes through a few questions | Widgets, state, callbacks |
| `lab3` | Exam list where you add an exam and tap it to delete it | Lists, forms, dialogs, navigation |
| `lab4` | Exam planner with register and login, date and time pickers and a filter by date | Local notifications, per-user data |
| `lab5` | Lab 4 plus a location for each exam, a map with markers and a directions button | Maps, geocoding, opening Google Maps |

## Stack

- Flutter 2 and Dart 2, from before null safety
- `flutter_local_notifications` and `timezone` for notifications
- `flutter_map` with OpenStreetMap tiles, `geocoder` and `url_launcher` in lab 5

## Run a lab

You need a Flutter 2 SDK. Flutter 2.5 (Dart 2.14) is the closest match to the lock files. Start an Android emulator or plug in a phone, then:

```powershell
cd "Labaratoriski vezbi\lab4"
flutter pub get
flutter run
```

### Google Maps key for lab 5

Picking a location on the map calls Google's geocoding service, which needs your own API key. Pass it when you start the app:

```powershell
cd "Labaratoriski vezbi\lab5"
flutter pub get
flutter run --dart-define=GOOGLE_MAPS_API_KEY=YOUR_KEY
```

Restrict the key in Google Cloud and keep it out of commits. `google-maps.env.example` only shows the variable name, Flutter doesn't read it. The map itself uses OpenStreetMap, so the placeholder key in lab 5's `AndroidManifest.xml` can stay as it is.

## Tests

Lab 2 has a widget test. Run `flutter test` inside its folder. The other labs have no tests.

## Known limits

- These apps don't build on Flutter 3 with Dart 3 without a null safety migration and newer packages.
- Users, passwords and exams live in memory only, so everything is gone when the app closes. The login is a class exercise, not real security.
- Lab 5 depends on the `geocoder` package, which is no longer maintained.
