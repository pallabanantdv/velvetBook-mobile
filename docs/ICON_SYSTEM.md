# Icon system

VelvetBook uses the Hugeicons stroke-rounded family exclusively for application
iconography. Definitions live in `core/constants/app_icons.dart`; rendering,
accessibility, colour resolution and selected state are handled by `AppIcon`.

Use `AppIconTheme` tokens: 18px inline, 21px form fields, 24px actions and
navigation, 30px features, and 56px empty states. Colours resolve from the
active `ColorScheme` unless a component's existing semantic colour is supplied.

The reference website was inspected at mobile width. The source uses compact
web-oriented controls, so the Flutter adaptation retains its existing touch
targets and only updates iconography and alignment. Hugeicons Free ships the
stroke-rounded style only; active navigation is therefore emphasized with the
existing tinted selection container, primary colour, and subtle scale motion
rather than a mixed filled icon style.
