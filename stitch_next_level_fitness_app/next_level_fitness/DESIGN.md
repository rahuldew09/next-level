---
name: Next Level Fitness
colors:
  surface: '#121414'
  surface-dim: '#121414'
  surface-bright: '#37393a'
  surface-container-lowest: '#0c0f0f'
  surface-container-low: '#1a1c1c'
  surface-container: '#1e2020'
  surface-container-high: '#282a2b'
  surface-container-highest: '#333535'
  on-surface: '#e2e2e2'
  on-surface-variant: '#e7bdb8'
  inverse-surface: '#e2e2e2'
  inverse-on-surface: '#2f3131'
  outline: '#ae8883'
  outline-variant: '#5d3f3c'
  surface-tint: '#ffb4ac'
  primary: '#ffb4ac'
  on-primary: '#690006'
  primary-container: '#e31b23'
  on-primary-container: '#fff9f8'
  inverse-primary: '#c00015'
  secondary: '#c8c6c5'
  on-secondary: '#303030'
  secondary-container: '#474746'
  on-secondary-container: '#b7b5b4'
  tertiary: '#c8c6c5'
  on-tertiary: '#313030'
  tertiary-container: '#747373'
  on-tertiary-container: '#fdfaf9'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#ffdad6'
  primary-fixed-dim: '#ffb4ac'
  on-primary-fixed: '#410002'
  on-primary-fixed-variant: '#93000d'
  secondary-fixed: '#e5e2e1'
  secondary-fixed-dim: '#c8c6c5'
  on-secondary-fixed: '#1b1b1c'
  on-secondary-fixed-variant: '#474746'
  tertiary-fixed: '#e5e2e1'
  tertiary-fixed-dim: '#c8c6c5'
  on-tertiary-fixed: '#1c1b1b'
  on-tertiary-fixed-variant: '#474646'
  background: '#121414'
  on-background: '#e2e2e2'
  surface-variant: '#333535'
typography:
  headline-xl:
    fontFamily: Montserrat
    fontSize: 40px
    fontWeight: '800'
    lineHeight: 48px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Montserrat
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.01em
  headline-lg-mobile:
    fontFamily: Montserrat
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 34px
  headline-md:
    fontFamily: Montserrat
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-lg:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 20px
    letterSpacing: 0.05em
  label-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 8px
  container-padding: 20px
  gutter: 16px
  stack-sm: 12px
  stack-md: 24px
  stack-lg: 40px
---

## Brand & Style
The design system is engineered to evoke a sense of elite performance and high-octane energy. Targeting dedicated athletes and fitness enthusiasts, the visual language balances professional-grade utility with a futuristic, motivational atmosphere.

The style is a hybrid of **Modern Corporate** and **Glassmorphism**, set against a deep, immersive dark-mode foundation. It leverages high-contrast typography and aggressive primary accents to drive user action and maintain an "always-on" emotional state. UI surfaces use translucent layering to create depth, suggesting a sophisticated, tech-forward training environment.

## Colors
The palette is rooted in a "Dark Mode First" philosophy to minimize distractions and maximize the impact of data visualizations.

- **Primary (#E31B23):** "Velocity Red." Used exclusively for primary actions, progress indicators, and high-intensity status updates.
- **Surface - Background (#121212):** A deep black that provides a limitless canvas for content.
- **Surface - Container (#1E1E1E):** "Gunmetal." Used for cards and secondary navigation elements to provide subtle structural separation.
- **Typography & Icons (#FFFFFF):** Pure white ensures maximum legibility and a crisp, high-end feel against the dark surfaces.

## Typography
The typographic scale emphasizes hierarchy through weight and casing. 

- **Headlines:** Montserrat is used for its geometric, assertive presence. Headlines should be tightly tracked to feel dense and powerful.
- **Body & Labels:** Inter provides technical clarity. Labels and data points often use uppercase styling with increased letter spacing to mimic the look of professional sports telemetry.
- **Hierarchy:** Use Velocity Red for specific keywords within headlines to highlight goals or metrics.

## Layout & Spacing
This design system utilizes a **Fluid Grid** optimized for mobile-first interactions.

- **Grid:** A 4-column grid for mobile and 8-column for tablet. 
- **Margins:** 20px horizontal page margins to ensure content doesn't feel cramped against the bezel.
- **Rhythm:** An 8px linear scale governs all padding and margins. Vertical rhythm is generous (24px-40px between sections) to give the high-quality photography room to breathe.
- **Safe Areas:** Bottom navigation and floating action buttons (FABs) must respect device safe areas, with background blurs extending to the screen edge.

## Elevation & Depth
Depth is communicated through **Glassmorphism** and subtle tonal shifts rather than traditional heavy shadows.

- **Tier 1 (Base):** Background (#121212).
- **Tier 2 (Cards):** Gunmetal (#1E1E1E) with a 1px inner border (white at 10% opacity) to define edges.
- **Tier 3 (Overlays):** Glassmorphic surfaces with a `backdrop-filter: blur(20px)` and 60% opacity of the Gunmetal color. 
- **Shadows:** Only used for the Primary FAB and active cards, utilizing a soft Red glow (Velocity Red at 20% opacity, 16px blur) to simulate "under-glow" lighting found in high-end gym equipment.

## Shapes
The shape language is modern and approachable yet structurally sound. 

- **Standard Elements:** 16px (rounded-lg) for standard cards, input fields, and profile images.
- **Large Elements:** 24px (rounded-xl) for main dashboard feature cards and workout overview panels.
- **Action Elements:** Fully pill-shaped buttons for "Start Workout" or "Finish" to maximize tap targets and visual distinction.

## Components

- **Buttons:** Primary buttons are Velocity Red with white bold Inter text. Secondary buttons use a Gunmetal ghost style with a white outline.
- **Cards:** Feature cards should use high-contrast gym photography as backgrounds with a dark gradient overlay (bottom-to-top) to ensure white typography remains legible.
- **Progress Rings:** Use thick strokes for activity rings, utilizing Velocity Red for the primary goal and a muted version for the track.
- **Inputs:** Dark fields with 1px Gunmetal borders. On focus, the border transitions to Velocity Red with a subtle outer glow.
- **Chips:** Small, pill-shaped tags used for workout tags (e.g., "HIIT", "Strength") using 10% white background and 90% white text.
- **Navigation:** A frosted glass bottom bar with minimal stroke icons. The active state is indicated by a Velocity Red dot or icon tint.