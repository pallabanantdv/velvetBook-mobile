# Mobile UI plan

This is the complete inventory of currently discovered screen families, not a claim that website discovery is complete. The source mobile home layout is the primary reference; its existing captures show an open filter drawer, so capture its closed and interactive states before implementing. All mock behavior is local and ephemeral. No real booking, message, location, payment or authentication occurs.

## Screens and navigation

| Screen / local route | Website evidence and components | Local state and navigation |
|---|---|---|
| Home `/home` | Mobile header, search, category row, hero, provider carousels and mobile filter drawer; provider, suburb and nationality collections | Search query, carousel position, filters, saved IDs. Home/Deals bottom bar as observed; provider Book Now → organization selection; Direction → organization detail; Message → negotiation. Confirm category and other navigation controls on mobile. |
| Deals `/deals` | Desktop: featured provider, single/package selector, offer cards, pagination, filters and total | Filter values, deal selection and page. Book Now links to `/booking`; inspect destination first. Mobile presentation requires inspection. |
| Negotiation `/service-category/:category` | Barber desktop: suggestions, provider header, conversation, service/product selection, category rail and send area | Selected category/services and locally composed messages. Do not send externally. Inspect actual mobile layout and other category variants. |
| My Bookings `/mybooking` | Desktop: Service, Receipt, History; appointment/service/staff/date and payment details | Active tab and selected mock appointment. Change actions must be inspected before defining their local flow. |
| Organization booking `/specificorganizationbook/:id` | Desktop: provider, suggestions, staff, service/product selector, categories, preview, selection summary and Next | Selected staff/services, category and preview. Next behavior unverified; inspect before implementing a destination. |
| Organization detail `/extendedspecificorganization/:id` | Provider hero, service catalog, staff, video, call and booking actions | Local carousel/selection and routing to inspected destinations. Call, video and direction behavior needs inspection; no fabricated external effect. |

Linked but not inspected: `/booking`, `/specificservice/:id`, `/specificexpert/:id`, other category and provider variants. Treat these as pending discovery rather than invented screens. Inspect reachable flows before declaring the final inventory complete or implementing their appearance. Preserve website route relationships where meaningful; route parameters map to local records. Unknown IDs receive a controlled local fallback, whose appearance must be documented if needed.

## Reusable widgets

Shared branded header/search, bottom navigation where observed, filter drawer and selector, category icon, provider card, image carousel, status/rating/distance metadata, primary and outlined buttons, chips, segmented tabs, service tile, staff tile, price and discount, empty selection panel, booking summary, pagination and chat bubble/composer. Build with themed Material 3 primitives and custom compositions; retain accessible labels, focus order and tap targets.

## Mobile adaptations and constraints

Follow the observed home layout, including mobile drawer and bottom bar. For other screens, mobile layouts are unknown: first inspect them at 360, 390 and 412 widths. If a screen is demonstrably desktop-only or unusable on mobile, a proposed adaptation is to stack its existing columns in reading order, use horizontal scrolling for existing carousels, and keep existing selection actions reachable. This differs from desktop multi-column layouts and is provisional until validated; it must not add new product flows. Avoid inventing navigation destinations or dialogs to resolve uncertainty. Use safe areas, scalable text and no horizontal page overflow.

## Interactions and motion

Implement only verified interactions locally: filter selection/reset, tab/selection changes, navigation, carousel and saved state once their actual behavior is checked. A draft message can update a local transcript only after verifying the source flow. Preserve the measured 150ms opacity curve and other measured transitions where applicable; carousel timing, drawer motion, focus, disabled and selected states need inspection. Honor reduced motion and platform back behavior.

## Assets and implementation sequence

Bundle licensed Cormorant Garamond and appropriately licensed logo, provider photos and line icons locally; do not load runtime network assets. Verify individual rights, file identity and font weights; use documented placeholders only if suitable assets cannot be obtained. Start with renewed mobile inspection and asset audit, then tokens/theme and shell, home and reusable cards, deals, organization detail and selection, negotiation, bookings, and finally any newly inspected linked screens. Verify visual fidelity and behavior after each screen rather than waiting until the end.
