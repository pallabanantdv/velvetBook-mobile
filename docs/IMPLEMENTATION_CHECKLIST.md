# Implementation checklist

Phase 4 foundation is partial. Actual website screens remain gated on user approval.

- [x] Add initial Material 3 theme, route shell and debug-only component showcase.
- [x] Add initial button, icon button, field/search, card, chip, badge, tabs, list item, navigation and empty-state widgets.
- [ ] Complete reference-specific app bar, filters, dropdowns and remaining components after inspecting their states; dialog, sheet, loading and error appearances are not established.
- [ ] Replace provisional radius and system serif fallback with verified values and rights-cleared assets; inspect component states at mobile sizes.
- [ ] Organize widgets into the requested category subdirectories as the component set matures.

- [ ] Resolve the Flutter CLI hang and run `flutter doctor`, dependency resolution and baseline tests.
- [ ] Inspect unoccluded mobile home, mobile versions of all observed screens and their interactive states; inspect linked booking, service and expert destinations without submitting data.
- [ ] Complete design tokens, image dimensions, motion, navigation and screen inventory from evidence; document any mobile adaptation.
- [ ] Obtain rights-cleared local font, logo, icons and photography; verify offline behavior.
- [ ] Create Material 3 theme, route shell, models and local mock catalogs.
- [ ] Implement and visually test home, filter and shared provider widgets.
- [x] Add an initial Home route, mock provider data, search, category selection, saved state and a debug-friendly local preview.
- [x] Implement in-memory Home filter draft/apply/reset, local sorting and combined mock-data filtering; document simulation and limitations.
- [ ] Complete navigation to website destinations when their screens are separately approved and implemented; current unavailable notices do not satisfy end-to-end flows.
- [ ] Complete Home filtering, source navigation, imagery and source-matched mobile layout; current Home is a prototype and must not be considered visually verified.
- [ ] Run Home on Android and capture `ui_reference/flutter_actual/`: installed x86 emulator cannot start because the Android Emulator hypervisor driver is missing.
- [ ] Implement deals and local selection.
- [ ] Implement organization detail and service/staff selection, then only verified subsequent screens.
- [ ] Implement negotiation and booking-management screens with local state only.
- [ ] Test local navigation, selections, empty/disabled states and back behavior; verify no network or real transaction occurs.
- [ ] Compare mobile captures at 360, 390 and 412 widths; test safe areas, large text, semantics and reduced motion.
- [ ] Run analyzer and relevant tests; document deviations and remaining gaps.
