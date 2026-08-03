---
name: AgroConnect
colors:
  surface: '#fbf9f8'
  surface-dim: '#dcd9d9'
  surface-bright: '#fbf9f8'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f6f3f2'
  surface-container: '#f0eded'
  surface-container-high: '#eae8e7'
  surface-container-highest: '#e4e2e1'
  on-surface: '#1b1c1c'
  on-surface-variant: '#42493e'
  inverse-surface: '#303030'
  inverse-on-surface: '#f3f0f0'
  outline: '#72796e'
  outline-variant: '#c2c9bb'
  surface-tint: '#3b6934'
  primary: '#154212'
  on-primary: '#ffffff'
  primary-container: '#2d5a27'
  on-primary-container: '#9dd090'
  inverse-primary: '#a1d494'
  secondary: '#805533'
  on-secondary: '#ffffff'
  secondary-container: '#fdc39a'
  on-secondary-container: '#794e2e'
  tertiary: '#00440e'
  on-tertiary: '#ffffff'
  tertiary-container: '#005e17'
  on-tertiary-container: '#75d974'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#bcf0ae'
  primary-fixed-dim: '#a1d494'
  on-primary-fixed: '#002201'
  on-primary-fixed-variant: '#23501e'
  secondary-fixed: '#ffdcc5'
  secondary-fixed-dim: '#f4bb92'
  on-secondary-fixed: '#301400'
  on-secondary-fixed-variant: '#653d1e'
  tertiary-fixed: '#94f990'
  tertiary-fixed-dim: '#78dc77'
  on-tertiary-fixed: '#002204'
  on-tertiary-fixed-variant: '#005313'
  background: '#fbf9f8'
  on-background: '#1b1c1c'
  surface-variant: '#e4e2e1'
typography:
  display-lg:
    fontFamily: Inter
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 56px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '600'
    lineHeight: 40px
    letterSpacing: -0.01em
  headline-lg-mobile:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
  title-md:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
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
  label-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '500'
    lineHeight: 20px
    letterSpacing: 0.01em
  label-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 16px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 4px
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  gutter: 16px
  margin-mobile: 16px
  margin-desktop: 32px
---

## Brand & Style

The design system is engineered for the high-stakes, fast-paced environment of agricultural auctions, localized for the Colombian market. It balances the rugged, grounded nature of farming with the efficiency of modern fintech. The brand personality is **Professional, Dependable, and Vital**. It aims to evoke a sense of trust and growth, moving away from "cluttered" traditional marketplaces toward a streamlined, premium experience that respects the user's time and expertise.

The design style is a blend of **Modern Minimalism** and **Tactile Professionalism**. It utilizes high-quality imagery of Colombian crops and livestock as a primary visual driver, framed by a UI that stays out of the way. By using generous whitespace and a focused color palette, the design system ensures that critical auction data—prices, timers, and bids—remains the undisputed hero of the interface.

## Colors

The palette is rooted in the Colombian landscape. **Deep Agricultural Green** is used for primary actions, navigation headers, and brand moments to signal stability. **Earthy Brown** serves as a grounding secondary color, ideal for categorization, subtle accents, or representing "earth-bound" goods like coffee or tubers. 

**Vibrant Leaf Green** is the high-energy accent reserved for "Active" states, successful bids, and growth indicators. The background uses a specific **Off-White** to reduce screen glare in outdoor field conditions, while **Dark Charcoal** ensures WCAG AAA contrast for all critical typography and data points.

## Typography

This design system utilizes **Inter** for its exceptional legibility and systematic feel. The type hierarchy is strictly defined to handle dense data (like auction tables) and high-impact marketing (lot features). 

- **Display & Headlines:** Use tighter letter-spacing and heavier weights to command attention on lot titles and auction statuses.
- **Body Text:** Standardized at 16px to ensure readability for farmers and traders in various lighting conditions.
- **Labels:** Use a medium weight and slight tracking for status badges (e.g., "LIVE", "CLOSED") and metadata headers.

## Layout & Spacing

The layout follows a **Fluid Grid** model optimized for mobile-first consumption. 
- **Mobile (under 600px):** 4-column grid with 16px margins and 16px gutters.
- **Tablet (600px - 1024px):** 8-column grid with 24px margins.
- **Desktop (1024px+):** 12-column grid with a max-width container of 1280px.

Spacing follows a 4px baseline, but primary components (cards, sections) should default to `md` (16px) or `lg` (24px) padding to maintain the "generous whitespace" feel. Vertical rhythm is driven by the 8px step system to ensure a clean, predictable flow.

## Elevation & Depth

Visual hierarchy is achieved through **Tonal Layers** and **Ambient Shadows**. This design system avoids harsh borders in favor of soft depth cues that make the UI feel approachable yet high-end.

- **Level 0 (Base):** Off-White background (#F5F7F2).
- **Level 1 (Cards):** Pure white surface with a very soft, diffused shadow (Offset: 0, 4px; Blur: 12px; Color: Primary Color at 5% opacity).
- **Level 2 (Interactive/Active):** Slightly higher shadow (Offset: 0, 8px; Blur: 20px; Color: Primary Color at 8% opacity).
- **Interlays:** Semi-transparent scrims (Dark Charcoal at 40% opacity) are used for modals to keep the user focused on the auction floor.

## Shapes

The shape language is defined by **Soft, Large Radii**. The standard 16px (1rem) corner radius is applied to all primary containers and cards, evoking a modern, friendly feel. 

- **Containers & Cards:** 16px (rounded-lg).
- **Buttons & Inputs:** 8px (rounded-md) to provide a slightly more structured, functional appearance.
- **Badges/Chips:** Full pill-shape (rounded-full) to distinguish them from interactive buttons.
- **Media:** Product photography should always follow the 16px container radius.

## Components

- **Buttons:** Primary buttons use the Deep Agricultural Green with white text and 8px corners. Secondary buttons use a transparent background with a 1px Earthy Brown border.
- **Auction Cards:** Feature a top-aligned image (16px top radius), a "Live" badge in Vibrant Leaf Green, and a clear price/timer section using the Earthy Brown for secondary metadata.
- **Chips:** Used for category filtering (e.g., "Cattle," "Fruit," "Coffee"). These are pill-shaped with a light tint of the primary color and dark text.
- **Input Fields:** Minimalist style with a 1px neutral border that transitions to Deep Green on focus. Labels are always persistent above the field.
- **Lists:** Clean rows with 16px vertical padding, separated by 1px light grey dividers, using chevron-right icons for navigation.
- **Icons:** 24px grid, 1.5pt stroke width, outlined style with rounded caps to match the overall shape language.