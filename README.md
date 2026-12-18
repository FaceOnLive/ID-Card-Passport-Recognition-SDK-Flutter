<p align="center">
  <a href="https://faceonlive.com/?utm_source=github&utm_medium=readme&utm_campaign=ID-Card-Passport-Recognition-SDK-Flutter"><img src="https://raw.githubusercontent.com/FaceOnLive/.github/main/profile/assets/faceonlive-banner.svg" alt="FaceOnLive" width="288" height="100"></a>
</p>

<p align="center">
  <a href="https://solutions.faceonlive.si/docs?utm_source=github&utm_medium=readme&utm_campaign=ID-Card-Passport-Recognition-SDK-Flutter#doc-flutter"><b>Read the docs</b></a> ·
  <a href="https://huggingface.co/FaceOnLive"><b>Try live demos</b></a> ·
  <a href="https://solutions.faceonlive.si/?utm_source=github&utm_medium=readme&utm_campaign=ID-Card-Passport-Recognition-SDK-Flutter"><b>Get a trial</b></a> ·
  <a href="https://faceonlive.com/contacts/?utm_source=github&utm_medium=readme&utm_campaign=ID-Card-Passport-Recognition-SDK-Flutter"><b>Talk to us</b></a>
</p>

# FaceOnLive — ID Recognition SDK for Flutter

Cross-platform (Android + iOS) ID document recognition (OCR, MRZ, and portrait extraction) for Flutter, via the bundled `idsdk_plugin`. Scan passports, ID cards, and driver's licenses entirely on-device.

> Part of the [FaceOnLive](https://faceonlive.com/?utm_source=github&utm_medium=readme&utm_campaign=ID-Card-Passport-Recognition-SDK-Flutter) on-premises biometric SDK suite.

<!-- faceonlive-seo:start -->
## ID document recognition on Flutter: FAQ

**How do I scan ID cards, passports and driver licenses on Flutter?**
The SDK reads the document from the camera or an image and returns structured data: OCR for the printed fields, MRZ for passports and ID cards, and barcode or QR data. It runs on the device with no cloud calls.

**Can it detect fake or copied IDs?**
ID document liveness screens for copies and screen replays. It is a visual authenticity check, not a lookup against the issuing authority.

**Does it work offline? Where do the ID images go?**
It works offline. Document images and extracted data stay on the device; nothing is sent to FaceOnLive.

**How do I verify that the person is the one on the ID?**
Read the document, check the selfie with face liveness, then match the selfie to the ID portrait. See the related repositories below for each step.

**How do I get a license?**
Request a trial at [solutions.faceonlive.si](https://solutions.faceonlive.si/?utm_source=github&utm_medium=readme&utm_campaign=ID-Card-Passport-Recognition-SDK-Flutter). License keys are bound to your Android `applicationId` and iOS bundle identifier.

**Prefer an API to hosting it yourself?**
See the [hosted API option](https://solutions.faceonlive.si/hosted-api?utm_source=github&utm_medium=readme&utm_campaign=ID-Card-Passport-Recognition-SDK-Flutter): the same kinds of checks as REST endpoints, with nothing to host.

### Related repositories

| Need | Repository |
|---|---|
| Face recognition + liveness (Flutter) | [Face-Recognition-SDK-Flutter](https://github.com/FaceOnLive/Face-Recognition-SDK-Flutter) |
| MRZ parser for passports and ID cards (Python + JS) | [mrz-parser](https://github.com/FaceOnLive/mrz-parser) |
| eKYC reference app (ID + selfie) | [ekyc-reference-app](https://github.com/FaceOnLive/ekyc-reference-app) |
| Python client for the Identity Hub API | [faceonlive-python](https://github.com/FaceOnLive/faceonlive-python) |
| eKYC, liveness and ID verification guides | [kyc-guides](https://github.com/FaceOnLive/kyc-guides) |
| Identity verification for AI agents (MCP) | [IDV-Agent](https://github.com/FaceOnLive/IDV-Agent) |

**Next step:** [read the Flutter docs](https://solutions.faceonlive.si/docs?utm_source=github&utm_medium=readme&utm_campaign=ID-Card-Passport-Recognition-SDK-Flutter#doc-flutter) or [request a trial](https://solutions.faceonlive.si/?utm_source=github&utm_medium=readme&utm_campaign=ID-Card-Passport-Recognition-SDK-Flutter).

<!-- faceonlive-seo:end -->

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
1. Get a license key — free trial at **https://faceonlive.com/?utm_source=github&utm_medium=readme&utm_campaign=ID-Card-Passport-Recognition-SDK-Flutter**.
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
Requires a valid license key — get one at **[faceonlive.com](https://faceonlive.com/?utm_source=github&utm_medium=readme&utm_campaign=ID-Card-Passport-Recognition-SDK-Flutter)**. Never commit your key. Questions: contact@faceonlive.com

## 📦 Full SDK download
This repository contains the source/demo code only. Download the complete SDK — engine libraries and models, with full project structure — from the [Releases](../../releases) page and extract it over this project.
