# Flutter architecture

Use Material 3 with a custom theme from verified tokens and native Flutter widgets. A small `Navigator` route table with typed arguments is sufficient for the observed hierarchy; no URL deep-link requirement has been established. Shell navigation should mirror the verified mobile website, with navigation to other screens through observed controls. Avoid forcing all desktop header links into the mobile bottom bar without evidence. No network layer, remote images, services or authentication.

Requested structure (planned; not yet created):

```text
lib/
  main.dart
  app/
    app.dart
    app_router.dart
  core/
    theme/
      app_theme.dart
      app_colors.dart
      app_typography.dart
      app_spacing.dart
      app_radius.dart
      app_shadows.dart
    constants/
    utils/
  shared/
    widgets/
      buttons/
      inputs/
      cards/
      navigation/
      dialogs/
      feedback/
    layouts/
  data/
    models/
    mock/
  features/
    <discovered_feature>/
      screens/
      widgets/
assets/             licensed fonts, images and icons
```

Create feature directories as their screens are verified and approved. Shared widgets contain reusable cross-feature components; feature-specific widgets stay with their feature. Theme files contain verified values, with unverified radii and spacing left for further inspection rather than invented.

Mock models: `Provider` (id, name, description, location, rating, image asset, service and staff IDs); `Service` (id, category, name, duration, price, image); `Staff` (id, name, role, rating, image); `Deal` (id, provider/service IDs, original and sale price); `Appointment` (id, provider/service/staff IDs, date, status and mock payment summary); `ChatMessage` (id, direction, text, time); `FilterSelection` (location, category, price, nationality, availability). Add fields only when required by inspected UI; money represented as integer minor units. Catalogs are local constants and IDs are stable.

Use `StatefulWidget`/`setState` for screen-local tabs, filters, carousel position and composer; use a small `ChangeNotifier` or `ValueNotifier` owned by the app for genuinely shared favorites and selections if needed. Keep state in memory by default, define scope and back-navigation behavior explicitly, dispose controllers, and make disabled states reflect local selection. Do not model real payment or transaction completion. Device rotation and route changes must not accidentally clear shared in-session selections; persistence across app restarts is not assumed.

Tests should cover route arguments, filter/selection behavior, state sharing and key interaction paths. Compare screenshots against the reference at agreed logical dimensions, test text scaling, semantics, keyboard focus and back navigation. Inspect remaining routes and mobile states before defining their widgets or behavior.
