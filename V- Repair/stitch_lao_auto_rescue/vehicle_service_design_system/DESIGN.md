---
name: Vehicle Service Design System
colors:
  surface: '#f7f9fb'
  surface-dim: '#d8dadc'
  surface-bright: '#f7f9fb'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f2f4f6'
  surface-container: '#eceef0'
  surface-container-high: '#e6e8ea'
  surface-container-highest: '#e0e3e5'
  on-surface: '#191c1e'
  on-surface-variant: '#43474e'
  inverse-surface: '#2d3133'
  inverse-on-surface: '#eff1f3'
  outline: '#74777f'
  outline-variant: '#c4c6cf'
  surface-tint: '#455f88'
  primary: '#002045'
  on-primary: '#ffffff'
  primary-container: '#1a365d'
  on-primary-container: '#86a0cd'
  inverse-primary: '#adc7f7'
  secondary: '#904d00'
  on-secondary: '#ffffff'
  secondary-container: '#fd8b00'
  on-secondary-container: '#603100'
  tertiary: '#321b00'
  on-tertiary: '#ffffff'
  tertiary-container: '#4f2e00'
  on-tertiary-container: '#c6955e'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#d6e3ff'
  primary-fixed-dim: '#adc7f7'
  on-primary-fixed: '#001b3c'
  on-primary-fixed-variant: '#2d476f'
  secondary-fixed: '#ffdcc3'
  secondary-fixed-dim: '#ffb77d'
  on-secondary-fixed: '#2f1500'
  on-secondary-fixed-variant: '#6e3900'
  tertiary-fixed: '#ffddba'
  tertiary-fixed-dim: '#f2bc82'
  on-tertiary-fixed: '#2b1700'
  on-tertiary-fixed-variant: '#633f0f'
  background: '#f7f9fb'
  on-background: '#191c1e'
  surface-variant: '#e0e3e5'
typography:
  display-lg:
    fontFamily: Manrope
    fontSize: 30px
    fontWeight: '700'
    lineHeight: 38px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Manrope
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
  title-lg:
    fontFamily: Manrope
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-lg:
    fontFamily: Noto Sans
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-md:
    fontFamily: Noto Sans
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-sm:
    fontFamily: Noto Sans
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.05em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 4px
  xs: 8px
  sm: 12px
  md: 16px
  lg: 24px
  xl: 32px
  container-padding: 20px
  gutter: 16px
---

## Brand & Style
The design system is anchored in the concept of "Guided Reliability." It serves as a dependable companion for motorists in Laos, where road conditions and tropical climates demand robust vehicle maintenance. The aesthetic balances the urgency of roadside assistance with the technical precision of professional mechanical work.

The chosen style is **Modern Corporate**, utilizing a high-contrast palette and structured layouts to ensure legibility under high-glare outdoor conditions. The interface uses subtle depth and layering to differentiate between "Emergency" and "Routine" service tiers, evoking a sense of calm authority and rapid response.

## Colors
The palette is built for high visibility and immediate recognition. 
- **Deep Blue (#1A365D)** functions as the primary brand anchor, used for top navigation bars and primary structural elements to instill trust and professionalism.
- **Safety Orange (#FF8C00)** is the strategic action color. It is reserved for high-priority Call-to-Actions (CTAs), emergency assistance triggers, and status indicators that require immediate attention.
- **Emerald Green** and **Alert Red** are strictly functional, used to denote the operational status of workshops and service availability.
- The neutral scale favors cool grays to maintain a clean, "grease-free" digital environment that contrasts effectively with the physical environment of a repair shop.

## Typography
This design system utilizes a dual-font approach to ensure seamless bilingual support for Lao and English. 
- **Manrope** is used for headings. Its modern, geometric construction provides a professional and tech-forward feel. Bold weights are prioritized for clarity in outdoor viewing.
- **Noto Sans** is the workhorse for body text and labels. It is specifically selected for its exceptional rendering of Lao script, maintaining legibility at small sizes and ensuring that line heights remain consistent when switching between languages.
- All headings should use high-contrast weights (600 or 700) to assist users who may be in stressful, low-attention roadside situations.

## Layout & Spacing
The layout follows a **Fluid Mobile-First** grid system optimized for one-handed thumb navigation. 
- **Safe Areas:** A 20px side margin is maintained across all screens to prevent content from hitting the edges of the device.
- **Touch Targets:** All interactive elements maintain a minimum hit area of 48x48px, critical for users who might be interacting with the device in haste or with oily hands.
- **Stacking:** Vertical rhythm is established using 8px (base x2) increments. Primary content blocks are separated by 24px to ensure a clear visual hierarchy and reduce cognitive load.

## Elevation & Depth
Depth is used functionally rather than decoratively to indicate interactable surfaces.
- **Level 1 (Surface):** Default white background for the primary canvas.
- **Level 2 (Cards):** Subsurface gray or white cards with a subtle 1px border (#E2E8F0) and a soft, diffused shadow (0px 4px 12px, 5% opacity black).
- **Level 3 (Emergency Elements):** Floating buttons or emergency "Towing" cards use a more pronounced shadow (0px 8px 20px, 10% opacity Deep Blue) to appear "lifted" and ready for immediate interaction.
- **Overlays:** Full-screen modals and bottom sheets use a 40% opacity backdrop blur to maintain context while focusing on the specific task.

## Shapes
The design system employs a **Rounded** aesthetic (0.5rem base) to appear modern and approachable while maintaining a professional "engineered" feel.
- **Standard Components:** Buttons, input fields, and small cards use the base 8px (0.5rem) radius.
- **Container Elements:** Large cards and bottom sheets use the `rounded-xl` (1.5rem) radius on top corners to create a soft, "app-like" container feel.
- **Icons:** Category icons (Motorcycle, Car, Towing) are housed in circular or heavily rounded containers to distinguish them from actionable buttons.

## Components
- **Buttons:** Primary buttons are Solid Deep Blue or Safety Orange with white text. They occupy the full width of the container for maximum ease of use.
- **Service Chips:** Small, rounded indicators used for "Open" (Green text on light green background) or "Closed" (Red text on light red background).
- **Category Selectors:** Large vertical cards featuring clear, stylized glyphs for "Motorcycle," "Car," and "Towing." These use a light gray stroke that thickens and turns Deep Blue when selected.
- **Input Fields:** Clean, white backgrounds with 1px borders. Labels always sit above the input to ensure visibility during data entry (e.g., entering a license plate number).
- **Progress Tracking:** A simplified vertical stepper for repair updates, using the Primary Deep Blue for completed steps and a muted gray for pending tasks.
- **Emergency Toggle:** A specialized high-visibility button, often pinned to the bottom of the map view, utilizing a pulse animation or Safety Orange background to ensure it is the first thing a user sees in a breakdown.