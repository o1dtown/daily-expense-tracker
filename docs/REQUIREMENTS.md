# Requirements

This document records the product requirements as they were agreed during development, in chronological order. Each version was confirmed with the product owner before implementation.

## v0.11 (version metadata only)

Change the application version label to v0.11 everywhere it appears: the Settings → About row, the About dialog, the Android `versionName` (0.11), and `versionCode` (bumped 1 → 2 so upgrades install cleanly). No functional or data-structure changes.

## v0.1.2 (draft retention)

| ID | Requirement | Decision |
| --- | --- | --- |
| C01 | Leaving the entry screen and returning loses typed data. | Save amount, date, note, category, and type as a draft on leave (tab bar or back arrow); restore on return. |
| C02 | Draft should survive app restarts. | Persist the draft in `localStorage` under an independent key, separate from records. |
| C03 | Editing a record must not pollute the new-entry draft. | Edit mode never writes to the draft. |
| C04 | After saving, the draft must reflect the cleared form. | Reset amount and note, keep date and category, and save that state as the draft. |
| C05 | Deleted categories must not break draft restore. | Validate category IDs on restore; fall back to the first category. |

## v0.1.1 (interaction fixes and categorization)

| ID | Requirement | Decision |
| --- | --- | --- |
| B01 | Saving returns to the home screen. | Stay on the entry screen, show "Entry saved", clear amount and note, keep date and category. |
| B02 | Tapping a category resets the form. | Update only the category highlight; do not rebuild the form. Typed values and focus stay intact. |
| B03 | Date resets to today. | Same root cause as B02; fixed together. |
| B04 | Automatic categorization and inline custom categories. | Add an inline "New category" button; categorize via built-in keywords plus learned mappings from past manual choices, with manual override preserved. |

## v0.1 (initial)

| ID | Requirement | Decision |
| --- | --- | --- |
| F01 | Record monthly expenses. | Expense and income entries with amount, category, date, and note. |
| F02 | Categorize spending. | Preset categories plus custom categories; separate sets for expenses and income. |
| F03 | Monthly statistics. | Monthly totals and a category breakdown chart. |
| F04 | Data longevity. | Local storage with JSON/CSV export and import. |
| F05 | Delivery format. | Android APK, built from a single-file HTML app via Capacitor, fully offline. |
