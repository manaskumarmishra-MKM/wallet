# Loyalty Wallet redesign

Internship assignment: a redesign of the European Pay (EU Pay) Loyalty Wallet screen. Mock data only. Not an official app.

## Status
Source written. **Not yet analysed, tested, built or run on a device.**

## Features
- Points and cashback shown separately, with no conversion rate
- Withdrawal with validation, confirmation, loading, success and failure states
- Invite Friends: copy code, simulated share
- Membership tier, progress and benefits
- Activity list with filter and empty state
- Light and dark themes

## Structure
    lib/main.dart            app entry
    lib/data/wallet.dart     models, mock data, rules
    lib/screens/             wallet, withdraw, invite, membership
    lib/widgets/widgets.dart shared widgets
    lib/theme/app_theme.dart colour and spacing
    test/widget_test.dart    rules, flows, two screen sizes

## Requirements and dependencies
Flutter stable with Dart 3.5 or newer. No third-party runtime packages; `flutter_lints` for analysis. Minimum Android: 8.0 (API 26).

## Build with GitHub Actions (free)
1. Create a GitHub repository and push the contents of this folder, including `.github`.
2. Open **Actions → Build APK** and wait for it to finish.
3. Download the `loyalty-wallet-apk` artifact and unzip it.

## Build locally
    flutter create --platforms=android --org com.studysaathi --project-name loyalty_wallet .
    # set minSdk = 26 in android/app/build.gradle.kts
    flutter pub get
    flutter analyze
    flutter test
    flutter run
    flutter build apk --release

## Install
Copy `app-release.apk` to the phone, open it and allow installation from that source. Or run `adb install app-release.apk`. It is signed with the debug key, which is fine for evaluation but not for the Play Store.

## Devices tested
None yet. Fill in after testing:

| Device | Android | Resolution | Result |
|---|---|---|---|
| | | | |

## Screenshots
To be added after the first run.

## Assumptions and limitations
- The brand colour is a placeholder. No official colours, fonts or logo were verified.
- The original Loyalty Wallet screen was not seen.
- Membership tiers, benefits, the €5 minimum and the referral code are invented for the demo.
- The withdrawable balance is treated as cashback in euros.
- Sharing is simulated. State resets when the app restarts.
