# Development

## Prerequisites

- **JDK 21** — Capacitor 7 requires Java 21; JDK 17 fails with "invalid source release: 21".
- **Android SDK** with `platform-tools`, `platforms;android-35`, and `build-tools;35.0.0`.
- **Node.js + npm** — for Capacitor dependencies.
- Android Studio is optional; Gradle can build from the command line.

## Setup

```bash
npm install
npx cap sync android
```

`cap sync` copies `src/` into `android/app/src/main/assets/public/` and generates the Capacitor config files. Those generated files are intentionally not committed.

Create `android/local.properties` with your SDK path (this file is gitignored):

```
sdk.dir=/path/to/android-sdk
```

On Windows, use escaped backslashes or forward slashes:

```
sdk.dir=D:\\path\\to\\android-sdk
```

## Build

```bash
cd android
./gradlew assembleDebug      # macOS / Linux
gradlew.bat assembleDebug    # Windows
```

Output: `android/app/build/outputs/apk/debug/app-debug.apk`.

## Notes on this repository

- `gradle-wrapper.properties` points at the official Gradle 8.11.1 distribution. If you are offline, pre-download the zip and change `distributionUrl` to a local `file:///` URL.
- `gradle.properties` sets `android.overridePathCheck=true` so the project builds even when checked out under a non-ASCII path.
- The app is fully offline. The `INTERNET` permission in `AndroidManifest.xml` is required by Capacitor's WebView, which loads local assets over `http://localhost`; removing it causes a blank screen.
- Only a debug-signed APK is provided. For app-store release, generate a release keystore, configure signing in `android/app/build.gradle`, and build the release variant.

## Architecture notes

The entire app is a single `src/index.html` with inline CSS and JavaScript. State is kept in two `localStorage` keys:

| Key | Contents |
| --- | --- |
| `jizhang_v1` | Records, categories, and learned note-to-category mappings |
| `jizhang_draft_v1` | In-progress entry form state |

`cap sync` copies this file into the Android project as a web asset; the APK is then a thin native wrapper around it.
