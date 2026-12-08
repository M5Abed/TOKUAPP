# Toku App

Learn Japanese the easy, fast and fun way — a Flutter app with audio, pictures and phrases.

## What it teaches

- **Numbers** — learn Japanese numbers with audio
- **Colors** — learn Japanese colors with audio
- **Family Members** — learn family words with audio
- **Phrases** — common Japanese phrases with audio

Tap a card on the home page to open a category, tap an item to hear it pronounced.

## Tech

- Flutter, Dart ^3.6
- `audioplayers` for pronunciation audio
- Custom fonts and asset images/icons in `assets/`

## Run

```bash
flutter pub get
flutter run
```

## Project structure

- `lib/main.dart` — app entry, `TokuApp`
- `lib/screens/home_page.dart` — home, category list
- `lib/screens/numbers_page.dart` — numbers
- `lib/screens/colors_page.dart` — colors
- `lib/screens/members_page.dart` — family members
- `lib/screens/phrases_page.dart` — phrases
- `lib/components/` — shared category / list item widgets
- `lib/models/` — data models
- `assets/` — icons and audio

## Author

Mohamed Abed ([@M5Abed](https://github.com/M5Abed))
