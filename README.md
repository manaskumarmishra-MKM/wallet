# Loyalty Wallet redesign

Internship assignment: a redesign of the European Pay (EU Pay) Loyalty Wallet screen. Mock data only. Not an official app.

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
3. Download the APK from the Releases page.

Direct APK download (after a successful build): https://github.com/manaskumarmishra-MKM/wallet/releases/latest/download/app-release.apk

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

## Testing
Automated tests run in GitHub Actions, including two screen sizes (320x568 and 412x915). I have not yet tested on a phone or emulator.

## Assumptions and limitations
- Colours come from the assignment brief. Official fonts and logo are not used.
- I did not see the original Loyalty Wallet screen, so this design is not based on it.
- Membership tiers, benefits, the €5 minimum and the referral code are made up for the demo.
- Cashback is treated as euros that can be withdrawn. Points cannot.
- Sharing and withdrawal are simulated. Data resets when the app restarts.
- The APK is signed with a debug key.
- Newer Flutter versions mark `material.dart` as deprecated. I have not moved to `material_ui`.
