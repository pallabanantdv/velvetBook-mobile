# Package selection

SDK cache metadata reports Flutter **3.47.8 stable** and Dart **3.13.7**; `pubspec.yaml` declares Dart `^3.13.7`. The earlier `flutter --version` command hung, so this is cached metadata, not a successful live toolchain or dependency resolution check. No additional package is selected now, so there is no new package compatibility claim. Before adding any package, check its exact version's SDK constraints, run dependency resolution and analyze/test with the working SDK.

| Package | Decision and reason |
|---|---|
| [shadcn_ui](https://pub.dev/packages/shadcn_ui) | Do not add now. The site's bespoke cards and filter do not establish a fidelity benefit over customized Material 3. Its [changelog](https://pub.dev/packages/shadcn_ui/changelog) states 0.60+ requires Flutter 3.47 and migrated to standalone Material/Cupertino types; 3.47.8 meets that stated minimum, but compatibility and interop have not been resolved or tested. |
| [google_fonts](https://pub.dev/packages/google_fonts) | Do not add: bundle licensed Cormorant Garamond locally for offline fidelity using Flutter font assets. Runtime font fetching conflicts with the static offline goal. |
| [flutter_svg](https://pub.dev/packages/flutter_svg) | Defer: no verified required SVG asset. Evaluate only if licensed SVGs are selected. |
| [lucide_icons_flutter](https://pub.dev/packages/lucide_icons_flutter) | Defer: visible line icons may resemble Lucide but source identity has not been verified. Compare icon shapes before adding. |
| [go_router](https://pub.dev/packages/go_router) | Do not add: native Navigator covers currently observed local routes; reconsider if verified deep-link or nested-navigation requirements arise. |
| [flutter_animate](https://pub.dev/packages/flutter_animate) | Do not add: Flutter animation primitives cover the few measured effects. |
| [fl_chart](https://pub.dev/packages/fl_chart) | Do not add: no chart observed. |
| [shimmer](https://pub.dev/packages/shimmer) | Do not add: no loading skeleton verified and data is local. |
| [cached_network_image](https://pub.dev/packages/cached_network_image) | Do not add: assets are local; no runtime image networking. |

Existing `cupertino_icons` is part of the generated project; assess actual use during implementation rather than changing dependencies in planning. No packages installed or version-pinned in this phase.
