# Media File Access and Display Application

A native Android application that accesses and displays media content (images, video, audio) from
external storage using Android's MediaStore framework and content URI references. Users can
browse, view and interact with media assets stored on their device through a modern
Jetpack Compose UI.

## Project Overview

- **Package**: `com.mediafileaccess.app`
- **Language**: Kotlin (100%)
- **UI toolkit**: Jetpack Compose + Material Design 3
- **Dependency injection**: Hilt
- **Architecture**: Clean architecture with `domain`, `data`, and `presentation` layers
- **Data source**: Android MediaStore (content URIs)

## Prerequisites

- **JDK 17** or newer (required by Android Gradle Plugin 8.2+)
- **Android Studio** Hedgehog (2023.1.1) or newer
- **Android SDK** with:
  - Platform SDK 34 (compile / target SDK)
  - Platform SDK 21 (minimum SDK)
  - Android SDK Build-Tools 34.0.0
- **Gradle** 8.2+ (the Gradle wrapper is included and will be used automatically)

## Supported Android Versions

| Attribute       | Value        |
|-----------------|--------------|
| `minSdk`        | 21 (Android 5.0, Lollipop) |
| `targetSdk`     | 34 (Android 14) |
| `compileSdk`    | 34 |

The application therefore supports the vast majority of Android devices currently in use.

## Project Structure

The project follows a single-module, layered architecture:

```
MediaFileAccessApp/
├── build.gradle.kts              # Root Gradle build file (plugin aliases)
├── settings.gradle.kts           # Project settings and module inclusion
├── gradle.properties             # Global Gradle & Android options
├── gradle/
│   └── libs.versions.toml        # Centralised version catalog
└── app/
    ├── build.gradle.kts          # App module build configuration
    ├── proguard-rules.pro        # R8 / ProGuard rules for release builds
    └── src/
        ├── main/
        │   ├── AndroidManifest.xml
        │   ├── kotlin/com/mediafileaccess/app/
        │   │   ├── data/         # MediaStore repository implementations
        │   │   ├── di/           # Hilt modules
        │   │   ├── domain/       # Models, exceptions, use cases
        │   │   ├── presentation/ # UI screens, view models, components
        │   │   ├── ui/theme/     # Compose theme (Color, Type, Theme)
        │   │   └── utils/        # MimeTypeDetector, PermissionManager, ...
        │   └── res/              # Resources: layout, values, drawable, mipmap
        ├── test/kotlin/          # Local (JVM) unit tests
        └── androidTest/kotlin/   # Instrumentation tests
```

## Tech Stack

- **Kotlin** 1.9.20
- **Android Gradle Plugin** 8.2.0
- **Jetpack Compose** (BOM 2023.10.01) with **Material 3**
- **Hilt** 2.48 for dependency injection
- **AndroidX Lifecycle** (ViewModel, Runtime) 2.6.2
- **Kotlin Coroutines** 1.7.3
- **JUnit 4** and **Espresso** for testing

Full versions are centralised in [`gradle/libs.versions.toml`](gradle/libs.versions.toml).

## Development Setup

1. Install **Android Studio** and open the project root.
2. Ensure **JDK 17** is selected under _File → Project Structure → SDK Location → Gradle Settings_.
3. Let Android Studio download the Gradle wrapper and required SDK components.
4. Create or select an Android Virtual Device (API 21+) or connect a physical device with USB
   debugging enabled.

## Build Instructions

All Gradle commands are executed from the project root using the Gradle wrapper.

```bash
# Debug build (unsigned, debuggable APK)
./gradlew assembleDebug

# Install the debug APK on the connected device / emulator
./gradlew installDebug

# Release build (minified with R8 + ProGuard rules)
./gradlew assembleRelease

# Clean all build outputs
./gradlew clean
```

The debug APK is produced at `app/build/outputs/apk/debug/app-debug.apk`.

## Running Tests

```bash
# JVM unit tests (fast, no device required)
./gradlew test

# Instrumentation tests (requires a connected device or emulator)
./gradlew connectedAndroidTest

# Combined report
./gradlew testDebugUnitTest connectedDebugAndroidTest
```

Test coverage targets the 80% threshold defined in the project's quality guidelines.

## Development Guidelines

- Prefer **immutable** state and idiomatic Kotlin.
- Keep the **UI layer** (Compose) free of business logic; delegate to view models.
- All I/O work (MediaStore queries, metadata extraction) runs on the appropriate
  `Dispatchers.IO` coroutine context.
- Use **Hilt** for dependency injection; avoid manual construction of view models or
  repositories in composables.
- Follow the official Kotlin code style (`kotlin.code.style=official`).
- Do not commit signing keys, `google-services.json`, or `local.properties` – they are
  excluded via `.gitignore`.
