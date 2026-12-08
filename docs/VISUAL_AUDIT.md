# Visual fidelity audit: Home

Status: blocked before visual comparison. The only implemented website screen is Home; the debug showcase and architecture example are development tools with no corresponding website screens.

On 7 December 2026 Playwright captured the public `/home` at a 390 × 844 CSS-pixel viewport, DPR approximately 1, with the filter closed: `ui_reference/comparison/before/home-web-390x844.png`. The browser screenshot excludes native Android system bars. The hero is a rotating carousel, so its slide and provider cards can change between captures. Existing screenshots and computed CSS were reviewed along with the current Flutter source.

No Android emulator or device was connected. A headless retry of `Medium_Phone_API_37.0` exited with `x86_64 emulation currently requires hardware acceleration` and reports the Android Emulator hypervisor driver is not installed. No Android screenshot, normalized side-by-side comparison, image-difference metrics, or after screenshot exists. `ui_reference/comparison/after/` is intentionally empty. No visual corrections were made without a comparable rendering. Pixel accuracy, responsive behavior, motion, text clipping and shadows remain unverified on device.

For the next comparison: capture the same carousel slide and filter state; record Android physical resolution, DPR, text scale and system insets; compare a 390 × 844 logical content viewport (or resize the website to the actual content dimensions), excluding system bars on both sides. Inspect whole-page scrolling and selected, expanded and disabled states, then capture before/after at identical dimensions.
