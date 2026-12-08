# VelvetBook Flutter Recreation

## Goal

Recreate the visual design and user experience of `https://velveltbook-frontend-ui.vercel.app/home` as a native Flutter mobile application. The hosted website is the reference; its source code is unavailable.

## Scope

- Build a static frontend only.
- Use realistic local mock data.
- Implement local navigation and UI interactions once screen implementation is approved.
- Use native Flutter widgets; never embed the website in a WebView.
- Do not add backend services, API integrations, or real authentication.

## Design-reconstruction workflow

- Inspect the hosted site with Playwright MCP before implementing relevant UI.
- Use rendered screenshots, DOM inspection, and computed CSS as visual references.
- Preserve the source site's visual identity while adapting layouts appropriately for mobile.
- Store captured reference material and analysis in `ui_reference/`.
- Document intentional deviations, inferred mobile behavior, and any functionality not present on the source site in `docs/`.

## Flutter implementation rules

- Use Material 3 as the foundation.
- Evaluate `shadcn_ui` or another Flutter UI package only when it materially improves fidelity; prefer stable, compatible dependencies and keep the dependency set minimal.
- Prefer reusable custom widgets whenever a package widget cannot accurately match the reference.
- Do not invent screens or business functionality. If an adaptation requires a product decision, document it before implementation.
- Keep UI, data, navigation, theme, and reusable components clearly separated as the app grows.

## Architecture

- Use feature-first MVVM, Provider and ChangeNotifier for reactive state and dependency injection, and GoRouter for centralized navigation. Scope feature view models to their routes and dispose them through Provider.
- Views render and forward interactions; view models own presentation state and never hold BuildContext. Repositories expose interfaces and isolate data sources; inject dependencies through constructors. Use mock repositories for static development.
- Dio is isolated in the network/data layer. Do not create endpoints, make live requests, log sensitive data, or implement authentication without explicit authorization. Never call Dio from a view or view model.
- Keep Material 3 and the existing observed design tokens; use shadcn_ui selectively only after verifying compatibility and styling. Do not replace the existing website-derived design with library defaults.
- Use immutable models, null safety, Dart naming conventions and focused tests. Keep changes small and preserve existing functionality.

## Current gate

The current task is architecture foundation only. Preserve the existing Home prototype; do not add business screens or real integrations without explicit approval.
