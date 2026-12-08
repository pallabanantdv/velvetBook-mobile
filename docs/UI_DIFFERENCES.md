# Home UI differences

These are observations from the 390 × 844 website capture and Flutter source inspection, not measured differences between rendered screenshots.

| Area | Website evidence | Flutter implementation / classification |
|---|---|---|
| Images and logo | Photographic hero/provider cards, brand mark and profile image | Placeholder surfaces and Material icons. Unresolved fidelity gap; rights and assets remain unverified. |
| Typography | Computed hero: Cormorant Garamond 600, 24px/24px | System serif fallback. Unresolved font-family and metrics mismatch. |
| Color | Body computed `rgb(253,251,247)`; primary `#3d1c4d` in prior CSS audit | Matching tokens exist in code; rendered color accuracy not measured. |
| Search | Search, location and filter form a single compact row | Flutter uses a Material field and separate filter button without location. Unintended visual and content mismatch. |
| Hero | Reference is photo-led, approximately 168 CSS pixels high in this capture | Flutter uses a 200 logical-pixel placeholder. Known mismatch; original height caused a layout overflow with the current placeholder. |
| Filter | Mobile reference uses a side drawer | Flutter uses a bottom sheet. Existing provisional adaptation, not verified as equivalent. |
| Navigation | Reference shows compact floating Home/Deals bar | Flutter uses standard Material NavigationBar. Known geometry and styling mismatch. |
| Cards | Two compact photo cards visible, with timing and image controls | Flutter cards use placeholders, different content and Material buttons. Unresolved mismatch. |
| Radius, shadows, icon shapes, alignment and responsive behavior | Reference visible; exact details not all measured | Flutter uses provisional tokens and Material icons. Device comparison required. |
| Animation | Source carousel and controls observed; timing not comprehensively measured | Flutter PageView supports manual swiping. Motion parity unverified. |

SafeArea is an intentional native mobile adaptation; whether its insets match the desired comparison has not been measured. The source is already mobile responsive, so the listed layout mismatches should not be considered intentional adaptations merely because they appear in the prototype.
