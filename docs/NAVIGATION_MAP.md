# Navigation map — preliminary

- Shared header links: Home → `/home`; Deals → `/deals`; Negotiation → `/service-category/barber`; My Bookings → `/mybooking`.
- Home provider Book Now → `/specificorganizationbook/{id}`; Direction → `/extendedspecificorganization/{id}`; Message → `/service-category/barber`.
- Home featured Services → `/specificorganizationbook/store-2#menu-section`.
- Deals and negotiation expose `/booking` links. My Bookings exposes `/specificorganizationbook/store-1`.
- Organization detail exposes `/specificservice/{id}` and `/specificexpert/e1` links.

Links were read from rendered DOM. Actual flow transitions and destination variants have not all been exercised.
