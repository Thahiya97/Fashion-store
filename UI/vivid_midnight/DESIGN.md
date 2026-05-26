# Design System Specification: Editorial Noir

## 1. Overview & Creative North Star
**The Creative North Star: "The Electric Curator"**

This design system is not a standard e-commerce template; it is a high-end digital boutique. The goal is to move away from the "grid-of-boxes" fatigue and toward an editorial experience that feels like a premium fashion lookbook. We achieve this through **Organic Asymmetry** and **Tonal Depth**. 

By leveraging the tension between the void of the deep charcoal (`#131313`) and the high-energy pulse of Electric Violet (`#8A2BE2`), we create an environment where products aren't just listed—they are showcased. The aesthetic relies on the "unseen" structure: using negative space and light-refraction (glassmorphism) rather than rigid lines to guide the eye.

---

## 2. Colors & Surface Architecture
The palette is built on a foundation of "Midnight" tones, utilizing the Material 3 tonal transition logic to create depth without clutter.

### The "No-Line" Rule
**Borders are strictly prohibited for sectioning.** To separate a product gallery from a hero section, do not use a 1px line. Instead, shift the background from `surface` (#131313) to `surface-container-low` (#1C1B1B). Boundaries must feel like shifts in light, not architectural barriers.

### Surface Hierarchy & Nesting
Treat the UI as a series of stacked layers of fine material.
*   **Base Layer:** `surface` (#131313) – The infinite void.
*   **Secondary Sections:** `surface-container-low` (#1C1B1B) – Used for subtle grouping.
*   **Interactive Cards:** `surface-container-high` (#2A2A2A) – Creates a "lifted" feel for clickable content.
*   **Floating Navigation:** `surface-bright` (#3A3939) with 60% opacity and 20px backdrop blur to achieve the **Signature Glassmorphism**.

### The "Glass & Gradient" Rule
Primary actions must never feel flat. Use a subtle linear gradient for main CTAs: 
*   From `primary_container` (#8A2BE2) to `inverse_primary` (#8422DC).
*   Apply a `primary_fixed_dim` (#DCB8FF) inner-glow (1px soft top-edge) to simulate light hitting the edge of a glass button.

---

## 3. Typography: The Editorial Voice
We use a high-contrast typographic scale to establish authority.

*   **Display & Headlines (Epilogue):** Chosen for its geometric precision. Use `display-lg` (3.5rem) with tight letter-spacing (-0.02em) for hero headlines. This is the "editorial" voice of the system.
*   **Titles & Body (Inter):** The "functional" voice. `title-md` (1.125rem) should be used for product names, while `body-md` (0.875rem) handles descriptions.
*   **The Hierarchy Rule:** Always pair a `display-sm` headline with a `label-md` uppercase kicker in `primary` (#DCB8FF) to create a premium, magazine-style header.

---

## 4. Elevation & Depth
Depth in this system is atmospheric, not structural.

*   **The Layering Principle:** Instead of shadows, use "Tonal Stacking." Place a `surface-container-lowest` (#0E0E0E) element inside a `surface-container-high` (#2A2A2A) area to create an inset, carved-out effect for inputs or search bars.
*   **Ambient Shadows:** For floating modals, use a "Violet-Tinted Shadow." 
    *   *Value:* `0px 24px 48px -12px rgba(138, 43, 226, 0.12)`. This creates a soft violet glow that feels like the button is emitting light onto the charcoal surface.
*   **The Ghost Border Fallback:** If a border is required for accessibility (e.g., input focus), use `outline-variant` (#4C4354) at 30% opacity. Never use 100% white or grey borders.

---

## 5. Components

### Buttons (The "Glow" Variant)
*   **Primary:** Background: `primary_container` (#8A2BE2). Corner Radius: `xl` (1.5rem). Shadow: Soft violet glow. Text: `on_primary_container` (#EED9FF).
*   **Secondary (Glass):** Background: `surface_bright` at 10% opacity + 12px backdrop blur. Border: `outline_variant` at 20% opacity. 

### Cards (The "Frameless" Card)
Forbid the use of dividers or outer borders. 
*   **Style:** Use `surface-container-low` (#1C1B1B) as the card base. 
*   **Interaction:** On hover, transition the background to `surface-container-high` (#2A2A2A) and scale the image by 5%.

### Input Fields
*   **Base:** `surface-container-lowest` (#0E0E0E). 
*   **Corners:** `md` (0.75rem).
*   **Focus State:** No thick border. Instead, use a 1px `primary` (#DCB8FF) "Ghost Border" at 40% opacity and a subtle 4px outer glow.

### Signature Component: The "Floating Lookbook" Nav
A bottom-anchored navigation bar using `surface-container-highest` (#353434) at 70% opacity, `xl` (1.5rem) rounded corners, and a `primary` (#DCB8FF) dot indicator for active states.

---

## 6. Do's & Don'ts

### Do
*   **Use Asymmetric Grids:** Offset images in product galleries to create an editorial feel.
*   **Embrace the Dark:** Allow large areas of `#131313` to remain empty. It increases the perceived value of the products.
*   **Soft Glows:** Use the `primary` color for soft, large-radius blurs behind featured products to simulate a neon-backlit retail shelf.

### Don't
*   **No "Pure White":** Never use `#FFFFFF`. Use `on_surface` (#E5E2E1) for text to prevent eye strain against the dark background.
*   **No Sharp Corners:** Avoid the `none` or `sm` roundedness tokens. This system is fluid; stick to `lg` (1rem) and `xl` (1.5rem).
*   **No Dividers:** If you feel the need to add a horizontal line, increase the vertical padding (Spacing `xl`) instead. Content should be separated by "breath," not "bars."