# Design system: observed values

Source: public `/home`, Playwright computed CSS on 7 December 2026. Raw desktop samples: [home-computed.json](../ui_reference/assets/home-computed.json). Values are CSS pixels, not Flutter logical pixels guaranteed to match. **C** means computed CSS or resolved custom property; **S** means visually observed in a screenshot; **E** means estimate. No estimates are promoted to tokens.

## Color and effects

| Role | Value | Evidence |
|---|---|---|
| Primary accent / primary text | `#3d1c4d` | C, root variables |
| Secondary accent / glow | `#4a2559` / `#523062` | C, root variables |
| Brand heading | `#58086a` | C, desktop H1 |
| Page / secondary background | `#fdfbf7` | C, root and body |
| Card / hover surface | `#ffffff` / `#f9f6f1` | C, root variables |
| Secondary / muted text | `#6b5d72` / `#9a8fa3` | C, root variables |
| Border | `#c19a6b52` (alpha 82/255) | C, root variable |
| Category active / hover border | `#c19a6b` / `#c19a6b73` (alpha 115/255) | C, root variables |
| Search border | `#c19a6b59` (alpha 89/255) | C, root variable |
| Card shadow | `0 4px 24px #3d1c4d12` | C, root variable |
| Search shadow | `inset 0 1px 0 #fffc, 0 4px 16px #3d1c4d0f` | C, root variable |
| Active category shadow | `0 0 0 2px #c19a6b59, 0 4px 16px #3d1c4d1f` | C, root variable |

Green online and paid indicators, gold accents, and purple gradients are visible (S); exact semantic success, warning, error and gradient stops were not measured. CSS declares red, green and yellow palette variables, but their presence does not establish semantic roles. Do not substitute guessed tokens. Drawer backdrop appears translucent (S); exact opacity unverified.

## Typography

| Element | Font / size / line height / weight / tracking | Evidence |
|---|---|---|
| Body | system sans stack, 16px / 24px / 400 / normal | C |
| Desktop wordmark | Cormorant Garamond, 24px / 24px / 600 / 4px | C at 1440px |
| Mobile wordmark | Cormorant Garamond, 18px / 24px | C at 360–768px; remaining properties not independently checked |
| Desktop hero | Cormorant Garamond, 64px / 58px / 600 | C at 1440px |
| Mobile/tablet hero | 24px / 24px | C at 360–768px |
| Desktop filter heading | Cormorant Garamond, 22px / 33px / 600 | C |
| Mobile filter heading | 20px / 30px | C |
| Search input | system sans, 12px / 18px / 400 | C |
| Filter apply | system sans, 12px / 18px / 600 | C, earlier inspection |

Poppins is registered in a body class, but body computed font is the system stack; its actual use elsewhere remains unverified. Other heading levels, button tracking, and font file URLs need further sampling.

## Layout and responsiveness

At 1440px the header is 80px high with 12px vertical and 20px horizontal padding, 28px gap; desktop nav gap 32px (C). Its class declares max-width 1600px; actual maximum behavior not independently tested. At 360–412px the header is 72px with padding `16px 8px 0` and gap 12px; at 768px padding is `24px 24px 0` (C). The hero heading changes from 24px to 64px between 768 and 1440 (C); exact breakpoint not established. Desktop displays sidebar and horizontal top navigation; mobile/tablet captures show a filter drawer and bottom navigation (S). Captures at these widths are not proof of exact breakpoint thresholds. Desktop deals uses a multi-column grid (S); dimensions, image ratios, card radii and exact responsive rules require further measurements.

## Motion and outstanding work

Location control uses opacity 150ms `cubic-bezier(0.4, 0, 0.2, 1)` (C). One icon uses a 300ms transform transition and a hover rotation class (C); actual hover/focus behavior, carousel timing, drawer expansion and reduced-motion behavior have not been tested. Semantics, disabled states, dialogs, loading, full gradients and image ratios remain unverified. Existing small-screen reference screenshots show the filter open and dim the underlying page.
