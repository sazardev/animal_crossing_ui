# Animal Crossing UI Design Philosophy

A comprehensive design guide for creating warm, inviting, and playful user interfaces inspired by the Animal Crossing aesthetic. This document is framework-agnostic and serves as a reference for anyone implementing this design language in any platform or technology.

---

## Table of Contents

1. [Core Philosophy](#core-philosophy)
2. [Design Principles](#design-principles)
3. [Visual Language](#visual-language)
4. [Color System](#color-system)
5. [Typography](#typography)
6. [Spacing System](#spacing-system)
7. [Border Radius](#border-radius)
8. [Shadows and Depth](#shadows-and-depth)
9. [Animation Guidelines](#animation-guidelines)
10. [Component Patterns](#component-patterns)
11. [Anti-Patterns](#anti-patterns)
12. [Accessibility](#accessibility)
13. [Responsive Design](#responsive-design)
14. [Implementation Checklist](#implementation-checklist)

---

## Core Philosophy

### The Essence

Animal Crossing UI is not merely a visual style; it is an **emotional design language** that prioritizes warmth, comfort, and approachability above all else. Every design decision should answer the question: *"Does this make the user feel welcomed and at ease?"*

### Motivation

Modern user interfaces often prioritize efficiency and minimalism to the point of feeling cold and impersonal. Animal Crossing UI emerges as a counter-movement that proves functional interfaces can also be:

- **Warm** - Like a cozy room on a rainy day
- **Playful** - Without sacrificing usability
- **Inviting** - Making users want to stay and explore
- **Comfortable** - Never intimidating or overwhelming

### The Island Metaphor

Think of your application as an island that users are visiting. Every element should feel like it belongs in a peaceful, well-designed space where:

- Nothing is harsh or jarring
- Everything has its place
- The environment responds gently to interaction
- Time feels slower and more intentional

---

## Design Principles

### 1. Flat Over Dimensional

**Rule:** Embrace flat design with subtle depth cues. Avoid complex gradients, heavy shadows, or 3D effects.

**Rationale:** Flat design creates a clean, illustrated aesthetic that matches the hand-crafted feel of Animal Crossing. Complexity in visual depth distracts from content and creates visual noise.

**Implementation:**
```
CORRECT:
- Solid color backgrounds
- Single-color fills
- Subtle 2px borders for definition
- Minimal box shadows (when needed)

INCORRECT:
- Linear or radial gradients on surfaces
- Multiple shadow layers
- Glossy or metallic effects
- 3D transformations for depth
```

### 2. Rounded Over Sharp

**Rule:** All corners should be rounded. Sharp corners are forbidden except for specific technical requirements.

**Rationale:** Rounded corners feel organic, friendly, and safe. They mimic natural forms and reduce visual tension. Sharp corners feel aggressive and industrial.

**Implementation:**
```
Minimum radius: 8px
Standard radius: 12px
Large radius: 16-20px
Pill shapes: 9999px (fully rounded)

Never use: 0px radius (sharp corners)
```

### 3. Soft Over Saturated

**Rule:** Colors should be pastel, muted, or soft. Avoid highly saturated or neon colors.

**Rationale:** Soft colors are easier on the eyes, create a calm atmosphere, and allow for longer engagement without visual fatigue.

**Implementation:**
```
CORRECT:
- Pastel green: #9ACD7B
- Soft blue: #87CEEB
- Warm cream: #FFFAF0

INCORRECT:
- Pure green: #00FF00
- Electric blue: #0000FF
- Stark white: #FFFFFF
```

### 4. Generous Over Cramped

**Rule:** Provide ample spacing between elements. When in doubt, add more space.

**Rationale:** Generous spacing creates breathing room, reduces cognitive load, and makes interfaces feel premium and well-considered.

**Implementation:**
```
Minimum padding: 8px
Standard padding: 16px
Section spacing: 24-32px
Never less than: 4px between interactive elements
```

### 5. Subtle Over Dramatic

**Rule:** All visual feedback, transitions, and animations should be subtle and gentle.

**Rationale:** Dramatic effects break the peaceful atmosphere. Subtle feedback respects the user's attention and maintains immersion.

**Implementation:**
```
CORRECT:
- 200ms fade transitions
- Gentle scale (1.0 to 1.02)
- Soft color shifts

INCORRECT:
- Bounce animations with high amplitude
- Flash effects
- Abrupt state changes
- Shake or vibrate effects
```

### 6. Friendly Over Formal

**Rule:** Visual elements should feel hand-crafted and approachable rather than corporate or technical.

**Rationale:** Friendly design invites exploration and reduces anxiety. Users feel comfortable making mistakes and trying new things.

**Implementation:**
```
CORRECT:
- Rounded typography
- Emoji as visual accents
- Warm color temperatures
- Organic icon shapes

INCORRECT:
- Geometric sans-serif fonts
- Technical iconography
- Cool color temperatures
- Grid-rigid layouts
```

---

## Visual Language

### The Illustrated Aesthetic

Every element should look like it could exist in an illustrated children's book or a cozy video game. This means:

1. **Simple shapes** - Basic geometric forms with rounded edges
2. **Clear outlines** - Defined borders that separate elements
3. **Flat fills** - Solid colors without complex texturing
4. **Consistent stroke weight** - Usually 2px for borders

### Visual Hierarchy

Create hierarchy through:

1. **Size** - Larger elements are more important
2. **Color saturation** - More saturated = more important
3. **Spacing** - More space around = more important
4. **Position** - Top and center = more important

**Avoid creating hierarchy through:**
- Shadow intensity
- 3D effects
- Animation intensity
- Font weight extremes

### Element Relationships

```
Parent-child relationship:
- Parent provides background color
- Children use surface color or transparent
- Border separates when colors are similar

Sibling relationship:
- Equal spacing between siblings
- Consistent sizing within groups
- Alternating backgrounds for lists (optional, subtle)
```

---

## Color System

### Color Philosophy

Colors in Animal Crossing UI should feel like they were mixed with white paint. Every color has "air" in it, making it soft and breathable.

### Base Palette

#### Primary Colors (Soft and Inviting)
```
Leaf Green      #9ACD7B    RGB(154, 205, 123)
Sky Blue        #87CEEB    RGB(135, 206, 235)
Sunset Orange   #FFB347    RGB(255, 179, 71)
Cherry Blossom  #FFB7C5    RGB(255, 183, 197)
Lavender        #E6B8E6    RGB(230, 184, 230)
```

#### Neutral Colors (Warm and Cozy)
```
Cream White     #FFFAF0    RGB(255, 250, 240)
Soft Beige      #F5E6D3    RGB(245, 230, 211)
Warm Gray       #D4C4B0    RGB(212, 196, 176)
Bark Brown      #8B7355    RGB(139, 115, 85)
Night Blue      #2C3E50    RGB(44, 62, 80)
```

#### Semantic Colors
```
Success         #98D4A1    RGB(152, 212, 161)
Warning         #FFD98C    RGB(255, 217, 140)
Error           #F5A5A5    RGB(245, 165, 165)
Info            #A5C8E1    RGB(165, 200, 225)
```

### Color Formulas

#### Creating New Theme Colors

When creating a new color for your theme, follow this formula:

```
1. Start with a pure hue (e.g., pure blue #0000FF)
2. Reduce saturation by 40-60%
3. Increase lightness by 20-40%
4. Add a warm tint (shift hue slightly toward yellow/orange)

Example:
Pure Blue (#0000FF) 
→ Reduce saturation: #4040FF
→ Increase lightness: #8080FF  
→ Add warm tint: #87CEEB (Sky Blue)
```

#### Background/Foreground Contrast

```
Light themes:
- Background: Cream/Beige tones (luminosity > 90%)
- Surface: White with warm tint (luminosity > 95%)
- Text: Warm dark (not pure black, use #2C3E50 or similar)

Dark themes:
- Background: Deep blue-gray (luminosity < 20%)
- Surface: Slightly lighter (luminosity 25-30%)
- Text: Cream white (not pure white, use #FFFAF0)
```

#### Color Application Rules

```
1. Primary color: Used for main actions, key navigation, brand identity
2. Surface color: Cards, dialogs, elevated content
3. Background color: Page/screen background
4. Border color: Subtle separation (usually 10-20% darker than surface)
5. Text color: Primary text content
6. Secondary text: Labels, hints, less important text (60% opacity of text color)
```

### Theme Structure

Every theme must define:

```
theme:
  primaryColor:       # Main brand/action color
  secondaryColor:     # Complementary accent
  backgroundColor:    # Page/screen background
  surfaceColor:       # Card/elevated surface background
  borderColor:        # Subtle borders and dividers
  textColor:          # Primary text
  textSecondaryColor: # Secondary/muted text
  successColor:       # Positive feedback
  warningColor:       # Caution feedback
  errorColor:         # Error/destructive feedback
```

---

## Typography

### Font Philosophy

Typography should feel friendly and approachable. Avoid fonts that feel corporate, technical, or cold.

### Recommended Font Families

**Primary choices (in order of preference):**
1. **Quicksand** - Rounded, friendly, excellent readability
2. **Comfortaa** - Geometric rounded, modern warmth
3. **Varela Round** - Simple rounded, good for body text
4. **Nunito** - Balanced rounded, professional but friendly

**Fallback stack:**
```css
font-family: 'Quicksand', 'Comfortaa', 'Varela Round', 'Nunito', 
             -apple-system, BlinkMacSystemFont, sans-serif;
```

### Type Scale

Based on a **1.25 ratio** (Major Third) with **16px base**:

```
Display Large:    40px / 48px line-height / 700 weight
Display Medium:   32px / 40px line-height / 700 weight
Display Small:    28px / 36px line-height / 600 weight

Headline Large:   24px / 32px line-height / 600 weight
Headline Medium:  20px / 28px line-height / 600 weight
Headline Small:   18px / 26px line-height / 600 weight

Body Large:       16px / 24px line-height / 400 weight
Body Medium:      14px / 22px line-height / 400 weight
Body Small:       12px / 18px line-height / 400 weight

Label Large:      14px / 20px line-height / 500 weight
Label Medium:     12px / 18px line-height / 500 weight
Label Small:      10px / 14px line-height / 500 weight
```

### Typography Rules

1. **Never use font weights below 400** - Thin fonts feel weak and hard to read
2. **Never use font weights above 700** - Extra bold feels aggressive
3. **Line height should be 1.4-1.6x font size** - Ensures comfortable reading
4. **Maximum line length: 70-80 characters** - Prevents eye fatigue
5. **Letter spacing: 0 to 0.5px** - Slight spacing aids readability in small sizes

### Text Colors

```
Primary text:     Full opacity of text color
Secondary text:   60-70% opacity
Disabled text:    40% opacity
Placeholder text: 50% opacity
```

---

## Spacing System

### Base Unit

The spacing system is built on an **8px base unit**. All spacing values should be multiples of this base.

### Spacing Scale

```
xxs:   4px   (0.5 units)  - Minimal separation
xs:    8px   (1 unit)     - Tight spacing
sm:    12px  (1.5 units)  - Compact spacing
md:    16px  (2 units)    - Standard spacing
lg:    24px  (3 units)    - Comfortable spacing
xl:    32px  (4 units)    - Section spacing
xxl:   48px  (6 units)    - Major section breaks
xxxl:  64px  (8 units)    - Page-level spacing
```

### Application Guidelines

```
Component internal padding:
- Small components (chips, badges): 4-8px
- Medium components (buttons, inputs): 12-16px
- Large components (cards, dialogs): 16-24px

Space between components:
- Related items: 8-12px
- Grouped sections: 16-24px
- Unrelated sections: 24-32px
- Page sections: 32-48px

Margin from screen edges:
- Mobile: 16px minimum
- Tablet: 24px minimum
- Desktop: 32px+ or centered with max-width
```

### Spacing Formulas

```
Card padding = base * 2 (16px)
Section gap = base * 3 (24px)
Form field gap = base * 2 (16px)
Button padding = vertical: base * 1.5, horizontal: base * 2
List item padding = base * 1.5 (12px) vertical
```

---

## Border Radius

### Radius Scale

```
none:   0px    - Never use (except technical requirements)
sm:     8px    - Small components, subtle rounding
md:     12px   - Standard components (default)
lg:     16px   - Large components, cards
xl:     20px   - Extra large, prominent elements
xxl:    24px   - Maximum for rectangular shapes
full:   9999px - Pills, circular buttons, avatars
```

### Application Guidelines

```
Buttons:
- Small: 8px
- Medium: 12px
- Large: 16px
- Pill: 9999px

Cards:
- Default: 12px
- Prominent: 16px

Inputs:
- Default: 8px
- Large: 12px

Avatars:
- Always: 9999px (circular)

Chips/Badges:
- Always: 9999px (pill)

Dialogs/Modals:
- Default: 16px
- Large: 20px

Progress bars:
- Always: 9999px (fully rounded ends)
```

### Consistency Rule

**When elements are nested, inner radius should be smaller than outer radius:**

```
Outer container: 16px radius
Inner element: 12px radius (outer - padding works as guide)

Formula: inner_radius = outer_radius - padding (minimum 4px)
```

---

## Shadows and Depth

### Shadow Philosophy

Shadows in Animal Crossing UI should be **minimal and subtle**. They exist only to create gentle separation, not dramatic depth. Think of shadows as soft pencil sketches, not harsh lighting.

### Shadow Scale

```
None (default):
  box-shadow: none;
  Use: Most elements, flat design preference

Small (sm):
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
  Use: Subtle elevation, hover states

Medium (md):
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.08);
  Use: Cards, dropdowns, light elevation

Large (lg):
  box-shadow: 0 8px 16px rgba(0, 0, 0, 0.10);
  Use: Modals, dialogs, significant elevation
```

### Shadow Rules

1. **Prefer borders over shadows** - A 2px border often creates cleaner separation
2. **Maximum opacity: 10%** - Shadows should be barely noticeable
3. **Warm shadow color** - Use `rgba(44, 62, 80, opacity)` instead of pure black
4. **No multiple shadows** - One shadow per element maximum
5. **No inset shadows** - They feel depressed and sad

### Elevation Strategy

Instead of complex shadow systems, use:

```
Level 0 (Base):     Background color, no shadow
Level 1 (Surface):  Surface color, optional 2px border
Level 2 (Elevated): Surface color, small shadow OR border
Level 3 (Modal):    Surface color, medium shadow
```

---

## Animation Guidelines

### Animation Philosophy

Animations should feel like gentle movements in nature - a leaf floating, a flower swaying, or waves lapping at the shore. Never jarring, never demanding attention.

### Timing

```
Instant:        0ms       - Immediate feedback (color changes)
Fast:           100ms     - Quick micro-interactions
Standard:       200ms     - Default for most transitions (RECOMMENDED)
Relaxed:        300ms     - Deliberate movements
Slow:           500ms     - Entrance animations, modals
```

**Default duration: 200ms** - This is the sweet spot for feeling responsive yet smooth.

### Easing Functions

```
Standard (default):
  ease-out or cubic-bezier(0.0, 0.0, 0.2, 1.0)
  Use: Most animations, elements entering

Enter:
  ease-out or cubic-bezier(0.0, 0.0, 0.2, 1.0)
  Use: Elements appearing

Exit:
  ease-in or cubic-bezier(0.4, 0.0, 1.0, 1.0)
  Use: Elements disappearing

Bounce (subtle):
  cubic-bezier(0.175, 0.885, 0.32, 1.1)
  Use: Playful feedback, celebrations (use sparingly)
```

### Animation Types

#### Allowed Animations

```
Fade:
  opacity: 0 → 1 (or reverse)
  Duration: 200ms
  Use: Appearing/disappearing content

Scale (subtle):
  transform: scale(0.95) → scale(1.0)
  Duration: 200ms
  Use: Dialogs, popovers, press feedback

Slide:
  transform: translateY(8px) → translateY(0)
  Duration: 200ms
  Use: Dropdowns, panels, page transitions

Color shift:
  background-color transition
  Duration: 150ms
  Use: Hover states, selection changes
```

#### Forbidden Animations

```
NEVER USE:
- Shake/vibrate effects
- Rotation more than 5 degrees
- Scale more than 1.05x
- Bounce with amplitude > 5%
- Flash/blink effects
- 3D transforms (rotateX, rotateY)
- Duration longer than 500ms (except special cases)
```

### Interaction Feedback

```
Hover:
  - Subtle background color change
  - Optional: scale(1.02) for buttons
  - Duration: 150ms

Press/Active:
  - Slightly darker background
  - Optional: scale(0.98)
  - Duration: 100ms

Focus:
  - Border color change to primary
  - Optional: subtle glow (box-shadow)
  - Duration: 150ms

Disabled:
  - 50% opacity
  - No transitions
  - Cursor: not-allowed
```

### Page Transitions

```
Recommended transitions:
1. Fade (simplest, always works)
2. Slide left/right (for navigation hierarchies)
3. Slide up (for modals, sheets)

Parameters:
  Duration: 300ms
  Easing: ease-out
  Overlap: Previous page fades as new page enters
```

---

## Component Patterns

### Buttons

```
Structure:
  [padding: 12px 16px]
  [border-radius: 12px]
  [font-weight: 600]
  [font-size: 14-16px]

Variants:
  Primary:   Filled with primary color, contrasting text
  Secondary: Bordered, primary color border and text
  Ghost:     No background, subtle hover state
  Danger:    Error color for destructive actions

States:
  Default:   Base styles
  Hover:     Slightly darker/lighter background
  Active:    More pronounced color change, optional scale(0.98)
  Disabled:  50% opacity, no interactions
  Loading:   Show spinner, disable interactions
```

### Cards

```
Structure:
  [padding: 16px]
  [border-radius: 12-16px]
  [background: surface color]
  [border: 2px solid border color]

Variants:
  Flat:      No border, relies on background contrast
  Outlined:  Border, no shadow
  Elevated:  Optional subtle shadow

Content spacing:
  Title to content: 12px
  Content sections: 16px
  Card to card: 16px
```

### Form Inputs

```
Structure:
  [padding: 12px 16px]
  [border-radius: 8px]
  [border: 2px solid border color]
  [font-size: 16px] (prevents zoom on mobile)

States:
  Default:   Border color normal
  Focus:     Border color primary, optional subtle glow
  Error:     Border color error
  Disabled:  Background slightly darker, 50% opacity text

Labels:
  Position: Above input
  Spacing: 8px below label
  Font: Label medium, secondary text color
```

### Lists

```
List items:
  [padding: 12px 16px]
  [border-bottom: 1px or 2px solid border color]
  
Structure:
  [Leading widget] [Title/Subtitle column] [Trailing widget]
  
Leading: 40-48px width, centered
Trailing: Auto width, centered
Gap between elements: 12px
```

### Navigation

```
Bottom navigation:
  Height: 64-72px
  Items: 3-5 maximum
  Icon size: 24px
  Label size: 12px
  Active indicator: Color change, optional background pill

Side navigation:
  Width: 240-280px
  Item height: 48px
  Indent for hierarchy: 16px per level
  Active indicator: Background color change, left border optional
```

### Dialogs/Modals

```
Structure:
  [padding: 24px]
  [border-radius: 16-20px]
  [max-width: 400px typical, 600px max]
  
Overlay:
  Background: rgba(0, 0, 0, 0.5)
  Click to dismiss: Optional
  
Animation:
  Enter: Fade + scale(0.95 → 1.0), 200ms
  Exit: Fade + scale(1.0 → 0.95), 150ms

Content structure:
  Title (optional)
  Body content
  Actions (right-aligned or full-width)
```

---

## Anti-Patterns

### Visual Anti-Patterns

```
AVOID:

1. Sharp corners
   Wrong: border-radius: 0
   Right: border-radius: 8px minimum

2. Pure black or white
   Wrong: #000000, #FFFFFF
   Right: #2C3E50, #FFFAF0

3. High saturation colors
   Wrong: #FF0000, #00FF00
   Right: #F5A5A5, #98D4A1

4. Heavy shadows
   Wrong: box-shadow: 0 10px 30px rgba(0,0,0,0.3)
   Right: box-shadow: 0 4px 8px rgba(44,62,80,0.08)

5. Gradients on UI elements
   Wrong: background: linear-gradient(...)
   Right: background: solid-color

6. Thin fonts
   Wrong: font-weight: 100, 200, 300
   Right: font-weight: 400, 500, 600, 700

7. Cramped spacing
   Wrong: padding: 4px, margin: 2px
   Right: padding: 12px minimum, margin: 8px minimum
```

### Interaction Anti-Patterns

```
AVOID:

1. Abrupt state changes
   Wrong: Instant color/visibility change
   Right: 150-200ms transition

2. Aggressive animations
   Wrong: Shake, bounce, flash
   Right: Subtle fade, gentle scale

3. Long animations
   Wrong: 1000ms+ transitions
   Right: 200-300ms maximum for most

4. Blocking interactions
   Wrong: User waits for animation to complete
   Right: Animations don't prevent interaction

5. Missing feedback
   Wrong: No visible change on interaction
   Right: Always provide visual feedback
```

### Layout Anti-Patterns

```
AVOID:

1. Content touching edges
   Wrong: No margin from screen edge
   Right: 16px minimum margin

2. Inconsistent spacing
   Wrong: Random spacing values
   Right: Use spacing scale consistently

3. Overcrowded interfaces
   Wrong: Too many elements visible at once
   Right: Group, hide, or paginate content

4. Tiny touch targets
   Wrong: Less than 44px touch area
   Right: Minimum 44px x 44px touch target

5. Missing empty states
   Wrong: Blank screen when no data
   Right: Friendly message with guidance
```

---

## Accessibility

### Color Contrast

```
Minimum requirements:
- Normal text: 4.5:1 contrast ratio
- Large text (18px+): 3:1 contrast ratio
- UI components: 3:1 contrast ratio

Testing tools:
- WebAIM Contrast Checker
- Stark (Figma plugin)
- Built-in dev tools
```

### Touch Targets

```
Minimum touch target: 44px x 44px
Recommended: 48px x 48px
Spacing between targets: 8px minimum
```

### Motion Sensitivity

```
Respect user preferences:
- Check prefers-reduced-motion media query
- Provide option to disable animations
- Fallback: instant transitions, no motion

@media (prefers-reduced-motion: reduce) {
  * {
    animation: none !important;
    transition: none !important;
  }
}
```

### Focus States

```
All interactive elements must have visible focus:
- Border color change: Primary color
- Optional: Subtle box-shadow/glow
- Never remove focus outline without replacement

Focus should be:
- Visible against all backgrounds
- Consistent across all elements
- Not relying solely on color
```

### Screen Readers

```
Requirements:
- All images have alt text
- Form inputs have labels
- Buttons have descriptive text
- Landmarks for navigation
- Logical heading hierarchy
```

---

## Responsive Design

### Breakpoints

```
Mobile:  < 600px   (default, design mobile-first)
Tablet:  600px - 1200px
Desktop: > 1200px
```

### Responsive Behavior

```
Typography:
- Mobile: Base size (16px)
- Tablet: +1-2px for headlines
- Desktop: +2-4px for headlines

Spacing:
- Mobile: Base spacing
- Tablet: +25% spacing
- Desktop: +50% spacing

Layout:
- Mobile: Single column
- Tablet: 2 columns where appropriate
- Desktop: Multi-column with sidebar

Touch vs Mouse:
- Mobile/Tablet: Larger touch targets
- Desktop: Can use smaller targets, hover states
```

### Container Strategy

```
Mobile: Full-width with 16px padding
Tablet: Full-width with 24px padding
Desktop: Max-width container (1200px) centered

Content max-widths:
- Reading content: 700px
- Forms: 500px
- Cards: 400px individual
```

---

## Implementation Checklist

### Before Starting

- [ ] Choose a rounded font family
- [ ] Define theme colors (all 10+ required colors)
- [ ] Set up spacing scale (8px base)
- [ ] Set up border radius scale
- [ ] Define animation timing/easing constants

### For Each Component

- [ ] Uses rounded corners (8px minimum)
- [ ] Uses theme colors (no hardcoded colors)
- [ ] Uses spacing scale (no arbitrary values)
- [ ] Has hover/focus/active states
- [ ] Has disabled state
- [ ] Animations are 200ms, ease-out
- [ ] Touch target is 44px minimum
- [ ] Contrast ratio meets 4.5:1
- [ ] Works with reduced motion preference

### For Each Screen

- [ ] Has appropriate padding from edges
- [ ] Uses consistent spacing throughout
- [ ] Has empty state handling
- [ ] Has loading state handling
- [ ] Has error state handling
- [ ] Is responsive across breakpoints
- [ ] Has logical focus order

### Final Review

- [ ] No sharp corners anywhere
- [ ] No pure black or white
- [ ] No high saturation colors
- [ ] No heavy shadows
- [ ] No aggressive animations
- [ ] Consistent visual language throughout
- [ ] Feels warm, inviting, and playful

---

## Quick Reference Card

```
COLORS:
- Soft pastels, never neon
- Warm neutrals, never pure black/white
- 60-30-10 rule: 60% neutral, 30% primary, 10% accent

SPACING:
- Base unit: 8px
- Scale: 4, 8, 12, 16, 24, 32, 48, 64
- When in doubt, add more space

RADIUS:
- Minimum: 8px
- Default: 12px
- Never: 0px

ANIMATION:
- Duration: 200ms default
- Easing: ease-out default
- Never: shake, bounce, flash

TYPOGRAPHY:
- Font: Rounded sans-serif
- Weight: 400-700 only
- Size: 16px base

SHADOWS:
- Prefer borders
- Maximum opacity: 10%
- Color: Warm gray, not black
```

---

## Closing Thoughts

Animal Crossing UI is more than a design system - it's a philosophy of creating digital spaces that feel like home. Every decision, from the curve of a button corner to the duration of an animation, should contribute to an atmosphere of warmth and welcome.

Remember: **If it feels harsh, aggressive, or cold, it doesn't belong here.**

Design with empathy. Build with care. Create spaces where users want to stay.

---

*This document is living and will evolve as the design language matures. Contributions and discussions are welcome.*

**Version:** 1.0.0  
**Last Updated:** November 2025  
**License:** MIT
