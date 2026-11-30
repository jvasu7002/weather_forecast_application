# WeatherNow — Flutter Weather Forecast App

A complete, production-quality **Android weather forecast application** built with
**Flutter** and **Dart** for an Auspify Technologies internship (Task 3 — Medium).

WeatherNow fetches **real-time weather data** from the public **Open-Meteo** APIs
based on a city name entered by the user. It shows the current conditions, a
detailed metrics panel, and a **five-day forecast**, all in a clean, modern
**Material 3** interface with a dynamic, weather-driven background and light /
dark themes.

- **Developer:** Vasu Jain
- **Framework:** Flutter
- **Language:** Dart
- **Platform:** Android
- **API:** Open-Meteo (Geocoding + Forecast)
- **Architecture:** Clean, modular, layered Flutter code

---

## Features

### 1. Weather dashboard
- Selected city and country.
- Current temperature in Celsius.
- Weather condition with a dynamically chosen icon (day/night aware).
- "Feels like" (apparent) temperature.
- Current date and local time.
- **Dynamic weather background** — the hero gradient changes with the condition
  and the time of day.

### 2. City search
- Search weather by city name.
- Lists matching cities with their country.
- Pick the correct city from the results.
- Handles empty searches and unknown cities with friendly messages.
- Search icon and a clear button.

### 3. Weather details
Temperature, condition, humidity, wind speed, feels-like temperature,
precipitation, and sunrise / sunset.

### 4. Five-day forecast
- Upcoming five days with minimum and maximum temperatures.
- Weather icons and readable conditions per day.

### 5. Weather code mapping
A dedicated utility (`lib/utils/weather_code.dart`) maps every Open-Meteo WMO
`weather_code` to a readable description and a suitable Material icon, e.g.:

| Code(s) | Description      |
| ------- | ---------------- |
| 0       | Clear sky        |
| 1, 2, 3 | Mainly clear / Partly cloudy / Overcast |
| 45, 48  | Fog              |
| 51–67   | Drizzle and rain |
| 71–77   | Snow             |
| 80–82   | Rain showers     |
| 95–99   | Thunderstorm     |

### 6. Loading and error handling
- Loading indicator while data is being fetched.
- Handles no internet connection, API timeout, invalid city names, empty API
  responses and malformed JSON.
- A **Retry** button on errors.
- User-friendly messages — the app never crashes because of missing or
  malformed fields (all model parsing is defensive).

### 7. UI design
- Material 3 design.
- Clean, modern dashboard with weather cards, rounded corners and subtle shadows.
- Blue / navy / sky-inspired colour palette.
- Responsive layout.
- Light and dark themes (toggle in the app bar; defaults to system).

---

## APIs used

No API key is required.

### A. Geocoding API — city search

```
https://geocoding-api.open-meteo.com/v1/search?name=CITY&count=5&language=en&format=json
```

Returns city name, country, latitude and longitude (and more). `CITY` is
URL-encoded dynamically.

### B. Forecast API — current weather

```
https://api.open-meteo.com/v1/forecast?latitude=LATITUDE&longitude=LONGITUDE
  &current=temperature_2m,relative_humidity_2m,apparent_temperature,is_day,
  precipitation,weather_code,wind_speed_10m
  &daily=weather_code,temperature_2m_max,temperature_2m_min,sunrise,sunset
  &forecast_days=5&timezone=auto
```

`LATITUDE` and `LONGITUDE` come from the selected geocoding result. The
`forecast_days=5` parameter limits the daily block to the five-day forecast.

---

## Project structure

```
weather_forecast_application/
├── lib/
│   ├── main.dart                      # App entry point
│   ├── app.dart                       # MaterialApp, theme mode handling
│   ├── core/
│   │   ├── constants/
│   │   │   └── api_constants.dart     # API endpoints & parameters
│   │   ├── network/
│   │   │   ├── api_client.dart        # HTTP client + timeout/error handling
│   │   │   └── api_exception.dart     # Typed API exception
│   │   └── theme/
│   │       ├── app_colors.dart        # Colour palette
│   │       └── app_theme.dart         # Light & dark themes
│   ├── models/                        # JSON model classes (null-safe)
│   │   ├── city.dart
│   │   ├── current_weather.dart
│   │   ├── daily_weather.dart
│   │   └── weather_forecast.dart
│   ├── services/                      # API services
│   │   ├── geocoding_service.dart
│   │   └── weather_service.dart
│   ├── screens/
│   │   └── weather_screen.dart       # Main screen & state orchestration
│   ├── widgets/                       # Reusable UI widgets
│   │   ├── city_search_bar.dart
│   │   ├── city_results_list.dart
│   │   ├── weather_dashboard.dart
│   │   ├── weather_detail_card.dart
│   │   ├── weather_details.dart
│   │   ├── forecast_card.dart
│   │   ├── forecast_list.dart
│   │   ├── weather_icon.dart
│   │   ├── loading_state.dart
│   │   └── error_state.dart
│   └── utils/
│       ├── weather_code.dart          # WMO code → description + icon
│       ├── weather_background.dart    # Dynamic hero gradients
│       └── date_format.dart           # Date/time formatting
├── android/                           # Android platform project
├── test/                              # Unit tests
│   ├── weather_code_test.dart
│   ├── models_test.dart
│   └── date_format_test.dart
├── pubspec.yaml
├── analysis_options.yaml
└── README.md
```

---

## Getting started

### Prerequisites
- Flutter SDK (stable, Dart 3.x)
- Android Studio / Android SDK with an Android device or emulator
- No API keys needed

### Install dependencies

```bash
flutter pub get
```

### Run the app

```bash
flutter run
```

Or build a release APK:

```bash
flutter build apk --release
```

The app opens on a default city and you can search for any city from there.

### Static analysis & tests

```bash
flutter analyze
flutter test
```

---

## Dependencies

The dependency set is intentionally minimal:

| Dependency          | Purpose                          |
| ------------------- | -------------------------------- |
| `http`              | REST API requests                |
| `cupertino_icons`   | Supplementary icon font          |
| `flutter_test`      | Unit testing (dev)               |
| `flutter_lints`     | Static analysis rules (dev)      |

No state-management library, no database, no Firebase.

---

## Architecture notes

- **Separation of concerns:** models hold parsed data only, services perform
  network calls, widgets render UI, and the screen orchestrates state.
- **Null safety:** every model uses defensive `fromJson` parsing so a missing
  or unexpected field falls back to a default instead of throwing.
- **Error handling:** `ApiClient` centralises timeout and network error
  translation into typed `ApiException`s with user-friendly messages; the screen
  renders a retryable error view.
- **No hardcoded weather data:** all displayed data comes from live API calls.
