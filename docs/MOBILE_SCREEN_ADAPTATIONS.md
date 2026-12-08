# Mobile screen implementation notes

Playwright inspected the four requested unique routes at 390 × 844; captures are in `ui_reference/mobile/`. Home, Deals, Negotiation, My Bookings and Organization are accessible from a five-item bottom bar. The website mobile reference shows only Home and Deals in its bottom bar; the five-item navigation is an explicit user-requested adaptation.

The navigation bar is now a floating rounded design with an animated selected indicator, as separately requested. GoRouter indexed branches preserve tab state; the bar hides for the keyboard and follows the active color scheme. The application currently configures only a light theme, so a complete dark application theme remains future work. Device-level animation, haptics and back behavior require hardware verification.

All content and interactions are local. Deals filtering, negotiation tabs and draft messages, booking tabs, and organization service selection are mock interactions. Booking, payment and message transmission are not performed. Package and product content, several service categories, booking history and subsequent booking steps have not been fully recreated; explicit empty/unavailable states are used. Book Now routes to the one requested organization sample rather than inventing organization-specific flows. The original font, logo and photography are unavailable for verified reuse; placeholders and Material icons are used. These screens have not yet been visually compared on an Android device and should not be considered pixel-matched.

## Additional detail phase

Inspected `/extendedspecificorganization/store-1`, `/specificservice/m1`, `/specificexpert/e1`, `/specificexpertmessage/e1`, and `/booking` with Playwright at 390 × 844. Added initial native versions of these page types and an in-memory shared service selection for the booking cart. The source `/specificservice/m1` unexpectedly renders a manicure; the prototype reflects the displayed content rather than inferring a name from the identifier. Mock chat never transmits messages.

This phase is not a complete implementation of every linked screen: only the sampled IDs are routed, other providers/services/categories are not mapped, booking staff/date/payment states and many existing screen interactions remain unfinished, and visuals use placeholders. The site's staff selection stage was observed, but not implemented yet. The implementation must not be treated as complete or visually verified.
