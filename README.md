# ZeTime OpenAguja Android — V7 prototype

Android companion-app prototype for **MyKronoz ZeTime Regular**, configured against the user's reported firmware `A1.7 / R1.2 / T3.3 / H0.5`, Build 2.

## Current scope
- Android 9 / API 28 minimum and target; ARM32-compatible app configuration.
- BLE discovery by `ZeTime` name, connection, and service `6006` discovery.
- Serialized GATT operations: CCCD notification setup and characteristic writes share one queue.
- Notifications from `8002` and `8004`, incremental frame parsing across BLE packets, the required `0x03` ACK-kick write to `8002` after each phone-to-watch request, and generic event acknowledgements on `8003` for the documented blocking event opcodes.
- Read-only request buttons: device identifier / firmware / hardware (`0x02`/`0x03`), battery (`0x08`), activity-record availability (`0x52`), and step/sleep/heart-rate records (`0x54`/`0x56`/`0x61`). Activity records are read one store at a time and never automatically cleared. The raw packets are logged; payload decoding is based on the published protocol notes and still needs confirmation on A1.7 hardware.
- No firmware update, DFU, flash erase, or configuration-write feature.

## Build
1. Open this folder in Android Studio (JDK 17).
2. Install Android SDK Platform 35 and the Android 9/API 28 platform tools if Android Studio requests them.
3. The project uses Android Gradle Plugin 8.7.3 (Gradle 8.9). If opening without a wrapper, configure Gradle 8.9 in Android Studio or generate one from a local Gradle installation with `gradle wrapper --gradle-version 8.9`.
4. Run the `app` configuration on an Android device. Grant location permission when prompted (required for BLE scanning on Android 9).
5. For a Windows command-line build after the wrapper is generated: `\.\gradlew.bat testDebugUnitTest` then `\.\gradlew.bat assembleDebug`. The APK should appear under `app\build\outputs\apk\debug\`.

The project source has not yet been built with the Android Gradle Plugin in this environment because Android SDK/Gradle are unavailable here. Kotlin syntax was checked against minimal Android API stubs, and the standalone protocol smoke tests passed; these checks are not a substitute for an Android Studio build or a real-watch test. Unit tests are included for frame construction, documented read-request payloads, 20-byte chunking, split/combined frame parsing, and compact ACK parsing.

## Protocol references
- [OpenAguja BLE protocol notes](https://github.com/hquezser/openaguja/blob/main/docs/PROTOCOL.md)
- [OpenAguja BLE transport implementation](https://github.com/hquezser/openaguja/blob/main/src/transport.rs)

## Protocol cautions
The protocol notes available to this project were tested against different firmware revisions. The user's A1.7/R1.2/T3.3/H0.5 Build 2 must be validated on the actual watch. Start with passive notifications and the documented read-only requests only. Do not add DFU or flash operations without a separately verified, explicit recovery plan.

## Windows build helper
Run `build-apk.bat` from this folder. It runs unit tests first, then `assembleDebug`.
It requires Gradle 8.9 (or a Gradle wrapper) and Android SDK Platform 35.
If Gradle is not installed, open this project folder in Android Studio, allow Gradle sync,
install SDK Platform 35 when prompted, then choose **Build > Build Bundle(s) / APK(s) > Build APK(s)**.
The debug APK output path is `app\\build\\outputs\\apk\\debug\\app-debug.apk`.
