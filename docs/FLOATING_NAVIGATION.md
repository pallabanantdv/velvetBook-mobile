# Floating navigation

The navigation overlays the indexed navigation shell, with scroll clearance at
the end of each existing screen. The Home filter sheet uses the root navigator
so it appears above the overlay. The bar hides while the keyboard is visible.

The requested Dribbble shot returned a human-verification page (HTTP 405) to
Playwright; its design and animation could not be inspected. The implementation
therefore follows the supplied dimensions and visual direction rather than a
verified reproduction. The verification screenshot is in `ui_reference/`.
Native clipped backdrop blur is used instead of the prerelease GPU-dependent
liquid glass renderer; it does not provide physical refraction. Device-level
performance and visual fidelity still require Android and iOS verification.
