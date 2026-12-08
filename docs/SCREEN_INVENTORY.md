# Screen inventory — preliminary

All URLs below are relative to https://velveltbook-frontend-ui.vercel.app. Captures are in `ui_reference/desktop/` unless noted. Navigation and states are based on visible links and text, not a complete interaction test. Responsive behavior is unverified except home captures. Footer and hidden states remain unverified across screens.

| Screen / URL | Purpose and visible sections | Components and navigation | Screenshot / gaps |
|---|---|---|---|
| Home `/home` | Discover beauty and wellness providers: category strip, hero, trending, suburbs and nationality collections | Header links; filter controls; provider cards; services, message, direction and booking links | `mobile/home-390x844-viewport.png` and other home captures; selected, expanded and hover states unverified |
| Deals `/deals` | Browse offers: featured provider, single deals/packages, offer listings, filters and total | Cards, pagination, filters, Book Now link to `/booking`; a Deal Added label was visible | `deals-viewport.png`; filter and selection behavior unverified |
| Negotiation `/service-category/barber` | Suggestions and a conversation with service selection | Chat transcript, service/product tabs, categories, service list, Send and Book Now | `service-category-barber-viewport.png`; sending was not tested; other category routes not inspected |
| My Bookings `/mybooking` | Appointment management, receipts and history | Service/Receipt/History tabs, appointment selection, change actions, payment details | `mybooking-viewport.png`; change and tab states unverified |
| Organization booking `/specificorganizationbook/store-1` | Select services and staff | Selection summary, suggestions, provider hero, staff, service/product tabs, category list and Next | `specificorganizationbook-store-1-viewport.png`; later steps and selection states unverified |
| Organization detail `/extendedspecificorganization/store-1` | View provider and service catalog | Call, video, booking, service cards and View links | `extendedspecificorganization-store-1-viewport.png`; remainder of page and interactions unverified |

Additional linked routes include `/booking`, `/specificservice/m1` and other service IDs, `/specificexpert/e1`, and other category and organization IDs. These are discovered links, not inspected screens; their appearance and accessibility are unknown.
