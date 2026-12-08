# Component specifications

Evidence labels follow DESIGN_SYSTEM.md. Recommendations are implementation choices, not claims about the source technology. No package has been added or benchmarked.

| Component | Observed specification | Flutter approach |
|---|---|---|
| Header and search | Desktop 80px header; mobile 72px; input 12px/18px; responsive nav changes (C/S) | Custom layout with Material text input and icon buttons; preserve measured sizing |
| Filter | Desktop sidebar, mobile drawer with rounded selector rows and fixed action area (S) | Custom drawer composition with Material controls; inspect open/selected/focus states before implementation |
| Buttons | Purple filled and light outlined actions (S); apply label 12px/18px/600 (C); radii and exact gradients unmeasured | Material 3 buttons with custom styles, or custom widget if gradients and geometry require it |
| Provider / deal cards | Image, metadata, actions and pricing; gold border and rounded corners (S); exact sizes unmeasured | Custom composition using Material primitives |
| Category control | Icon and label, hover/active border/shadows defined in root CSS (C); desktop tile and mobile circular presentation (S) | Custom selectable widget |
| Tabs / chips | Segmented service/product and booking tabs visible (S); styles and transitions unmeasured | Material 3 tabs/chips if visually adaptable, otherwise custom |
| Lists / chat | Message bubbles, service cards and suggestion list visible (S) | Custom list and bubble widgets; Material inputs |
| Dialogs, dropdowns, loading, tables | Exact presentation and states not established | Defer choice until observed |

`shadcn_ui` is a candidate for evaluation, not a selected dependency: its actual compatibility and fidelity have not been verified. Material 3 supplies accessible primitives; custom components are likely necessary for distinctive cards, drawer and navigation. Hover, keyboard focus, expanded, disabled and selected styles require direct interaction testing.
