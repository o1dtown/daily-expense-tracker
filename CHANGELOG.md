# Changelog

All notable changes to Daily Expense Tracker are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [0.11] - 2026-12-14

### Changed
- Updated the in-app version label from `v0.1` to `v0.11` (Settings → About, and the About dialog).
- Set Android `versionName` to `0.11` and bumped `versionCode` from `1` to `2` so an install-over upgrade is recognized by the system.
- Renamed the delivered APK to `日常记账_v0.11.apk`.

### Notes
- Version-metadata-only release. Features and data structures are unchanged from 0.1.2.

## [0.1.2] - 2026-12-14

### Added
- Draft retention: leaving the entry screen (via tab bar or back arrow) saves the current amount, date, note, category, and transaction type as a draft; returning restores it automatically.
- Drafts persist in `localStorage` under a separate key, so they survive app restarts and system process kills.
- Draft validity check: if a saved category was deleted, the draft falls back to the first available category instead of showing "Uncategorized".

### Fixed
- Editing an existing record no longer overwrites the draft of a new entry.
- After saving, the draft is reset to the "ready for next entry" state (amount and note cleared, date and category kept).
- Clearing all data or importing a JSON backup also clears the draft.

## [0.1.1] - 2026-12-14

### Added
- Inline "New category" button on the entry screen; a category can be created and selected without leaving the form.
- Automatic categorization using a built-in keyword dictionary plus learned mappings from past manual choices. Suggestions can be overridden manually, and manual choices are remembered.

### Fixed
- Saving no longer navigates back to the list; it stays on the entry screen with an "Entry saved" message.
- Tapping a category or switching transaction type no longer rebuilds the form, so typed amount, note, and date are preserved along with input focus.
- Date no longer resets to today when interacting with the form.

## [0.1] - 2026-12-13

### Added
- Initial release: record income and expenses, preset and custom categories, monthly totals and balance, category breakdown charts, transaction list with edit and delete, JSON/CSV export and import.
- Packaged as an Android APK with Capacitor; data stored locally with no login or backend.

[0.11]: releases/日常记账_v0.11.apk
[0.1.2]: releases/日常记账_v0.11.apk
[0.1.1]: releases/日常记账_v0.11.apk
[0.1]: releases/日常记账_v0.11.apk
