# FaceOnLive — ID Recognition SDK for Flutter

Cross-platform (Android + iOS) ID document recognition (OCR, MRZ, and portrait extraction) for Flutter, via the bundled `idsdk_plugin`. Scan passports, ID cards, and driver's licenses entirely on-device.

> Part of the [FaceOnLive](https://faceonlive.com) on-premises biometric SDK suite.

## Features
- Extract text fields, MRZ, and the portrait photo from an ID.
- One Dart API across Android and iOS; fully on-device and offline.
- Structured JSON output.

## Requirements
| | |
|---|---|
| Flutter | 3.x |
| Android | minSdk 24 |
| iOS | 13.0+ |
| Plugin | `idsdk_plugin` (included) |

## Setup
1. Get a license key — free trial at **https://faceonlive.com**.
2. In `lib/main.dart`, replace `<YOUR_LICENSE_KEY>` in the `setActivation(...)` call.
3. `flutter pub get`, then `flutter run` on a device.

## Quick start (Dart)
```dart
final _idsdkPlugin = IDsdkPlugin();

int state = await _idsdkPlugin.setActivation("<YOUR_LICENSE_KEY>") ?? -1;
if (state == 0) {
  await _idsdkPlugin.init();
}

final result = await _idsdkPlugin.idcardRecognition(imagePath); // JSON result
```

## API reference (`IDsdkPlugin`)
| Method | Description | Returns |
|---|---|---|
| `setActivation(license)` | Activate with your license key. | status int (`0` = success) |
| `init()` | Load the recognition models. | status int |
| `idcardRecognition(imagePath)` | Recognize an ID document. | JSON result |

**Result JSON:** `Document Name`, `Issuing State Code`, `Full Name`, `MRZ`, and an `Images` object with base64 `Portrait` and `Document` crops.

## License & support
Requires a valid license key — get one at **[faceonlive.com](https://faceonlive.com)**. Never commit your key. Questions: contact@faceonlive.com

## 📦 Full SDK download
This repository contains the source/demo code only. Download the complete SDK — engine libraries and models, with full project structure — from the [Releases](../../releases) page and extract it over this project.
