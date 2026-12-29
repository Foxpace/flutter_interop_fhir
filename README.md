<p align="center">
  <img src="docs/images/readme/icon.svg" width="132" alt="Flutter Interop FHIR icon">
</p>

<h1 align="center">Flutter Interop FHIR</h1>

<p align="center">
  Read Android Health Connect records from Flutter through generated JNI bindings.
</p>

<p align="center">
  <img alt="UI Flutter" src="https://img.shields.io/badge/UI-Flutter-02569B?logo=flutter&amp;logoColor=white">
  <img alt="Android Health Connect" src="https://img.shields.io/badge/Android-Health%20Connect-26885E?logo=android&amp;logoColor=white">
  <img alt="Interop JNI" src="https://img.shields.io/badge/Interop-JNI-7155AC">
  <a href="LICENSE"><img alt="License MIT" src="https://img.shields.io/badge/License-MIT-228363"></a>
</p>

## The idea

How much Android code does a Flutter screen need to understand a health record? In this prototype, a repository calls Health Connect through generated JNI bindings and maps the results into Dart models. A Cubit gives the screen the data it needs to display a patient or an observation.

## See it in use

| Observations                        | Patient                             | QR Code                             |
| ----------------------------------- | ----------------------------------- | ----------------------------------- |
| <img src="img/1.png" alt="Observations" width="240" /> | <img src="img/2.png" alt="Patient" width="240" /> | <img src="img/3.png" alt="QR code" width="240" /> |

## What the app does

The current app flow focuses on Health Connect onboarding and workspace features:

- Checks Health Connect availability and permission state.
- Guides the user through onboarding screens.
- Reads patient, observation, and fitness-related data.
- Displays workspace screens for observations and patient information.
- Supports app-driven create, update, and delete flows for some Health Connect-backed data.

## Tech Stack

- Flutter
- Dart 3.10
- Android Health Connect SDK
- JNI via `package:jni` and `package:jni_flutter`
- Generated Java/Kotlin bindings via `jnigen`
- `flutter_bloc` with `Cubit`
- `Freezed` and `json_serializable`
- `GetIt` + `Injectable`
- `GoRouter`

## Architecture

The repository follows a layered Flutter setup with native access isolated behind repository contracts.

### High-Level Flow

1. Flutter boots in `lib/main.dart`.
2. Dependency injection is configured in `lib/di/injector.dart`.
3. `MainApp` wires the app-level Cubits.
4. `GoRouter` controls onboarding and workspace navigation.
5. UI reads state from Cubits only.
6. Cubits talk to repositories.
7. The Android Health Connect repository uses JNI bindings to reach native APIs.

### Repository Layout

```text
lib/
  app/          App shell, routes, theme, top-level wiring
  di/           GetIt + Injectable setup
  native/       Generated and manual JNI wrappers
  onboarding/   Onboarding flow and state
  workspace/    Health workspace features, models, repo, and state
tool/
  jnigen.dart   JNI binding generation config
android/
  app/          Android app host and native dependencies
```

### State Management

- `Cubit` is used for app state.
- UI consumes state and emits user intent through Cubits.
- Repositories handle Health Connect access and data shaping.
- `Freezed` is used for immutable state and model mapping.

### Navigation

- `GoRouter` manages onboarding, loading, and workspace routes.
- The app starts in a loading route and redirects based on onboarding state.

## JNI Strategy

This repository uses a hybrid JNI approach:

- Generated bindings live under `lib/native/health_connect_jni/`.
- A barrel export lives in `lib/native/health_connect_jni.dart`.
- Hand-written JNI helpers live in `lib/native/health_connect_manual_jni.dart`.
- The main Android repository lives in `lib/workspace/repo/android_health_connect_jni.dart`.

This split is useful because `jnigen` handles the repetitive API surface, while manual JNI code covers platform details that are awkward or too low-level to express only through generated bindings.

### Generated JNI

`tool/jnigen.dart` defines:

- Android SDK lookup through `ANDROID_SDK_ROOT` or `ANDROID_HOME`
- the output path for generated Dart wrappers
- source paths for local Java and Kotlin code
- the exact Android and Java classes to bind

The generated bindings cover Health Connect APIs such as:

- `HealthConnectClient`
- permission APIs
- medical resource APIs
- observation and fitness record types
- Java time classes used by the native API

### Manual JNI

`lib/native/health_connect_manual_jni.dart` handles lower-level interop tasks such as:

- reading Android SDK version constants
- building intents and URIs
- requesting Android permissions
- bridging Java `Class` to Kotlin `KClass`
- dealing with APIs that are simpler to express through direct JNI calls

### Why JNI Instead Of Method Channels?

For this prototype, JNI gives tighter and more direct access to Android APIs:

- less boilerplate for large native API surfaces
- generated wrappers for concrete classes
- stronger control over Android-specific interop
- a useful experiment for advanced native integration patterns in Flutter

## Working With JNIGen

The project already includes `jnigen` as a dev dependency and the generator entry point at `tool/jnigen.dart`.

### Prerequisites For Generation

Before running code generation, make sure you have:

- Flutter SDK installed
- Dart SDK available through Flutter
- Android Studio or Android SDK installed
- `ANDROID_SDK_ROOT` or `ANDROID_HOME` set
- Java 17 available, matching the Android build setup

### Generate JNI Bindings

Run:

```bash
dart run tool/jnigen.dart
```

This generates Dart wrappers into `lib/native/health_connect_jni/`.

### When To Regenerate

Regenerate bindings when:

- you add a new Android class to `tool/jnigen.dart`
- you upgrade the Health Connect SDK or Android SDK levels
- you introduce new native helper classes in `android/app/src/main/java` or `android/app/src/main/kotlin`
- generated APIs get out of sync with the Android side

### Practical Workflow

1. Add the required Java or Kotlin classes, or identify external Android classes you need.
2. Update the `classes` or `sourcePath` configuration in `tool/jnigen.dart`.
3. Run `dart run tool/jnigen.dart`.
4. Use the generated types from `lib/native/health_connect_jni.dart`.
5. Add manual JNI helpers only where generated bindings are not enough.
6. Keep platform-specific logic inside the repository/native boundary, not in the UI.

## Working With JNI In This Repo

When extending native interoperability, keep these rules in mind:

- Put app-facing logic behind `HealthConnectRepository`.
- Keep Flutter UI unaware of JNI details.
- Prefer generated bindings first.
- Use manual JNI only for glue code, reflection-like access, intent helpers, or unsupported patterns.
- Release JNI-backed objects correctly when needed.
- Keep Android-only assumptions inside the Android repository implementation.

Recommended place to start:

- Repository contract: `lib/workspace/repo/health_connect_repository.dart`
- Android implementation: `lib/workspace/repo/android_health_connect_jni.dart`
- Generated bindings: `lib/native/health_connect_jni.dart`
- Manual bindings: `lib/native/health_connect_manual_jni.dart`

## Prerequisites

### Required

- Flutter SDK
- Android SDK
- Java 17
- Android device or emulator

### Strongly Recommended

- Android Studio
- a device with Health Connect available
- familiarity with AndroidX Health Connect concepts
- familiarity with Flutter code generation workflows

### Platform Notes

- Health Connect integration is Android-only.
- The Android app is configured with `minSdk 28` and `targetSdk 36`.
- The repo depends on `androidx.health.connect:connect-client:1.1.0`.

## Getting Started

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
```

If you need to refresh JNI bindings first:

```bash
dart run tool/jnigen.dart
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
```

## Resources You Will Need

Use these when working on the project or extending the native bridge:

- Flutter docs: https://docs.flutter.dev/
- Dart docs: https://dart.dev/
- Android Health Connect docs: https://developer.android.com/health-and-fitness/guides/health-connect
- Health Connect API reference: https://developer.android.com/reference/kotlin/androidx/health/connect/client/package-summary
- `jni` package: https://pub.dev/packages/jni
- `jni_flutter` package: https://pub.dev/packages/jni_flutter
- `jnigen` package: https://pub.dev/packages/jnigen
- Freezed: https://pub.dev/packages/freezed
- Injectable: https://pub.dev/packages/injectable
- GoRouter: https://pub.dev/packages/go_router

## Development Notes

- Generated files under `lib/native/health_connect_jni/` should not be edited manually.
- Keep Freezed and JSON-generated files in sync with `build_runner`.
- Prefer small repository-level changes when adding new Health Connect capabilities.
- Keep onboarding, navigation, and workspace state separate from native interop concerns.

## Current Focus

This is a prototype repository. The goal is not just to render health data, but to prove a maintainable pattern for:

- Flutter UI
- clean state management
- repository-driven business logic
- direct Android interoperability through JNI
- mapping native records into app and FHIR-oriented models

If you want to extend the app, the fastest path is usually:

1. add or expose a native class through `jnigen`
2. wire it into the Android repository
3. surface it through models and Cubit state
4. render it in the Flutter UI
