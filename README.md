# NovaFlix

**A Netflix-style streaming app prototype in Flutter, with a cinematic browse screen, movie detail pages and tab navigation.**

NovaFlix recreates the core experience of a streaming service: a sign-in flow, a hero banner for the featured title, horizontal rows of posters by category, and a detail page with the information you need to decide what to watch.

> **Status:** UI prototype. Movies are demo data with coloured poster placeholders, and there is no backend or video playback.

---

## Why this app exists

Streaming apps are one of the best practice grounds for mobile UI because they combine so many common patterns in one product: authentication, scrolling feeds, nested horizontal lists, detail pages, bottom navigation and consistent branding.

NovaFlix was built to practise exactly those patterns, especially two routing techniques that real apps rely on: simple **named routes** for screens with no inputs, and **`onGenerateRoute`** for screens that need a typed argument (the movie detail page).

## What it could be used for

- The front end of a video-on-demand or short-film platform
- A template for any "catalogue" app: music, podcasts, courses, e-books
- A portfolio piece showing polished dark-theme UI and structured navigation

## Features

- **Splash screen** that moves to sign-in after 3 seconds
- **Sign in and register** forms with validation (valid email, password of at least 6 characters, matching passwords) plus a "Use a Sign-In Code" option and a forgot-password link
- **Browse home** with a featured hero banner, Play and My List actions, and poster rails: *Trending Now* and *Popular on NovaFlix*
- **Movie detail page** with title, match percentage, maturity rating, duration, description, cast, and Play, Download, My List and Rate actions
- **Bottom navigation** with Home, Search, Coming Soon, Downloads and Profile tabs (only Home is built; the others are placeholders)
- **Sign out** from the home screen
- **Dark, cinematic theme** applied app-wide

## How it works

- Simple screens (`/`, `/login`, `/register`, `/browse`) are registered in a route table
- The detail screen is created in `onGenerateRoute`, which receives a `Movie` object as an argument and **type-checks** it before building the page
- Movie data lives in typed models (`Movie`, `Category`), so adding a title means adding data, not UI code

## Project structure

```
lib/
  main.dart      Theme, route table and onGenerateRoute
  splash.dart    Timed splash screen
  login.dart     Sign-in form
  register.dart  Registration form
  browse.dart    Home tab, poster rails, bottom navigation
  movie.dart     Movie and Category models plus sample catalogue
  detail.dart    Movie detail page
```

## Tech stack

- Flutter and Dart (version constraint is in `pubspec.yaml`)
- Material widgets, no third-party packages

## Getting started

**Prerequisites:** the [Flutter SDK](https://docs.flutter.dev/get-started/install) and an emulator, device or Chrome.

```bash
git clone https://github.com/AnnieWK/novaflix.git
cd novaflix
flutter pub get
flutter run
```

## Roadmap / ideas

- Real posters and trailers loaded from an API
- Working Search, My List and Downloads tabs
- Video playback
- User profiles and watch history
- Recommendations based on what you watch

## What this project demonstrates

- Typed route arguments with `onGenerateRoute`
- Horizontally scrolling lists inside a vertically scrolling page
- Model classes (`Movie`, `Category`) driving the UI
- `BottomNavigationBar` with multiple tabs
- Consistent dark theming and form validation
