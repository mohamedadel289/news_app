# News App

A modern news reader application built with Flutter, MVVM architecture, and REST APIs.

## Screenshots

| Splash | Categories | News Feed | Article Preview | Drawer |
| :---: | :---: | :---: | :---: | :---: |
| <img src="screenshots/splash.png" width="170" /> | <img src="screenshots/categories.png" width="170" /> | <img src="screenshots/news_feed.png" width="170" /> | <img src="screenshots/article_preview.png" width="170" /> | <img src="screenshots/drawer.png" width="170" /> |

## Features

- Browse curated news categories (`General`, `Business`, `Sports`, `Technology`, `Health`, `Science`, `Entertainment`)
- Filter headlines dynamically across scrollable news-source tabs
- Real-time article search using Flutter's `SearchDelegate`
- Article preview modal sheet with full in-app article view via `WebView` and external browser launch
- Dedicated loading and error handling states with relative timestamps (`timeago`)
- Dark theme UI with native Android 12+ splash screen and branding

## Architecture & Built With

- **Framework & Language:** Flutter, Dart
- **Architecture:** MVVM + Repository & Data-Source Pattern + Service Locator
- **State Management:** Provider (`ChangeNotifier` & `Consumer`)
- **Networking & Web:** REST APIs (`http`), JSON serialization, `webview_flutter`, `url_launcher`
- **UI & Assets:** Custom Dark Theme, `flutter_svg`, `flutter_native_splash`, `timeago`

## Project Structure

- `lib/categories/` — Category models and category selection UI
- `lib/sources/` — News sources data sources, repository, view model, and source tab widgets
- `lib/news/` — Articles data sources, repository, view model, feed list, preview sheet, and in-app WebView
- `lib/search/` — Article search data source, view model, and search delegate UI
- `lib/home/` — Home scaffold and navigation drawer
- `lib/shared/` — Service locator, theme configuration, API constants, and reusable state indicators

## Run Locally

```bash
flutter pub get
flutter run
```
