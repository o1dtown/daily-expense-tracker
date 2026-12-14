# Daily Expense Tracker

A lightweight, offline-first expense and income tracker for Android. Records daily transactions, groups them by month, and shows spending breakdowns by category. All data stays on the device — no account, no server, no network required.

## Features

- **Record transactions** — log expenses and income with amount, category, date, and an optional note.
- **Smart categorization** — built-in keyword rules (e.g. "lunch" → Food) plus learned mappings from your own past choices. You can always override the suggestion manually.
- **Custom categories** — create, rename, and delete categories for expenses and income separately; add a new category inline while recording.
- **Monthly overview** — income, expense, and balance for any month, with a doughnut chart and sorted category breakdown.
- **Transaction history** — browse entries grouped by date, edit or delete any record.
- **Draft retention** — unfinished entries survive tab switches, app restarts, and being killed by the system.
- **Backup & restore** — export/import full data as JSON, or export a CSV for spreadsheets.

## Download

The ready-to-install debug APK is in [`releases/日常记账_v0.11.apk`](releases/日常记账_v0.11.apk).

- Package name: `com.jizhang.app`
- Version: 0.11 (versionCode 2)
- Minimum Android: 6.0 (API 23), target SDK 35
- Install by opening the APK on your device. To upgrade an existing install, install over the top — do not uninstall, or local data will be lost.

> This is a debug-signed build. It installs and runs normally on a device. A release-signed build is needed for app-store submission.

## Project layout

```
.
├── src/index.html          # App source (single-file HTML/CSS/JS, no frameworks)
├── android/                # Capacitor Android project
├── releases/               # Prebuilt APK
├── docs/                   # Development and requirements notes
├── package.json            # Capacitor dependencies
└── capacitor.config.json   # App ID, name, web asset directory
```

## Tech stack

| Layer | Choice |
| --- | --- |
| UI | Plain HTML / CSS / JavaScript, single file, no external libraries |
| Charts | Canvas 2D, drawn by hand (works offline) |
| Storage | Browser `localStorage` (keys: `jizhang_v1` for data, `jizhang_draft_v1` for the draft) |
| Native wrapper | Capacitor 7 |
| Build | Gradle 8.11.1 + Android Gradle Plugin, JDK 21, compileSdk 35 |

## Build from source

See [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md).

## Version history

See [CHANGELOG.md](CHANGELOG.md).

## Privacy

All data is stored locally on the device. The app does not upload data or require an account. The manifest includes the `INTERNET` permission only because Capacitor's WebView loads local assets through `http://localhost` — no data is sent anywhere.

## License

[MIT](LICENSE)
