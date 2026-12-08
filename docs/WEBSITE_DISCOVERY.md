# Website discovery — preliminary

Reference: https://velveltbook-frontend-ui.vercel.app/home. Playwright opened the public site and inspected rendered text, links, images and selected computed styles. This is a preliminary audit, not an exhaustive discovery: interaction states, complete flows, footers, responsive behavior of non-home pages, and additional linked destinations remain to be checked.

Home screenshots include viewport and full-page captures at 360×800, 390×844, 412×915, 768×1024 and 1440×900 under `ui_reference/mobile`, `tablet` and `desktop`. Desktop viewport captures exist for five representative routes. Screenshot appearance should be reviewed before using as a design specification.

Computed styles on home: brand heading Cormorant Garamond 600 24px/24px, rgb(88, 8, 106); hero heading Cormorant Garamond 600 64px/58px at the inspected desktop viewport, rgb(61, 28, 77); body uses system sans-serif 16px/24px. Location control opacity transition 150ms; several controls use 300ms transform or other transitions. Animation behavior and breakpoints are not yet verified.

No authentication bypass, booking submission or destructive action was performed. Website console reported an error on some routes; cause not investigated.
