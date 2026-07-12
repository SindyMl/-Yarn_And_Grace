# 🧶 Yarn & Grace

A gentle, step-by-step crochet learning app — built for mature women who want to learn at their own pace.

Yarn & Grace teaches every stitch from scratch, walks you through real patterns (garments, blankets, baby items), and works fully offline once your lessons are downloaded. No clutter, no rush — just a calm, friendly companion for your craft.

---

## ✨ Features

- **Stitch Library** — every basic stitch explained step by step, with photos and video
- **Guided Tutorials** — numbered steps, progress tracking, and a hands-free "read steps aloud" mode for when your hands are full of yarn
- **Yarn Guide** — browse yarn types by texture, weight, feel, and what season/project they suit best
- **Patterns & Projects** — garments (jerseys, shirts, dresses, skirts), baby clothes, and blankets, organized by difficulty and time
- **Offline Mode** — download lessons and patterns to use anywhere, no signal needed
- **Row & Stitch Counter** — a built-in tool to track your progress mid-project
- **Gauge Calculator** — estimate yarn substitutions and quantities
- **Continue Learning** — picks up right where you left off
- **Left-Handed Mode** — mirrored instructions for left-handed crocheters
- **Daily Practice Reminders** — gentle local notifications, fully optional

---

## 📱 Screenshots

*(Add screenshots or a short demo GIF here once your first build is ready)*

| Home | Stitch Library | Tutorial |
|------|----------------|----------|
| _coming soon_ | _coming soon_ | _coming soon_ |

---

## 🎨 Design

- **Palette:** beige, soft brown, dusty pink, cream
- **Tone:** warm, graceful, unhurried — designed with mature, faith-rooted women in mind
- **Typography:** comfortable, larger text sizes for easy reading
- UI designed in [Google Stitch](https://stitch.withgoogle.com/)

---

## 🛠 Tech Stack

- **Framework:** Flutter (Dart)
- **State Management:** Provider / Riverpod
- **Local Database:** Hive (or SQLite via `sqflite`) for offline-first storage
- **Media:** `flutter_downloader` for offline video/image caching
- **Text-to-Speech:** `flutter_tts`
- **Notifications:** `flutter_local_notifications`
- **Ads:** Google AdMob
- Built with assistance from [Google Jules](https://jules.google/), Google's autonomous coding agent

---

## 📂 Project Structure

```
lib/
├── screens/       # UI screens (Home, Library, Patterns, Downloads, Profile, etc.)
├── widgets/        # Reusable UI components
├── models/         # Data models (Stitch, Pattern, YarnType, UserProgress)
├── services/        # Business logic, TTS, notifications, downloads
└── data/           # Local database setup and seed content
```

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed
- Android Studio or Xcode (for emulator/simulator)
- A connected device or emulator

### Installation

```bash
# Clone the repo
git clone https://github.com/your-username/yarn-and-grace.git
cd yarn-and-grace

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Building for release

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

---

## 🗺 Roadmap

- [ ] Core stitch library with offline content
- [ ] Step-by-step tutorial screens with TTS
- [ ] Yarn guide with filters
- [ ] Patterns: jerseys, shirts, dresses, skirts, baby clothes, blankets
- [ ] Offline downloads manager
- [ ] Row/stitch counter & gauge calculator
- [ ] Left-handed mode
- [ ] AdMob integration
- [ ] Community/inspiration tab (future phase)
- [ ] Multi-language support (future phase)

---

## 🤝 Contributing

This is currently a solo/personal project, but suggestions and pull requests are welcome. Please open an issue first to discuss any significant changes.

---

## 📄 License

All Rights Reserved

---

## 🙏 Acknowledgments

- Designed with [Google Stitch](https://stitch.withgoogle.com/)
- Built with [Google Jules](https://jules.google/)
- Made with love for every woman learning to crochet, one stitch at a time.
