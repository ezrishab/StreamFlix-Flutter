# StreamFlix — Flutter Streaming App

StreamFlix is a Flutter streaming-app interface built to practise modern mobile UI development, reusable widgets, state management and screen navigation. It is a frontend-focused project: the UI is built, and backend integration is in progress as part of my backend learning journey.

## Features

- Home feed with featured content and horizontally scrollable content rows
- Movie / show detail screens and person detail screen
- Search, My List, Downloads, Notifications and Coming Soon screens
- Video player and trailer player screens
- Profile selection and auth screens
- Responsive layout with cached network images and shimmer loading placeholders

## Tech Stack

| Area | Tools |
|---|---|
| Framework | Flutter, Dart |
| State management | Riverpod (`flutter_riverpod`, code generation with `riverpod_annotation`) |
| Networking | Dio, http |
| Media | `video_player`, `youtube_player_flutter`, `cached_network_image` |
| UI | `carousel_slider`, `card_swiper`, `flutter_animate`, `shimmer`, `responsive_framework` |
| Utilities | `intl`, `share_plus`, `url_launcher`, `flutter_local_notifications` |

## Project Structure

```text
lib/
├── main.dart        # App entry point
├── constants/       # Shared constants
├── data/            # Local / sample data sources
├── models/          # Data models
├── navigation/      # Routing and navigation setup
├── providers/       # Riverpod providers (state management)
├── screens/         # Home, search, detail, player, profiles, downloads, etc.
├── services/        # Service layer
└── widgets/         # Reusable UI widgets
```

## Getting Started

Prerequisites: Flutter SDK (Dart SDK `^3.12.2`, as specified in `pubspec.yaml`) and an Android/iOS emulator or a physical device.

```bash
git clone https://github.com/ezrishab/StreamFlix-Flutter.git
cd StreamFlix-Flutter
flutter pub get
flutter run
```

## Project Status

- ✅ Frontend UI: home feed, content rows, detail, search and player screens
- 🔄 In progress: backend integration and real content data, as part of learning backend development
- 📌 Next steps: connect a backend API, add user accounts, and polish loading/error states

## What I Practised

- Building a multi-screen Flutter app with reusable widgets
- Managing app state with Riverpod
- Handling network images, caching and loading placeholders
- Structuring a Flutter codebase into models, providers, services, screens and widgets

## Author

**Rishab Kumar** — Final-year BCA student, CIMAGE Professional College, Patna (2024–2027). Open to Software Developer / Flutter Developer internships.

- GitHub: https://github.com/ezrishab
- LinkedIn: https://www.linkedin.com/in/ezrishab/
