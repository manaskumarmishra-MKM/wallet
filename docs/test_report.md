# Test report, 25 December 2026

| Check | Result |
|---|---|
| flutter pub get | Not run: Flutter SDK unavailable in the build workspace |
| dart format | Not run |
| flutter analyze | Not run |
| flutter test | Not run (tests written) |
| flutter build apk --release | Not run; no APK exists |
| Manual journeys, two Android screen sizes | Not run |

## Audit findings (code review only), all fixed
1. High: withdrawal had no confirmation step.
2. Medium: activity amounts and filter could be squeezed with large text.
3. Low: the app would install as "loyalty_wallet".
4. Low: tier name was written in two places.
5. Low: loading spinner had no screen-reader label.

## Limitations
Mock data that resets on restart, simulated sharing and withdrawal, placeholder brand colour, debug-key signing.

## Manual checklist
- [ ] Withdraw: empty, text, 0, too high, below minimum, cancel, failure, success
- [ ] Android back on each screen, and during loading
- [ ] Keyboard does not hide the amount field
- [ ] Copy code and paste it elsewhere
- [ ] Membership tiers expand
- [ ] Filters, light and dark themes, large font
- [ ] Repeat on a second screen size
