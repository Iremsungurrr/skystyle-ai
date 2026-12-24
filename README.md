# SkyStyle AI

**A Flutter app that answers "What should I wear today?"** SkyStyle AI combines the local weather, your own wardrobe and your style preferences to suggest an outfit.

## Features

- **AI outfit suggestions:** sends the weather, wardrobe and style profile to the Gemini API and returns an outfit with an explanation and match scores. If the API is unavailable, a rule-based recommendation is used instead.
- **Weather by location:** current conditions from OpenWeatherMap.
- **Digital wardrobe:** add, edit and filter clothing items, or import a product from a store link.
- **Explore feed:** share outfits, like and save posts, and follow other users.
- **Shopping links:** open the original product page of an imported item.
- **Profile and outfit history:** sign-in, style preferences and past outfits.

## Tech stack

| Area | Tools |
|---|---|
| App | Flutter, Dart |
| State management | Riverpod |
| Navigation | go_router |
| Backend | Supabase (authentication, database, storage) |
| AI | Google Gemini API |
| Weather | OpenWeatherMap API |

## Architecture

The code follows a feature-first Clean Architecture structure:

```
lib/
  core/       configuration, routing, theme, shared services and widgets
  features/   auth, home, outfit, profile, social, wardrobe
              (data / domain / presentation layers where needed)
  shared/     shared models
```

## Getting started

1. Install [Flutter](https://docs.flutter.dev/get-started/install) 3.22 or later.
2. Copy `.env.example` to `.env` and add your own keys. `.env` is ignored by Git and must never be committed.
3. Create a Supabase project. SQL for the outfit and social tables is in `supabase/migrations`.
4. Run the app:

```bash
flutter pub get
flutter run
```

## Author

İrem Sungur, Computer Engineering student at Mudanya University
