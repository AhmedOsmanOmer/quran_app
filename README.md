# القرآن الكريم — The Noble Quran App

A beautifully designed Flutter app for reading the complete Holy Quran. Clean architecture, smooth animations, and a calm reading experience.

---

## Screenshots

<p align="center">
  <img src="img.png" width="30%" alt="Splash & Onboarding" />
  &nbsp;&nbsp;
  <img src="img2.png" width="30%" alt="Surah List" />
  &nbsp;&nbsp;
  <img src="img3.png" width="30%" alt="Quran Reader" />
</p>

---

## Features

- **114 Surahs** — Complete Quran with all 6,236 verses
- **Beautiful reader** — AmiriQuran font with adjustable font size
- **Live search** — Find any surah by English name, Arabic name, or number
- **Bismillah** — Displayed at the top of every surah (except At-Tawbah)
- **Meccan / Medinan** badges on every surah
- **Smooth animations** — Fade & slide transitions throughout
- **Scroll-to-top** button while reading long surahs

---

## Tech Stack

| Layer | Choice |
|-------|--------|
| Framework | Flutter (Dart 3) |
| State management | Provider |
| Fonts | Amiri, AmiriQuran, Lateef |
| Data | Bundled `quran.json` (114 chapters, 6,236 verses) |
| Platforms | Android · iOS · Web · Windows · macOS · Linux |

---

## Project Structure

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/      # Colors, text styles
│   ├── theme/          # Material 3 theme
│   └── utils/          # Arabic numeral helpers
├── data/
│   ├── models/         # SurahModel, VerseModel
│   └── repositories/   # QuranRepository (JSON loader)
└── features/
    ├── splash/         # Animated splash screen
    ├── onboarding/     # Intro screen
    ├── home/           # Surah list + search
    └── reader/         # Verse-by-verse reader
```

---

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run
```

Requires Flutter SDK ≥ 3.0 with Dart ≥ 3.0.

---

## License

This project is open source. The Quranic text data is from the public domain.

---

<p align="center">Made with ❤️ by Ahmed Osman</p>
