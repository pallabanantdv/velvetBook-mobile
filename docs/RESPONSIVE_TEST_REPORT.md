# Responsive test report

Date: 7 December 2026. Tests used Flutter's widget-test renderer at DPR 1, not a physical Android device. The website Home prototype and the debug-only component showcase and architecture example were tested.

| Logical viewport | Home, text scale 1.0 and 1.5 | Showcase and example, scale 1.0 |
|---|---|---|
| 320 × 568 | Pass | Pass |
| 360 × 800 | Pass | Pass |
| 390 × 844 | Pass | Pass |
| 412 × 915 | Pass | Pass |
| 430 × 932 | Pass | Pass |
| 768 × 1024 | Pass | Pass |

Home tests pumped the screen with simulated top and bottom safe-area padding, opened and dismissed the filter sheet, and scrolled the main page while checking for framework layout exceptions. A separate 568 × 320 landscape test scrolled Home. A 320 × 568 test simulated a 250-pixel keyboard inset, focused the search field and checked the filter tooltip. Existing tests cover local search, filter apply/reset, and the mock MVVM example. These checks do not prove that all text is visually unclipped or every offscreen state is correct.

Initial runs exposed overflows in the header, hero, section heading and provider cards. The header now grows, action groups wrap and text-heavy regions grow with accessibility text scaling. The hero and provider-card height changes are provisional and need a visual comparison against the source, particularly at normal text scale.

Final checks: `dart format lib test` passed; `flutter analyze` reported no issues; `flutter test` passed all 30 tests. An intermediate test failed because the test's semantics handle was disposed too late; this was corrected and the full suite passed on rerun.

Not verified: physical keyboard and system UI behavior, screen readers, every semantics label and touch-target size (category circles are 40px and need a dedicated target-size audit), all dialog/dropdown states, screenshot clipping, dynamic orientation changes on hardware, image loading (the app uses placeholders), real-device animation performance and website fidelity. No golden baseline was created: the prototype's assets and layout are provisional, and no verified device reference is available. Android emulator startup remains blocked by the missing hypervisor driver as documented in `VERIFICATION_REPORT.md`.
