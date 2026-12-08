# Known limitations

- Home is a prototype, not a completed or visually verified recreation. Deals, negotiation, bookings, organization detail and organization booking are not implemented; their navigation actions display an unavailable notice.
- Home uses placeholder images, generic icons and a fallback font; original assets and reuse rights remain unresolved. Filter sheet, layout and carousel behavior differ from the website. Mock records are incomplete and repeated.
- No Android device screenshot or image comparison exists. The installed emulator cannot boot without its hypervisor driver. Widget tests cover selected viewport sizes and interactions, not device performance, screen-reader support or visual parity.
- No real backend is connected. A dormant Dio request scaffold remains from the prior architecture requirement; its presence means the project is not literally free of network-layer code.
- Android release configuration uses debug signing and `com.example.velvet`; it is not distribution-ready.
