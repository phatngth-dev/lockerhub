# LockSys Design Tokens

Status: Proposed. Writers extracted every token value below from DESIGN.md in the BMAD planning set (version 1.0, dated 2026-08-29). Writers restate the source values so the OpenPencil mockup task reads this file instead of opening the frozen source archive. Readers find the full source path in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md). Writers mark every token that DESIGN.md does not state as Unknown and invent no replacement value.

Governing standards: ISO 9241-210:2019 for human-centred design process and WCAG 2.2 for accessibility checks. DESIGN.md states a WCAG 2.1 AA contract. The SRS states the same target at NFR-024. Writers preserve the source target here and record the framework WCAG 2.2 check duty in the user guide. Writers claim no compliance from either statement.

Owner role: UI Designer (`docs/01-roles/ui-designer.md`).

## 1. Colour tokens

| Token | Value | Usage in DESIGN.md | Status |
|---|---|---|---|
| Primary | #1E40AF | Primary actions, navigation, links | Proposed |
| Primary Light | #3B82F6 | Hover states, secondary buttons | Proposed |
| Primary Dark | #1E3A8A | Active states, focus indicators | Proposed |
| Secondary | #059669 | Success states, positive indicators | Proposed |
| Secondary Light | #10B981 | Success hover states | Proposed |
| Accent | #7C3AED | Highlights, badges, notifications | Proposed |
| Neutral 50 | #F9FAFB | Backgrounds | Proposed |
| Neutral 100 | #F3F4F6 | Card backgrounds | Proposed |
| Neutral 200 | #E5E7EB | Borders, dividers | Proposed |
| Neutral 300 | #D1D5DB | Disabled states | Proposed |
| Neutral 500 | #6B7280 | Secondary text | Proposed |
| Neutral 700 | #374151 | Primary text | Proposed |
| Neutral 900 | #111827 | Headings | Proposed |
| Error | #DC2626 | Error states, destructive actions | Proposed |
| Error Light | #FEE2E2 | Error backgrounds | Proposed |
| Warning | #D97706 | Warning states, caution | Proposed |
| Warning Light | #FEF3C7 | Warning backgrounds | Proposed |
| Info | #2563EB | Informational messages | Proposed |
| Info Light | #DBEAFE | Info backgrounds | Proposed |

Tokens the palette omits: Neutral 400, Neutral 600, and Neutral 800 carry no value in DESIGN.md. Status: Unknown. Dark mode colour tokens: Unknown. Writers invent no step for the missing neutral values in the mockups. The mockup task uses only the stated steps or escalates the gap to the UI Designer.

## 2. Typography tokens

| Token | Font | Size | Weight | Line height | Status |
|---|---|---|---|---|---|
| Heading 1 | Inter | 32px | 700 | 40px | Proposed |
| Heading 2 | Inter | 24px | 600 | 32px | Proposed |
| Heading 3 | Inter | 20px | 600 | 28px | Proposed |
| Heading 4 | Inter | 16px | 600 | 24px | Proposed |
| Body Large | Inter | 16px | 400 | 24px | Proposed |
| Body | Inter | 14px | 400 | 20px | Proposed |
| Body Small | Inter | 12px | 400 | 16px | Proposed |
| Caption | Inter | 11px | 400 | 16px | Proposed |
| Code | JetBrains Mono | 14px | 400 | 20px | Proposed |

Fallback font stack: Unknown in DESIGN.md. Letter spacing: Unknown in DESIGN.md. Font loading and subsetting rules: Unknown in DESIGN.md. Writers use Inter and JetBrains Mono as named and record any fallback choice the mockup task makes as an Assumption in the mockup README.

## 3. Spacing tokens

| Token | Value | Status |
|---|---|---|
| spacing-0 | 0px | Proposed |
| spacing-1 | 4px | Proposed |
| spacing-2 | 8px | Proposed |
| spacing-3 | 12px | Proposed |
| spacing-4 | 16px | Proposed |
| spacing-5 | 20px | Proposed |
| spacing-6 | 24px | Proposed |
| spacing-8 | 32px | Proposed |
| spacing-10 | 40px | Proposed |
| spacing-12 | 48px | Proposed |
| spacing-16 | 64px | Proposed |

The scale follows an 8px grid in DESIGN.md and steps at 4px for spacing-1. Step names spacing-7, spacing-9, spacing-11, spacing-13, spacing-14, and spacing-15 carry no value in DESIGN.md. Status: Unknown.

## 4. Radius, shadow, and breakpoint tokens

| Token | Value | Status |
|---|---|---|
| radius-sm | 4px | Proposed |
| radius-md | 6px | Proposed |
| radius-lg | 8px | Proposed |
| radius-xl | 12px | Proposed |
| radius-2xl | 16px | Proposed |
| radius-full | 9999px | Proposed |
| shadow-sm | 0 1px 2px rgba(0,0,0,0.05) | Proposed |
| shadow-md | 0 4px 6px rgba(0,0,0,0.1) | Proposed |
| shadow-lg | 0 10px 15px rgba(0,0,0,0.1) | Proposed |
| shadow-xl | 0 20px 25px rgba(0,0,0,0.15) | Proposed |
| breakpoint mobile | 320px | Proposed |
| breakpoint tablet | 768px | Proposed |
| breakpoint desktop | 1024px | Proposed |
| breakpoint desktop-xl | 1440px | Proposed |

Border width tokens beyond the 2px focus outline in the component specs: Unknown in DESIGN.md. Z-index tokens: Unknown in DESIGN.md. Opacity tokens beyond the 70 percent loading button and 50 percent modal overlay in DESIGN.md: Unknown in DESIGN.md.

## 5. Motion tokens

DESIGN.md states no duration or easing tokens. Status: Unknown. Section 4 of EXPERIENCE.md in the BMAD planning set states transition durations (page 200ms, modal open 150ms, modal close 100ms, dropdown 100ms, toast 300ms, skeleton shimmer 1.5s) and the reduced-motion rule. Writers cite EXPERIENCE.md for motion behaviour and record the token gap here so the mockup task does not treat EXPERIENCE values as DESIGN.md tokens.

## 6. Component tokens the mockups consume

DESIGN.md Section 2 states component state styling. Writers restate the load-bearing values for the OpenPencil task:

| Component | Key token values in DESIGN.md | Status |
|---|---|---|
| Button | Primary #1E40AF default, Primary Light #3B82F6 hover, Primary Dark #1E3A8A active, 2px solid #3B82F6 focus border, Neutral 200 background with Neutral 500 text when disabled. Sizes: small 32px height, medium 40px, large 48px. Minimum touch target 44x44px on mobile. | Proposed |
| Text input | White background, Neutral 200 border default, Neutral 300 on hover, Primary border and label on focus, Error border and label on error, Neutral 100 background when disabled. | Proposed |
| Card | White background, Neutral 200 border, shadow-sm default and shadow-md on hover or interactive states. | Proposed |
| Modal | White background, black overlay at 50 percent opacity, focus trap, Escape closes, focus returns to the trigger. | Proposed |
| Error banner | Error Light #FEE2E2 with Error left border for errors, Warning Light #FEF3C7 with Warning left border for warnings, Neutral 100 with Secondary left border for success, Info Light #DBEAFE with Info left border for information. | Proposed |
| Loading and skeleton | Neutral 200 skeleton background with shimmer, spinner rotation 1s linear. | Proposed |
| Navigation | Desktop bar draws the Logo, five destinations (Dashboard, Facilities, Lockers, Users, Settings), and a user icon entry. Mobile bar draws a hamburger button and the LockSys label. The navigation landmark carries role `navigation` and `aria-label="Main navigation"`. The hamburger button carries `aria-expanded` and `aria-controls`. The active destination carries `aria-current="page"`. DESIGN.md states no active or hover visual values for Navigation. Status for active and hover visual values: Unknown. | Proposed |

The Navigation row traces to DESIGN.md Section 2, Navigation subsection. Writers keep every value the source does not state as Unknown.

Icon set and icon size tokens: Unknown in DESIGN.md. The EXPERIENCE screen inventory and the DESIGN component specs use status colour dots and emoji-free text labels in most places, and the mockup task records any icon choice as an Assumption.

## 7. Contrast pairs DESIGN.md states

| Element | Foreground | Background | Ratio in source | Requirement in source | Status |
|---|---|---|---|---|---|
| Body text | Neutral 700 #374151 | White #FFFFFF | 10.4:1 | At least 4.5:1 | Proposed |
| Secondary text | Neutral 500 #6B7280 | White #FFFFFF | 5.9:1 | At least 4.5:1 | Proposed |
| Primary button | White #FFFFFF | Primary #1E40AF | 8.6:1 | At least 4.5:1 | Proposed |
| Error text | Error #DC2626 | White #FFFFFF | 5.6:1 | At least 4.5:1 | Proposed |
| Link text | Primary #1E40AF | White #FFFFFF | 8.6:1 | At least 4.5:1 | Proposed |
| Input border | Neutral 200 #E5E7EB | White #FFFFFF | 1.5:1 | At least 3:1 for UI components, flagged in source as needing the focus state | Proposed |
| Focus indicator | Primary #3B82F6 | White #FFFFFF | 5.0:1 | At least 3:1 | Proposed |

Writers copy the ratios from DESIGN.md Section 3 and claim no measured result. The input border row fails the stated 3:1 requirement in the source itself. The keyboard, touch target, and screen reader checklists in DESIGN.md Section 3 carry unchecked boxes in the source. Writers treat every checklist item as Not run until a test record exists.

## 8. Use in the OpenPencil mockup task

The mockup task builds frames M1 to M12 in [screens-reference.md](screens-reference.md). Writers direct the UI Designer to apply Sections 1 to 6 of this file to every frame, to use the Heading, Body, and Caption tokens for the text hierarchy, to keep touch targets at 44x44px on kiosk and mobile patterns, and to record each Unknown token the task must work around in `docs/mockup/README.md` as an Assumption. Writers require the mockup task to call `list_documents` and `get_authoring_reference` before any render call, per the design spec Section 11.

## Traceability and status note

Writers trace every value in Sections 1 to 4 and 6 to 7 to Sections 1 to 3 of DESIGN.md in the BMAD planning set. Writers trace motion values to Section 4 of EXPERIENCE.md in the BMAD planning set. Writers mark each token Proposed because DESIGN.md is a design source and no built interface evidences the values. Writers record token approval as Unknown. No approver or approval date exists in the sources for this restatement.
