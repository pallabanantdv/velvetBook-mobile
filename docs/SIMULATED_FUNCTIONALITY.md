# Simulated functionality

Scope: implemented Home screen and debug component showcase. All state is in memory and resets when the app restarts; no backend, database, API, location service, payment or external submission is used.

- Search matches local provider names and addresses. Category, suburb and nationality chips select a filter; tapping the selected chip clears it. Results and empty state reflect the combined filters.
- The filter sheet edits a draft of suburb, language, price, nationality and sort. Apply commits the draft; dismissing the sheet discards it; Reset clears the draft and Apply commits the reset. Price ranges and language values are a local prototype, not verified source options. Sort uses mock price, rating and discount values; Most Popular retains catalog order. Provider attributes are illustrative mock data, not factual claims about businesses.
- Save toggles by stable local provider ID and is shared across repeated cards. The hero can be swiped locally.
- Home remains the only implemented website screen. Deals, booking, service, profile, notifications and other destinations show an unavailable message and stay on Home. This is a known incomplete navigation flow, not a simulated completed transaction. The debug showcase remains available through `/showcase` in debug builds.
- There are no login, registration, payment, form submission, date selection or refresh flows on the implemented screen; none have been invented. Visual states and behavior of the source filters need further inspection, and the local bottom sheet differs from the source drawer.
