# StreamFlix — Flutter Streaming App

StreamFlix is a Flutter streaming-app interface built to practise modern mobile UI development, reusable widgets, state management and screen navigation. It is a frontend-focused project: the UI is built, and backend integration is in progress as part of my backend learning journey.

By **Rishab Kumar (ezrishab)** — Final-Year BCA student, CIMAGE Professional College, Patna (2024–2027). Skills in progress: Flutter, Dart, Java, React and Python.

## Features
- Home feed with featured content and horizontally scrollable content rows
- Movie / show detail screens and person detail screen
- Search, My List, Downloads, Notifications and Coming Soon screens
- Video player and trailer player screens
- Profile selection and auth screens (login, signup, forgot password)
- Responsive layout with cached network images and shimmer loading placeholders

## Screens and feature detail

| Screen | What it does |
|---|---|
| Home feed | Featured banner with horizontally scrollable content rows (trending, top picks and categories) |
| Movie / show detail | Poster, overview, cast entry points and actions such as play, My List and share |
| Person detail | Actor / creator profile with related titles |
| Search | Search entry screen for finding movies and shows by title |
| My List | Saved titles screen for content the user wants to watch later |
| Downloads | Downloads screen layout for offline-watch content |
| Notifications | Updates and alerts screen |
| Coming Soon | Upcoming releases screen with reminder-style layout |
| Video / trailer player | Playback screens built with `video_player` and `youtube_player_flutter` |
| Profiles | Profile selection screen before entering the home feed |
| Auth | Login, signup and forgot-password screens (UI only; backend accounts are in progress) |

### UI details worth noticing
- Dark streaming theme with reusable content-row and poster-card widgets
- Cached network images so posters do not reload on every scroll
- Shimmer placeholders while content rows are loading
- Carousel / swiper banners with smooth Flutter animations
- Responsive layout that adapts across phone sizes

## Screenshots

Screenshots will be added here from a real device run (`flutter run`) so they show the actual app, not mockups. Until then, run the app locally using the steps below to see every screen.

| Home feed | Detail screen | Search |
|---|---|---|
| Coming soon | Coming soon | Coming soon |

## Tech stack
| Area | Tools |
|---|---|
| Framework | Flutter, Dart |
| State management | Riverpod (`flutter_riverpod`, code generation with `riverpod_annotation`) |
| Networking | Dio, http |
| Media | `video_player`, `youtube_player_flutter`, `cached_network_image` |
| UI | `carousel_slider`, `card_swiper`, `flutter_animate`, `shimmer`, `responsive_framework` |
| Utilities | `intl`, `share_plus`, `url_launcher`, `flutter_local_notifications` |

## What I learned building this
- Structuring a Flutter app into screens, widgets, providers, models and services so features stay easy to find and change
- Managing shared UI state with Riverpod providers instead of passing data through every widget
- Building responsive layouts that adapt across phone sizes, with cached images and shimmer placeholders while content loads
- Wiring navigation between feed, detail, search, profile and player screens
- Integrating video and trailer playback screens, and handling loading and empty states honestly

## How to run
Prerequisites: Flutter SDK (Dart SDK `^3.12.2`, as specified in `pubspec.yaml`) and an Android/iOS emulator or a physical device.

```bash
git clone https://github.com/ezrishab/StreamFlix-Flutter.git
cd StreamFlix-Flutter
flutter pub get
flutter run
```

## Project structure
```
lib/
  main.dart        App entry point
  constants/       Shared constants (colors, theme, text styles)
  data/            Local / sample data sources
  models/          Data models
  navigation/      Routing and navigation setup
  providers/       Riverpod providers (state management)
  screens/         Home, search, detail, player, profiles, downloads, auth
  services/        Service layer
  widgets/         Reusable UI widgets
```

## Project status
- Frontend UI: home feed, content rows, detail, search and player screens — done
- Backend integration and real content data — in progress, as part of learning backend development

## Future scope
- Connect a backend API for real content data
- User accounts with saved My List sync
- Polish loading and error states on every screen

## Author

**Rishab Kumar (ezrishab)** — Final-Year BCA student, CIMAGE Professional College, Patna (2024–2027). Open to internships and entry-level IT roles. Flutter, Java, React and Python learner from Patna, Bihar.

- GitHub: https://github.com/ezrishab
- LinkedIn: https://www.linkedin.com/in/ezrishab/
- Instagram: https://www.instagram.com/ezrishab/
- Portfolio: https://ezrishab.github.io/
- Google Developer: https://g.dev/ezrishab
