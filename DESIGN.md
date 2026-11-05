---
name: AppInventory
description: A visible-record kárdex cabinet for one hardware-store counter, where every stock and cash figure shows its cause.
colors:
  ledger-blue: "#1f5fae"
  ledger-blue-deep: "#184c8d"
  ledger-blue-wash: "#e3ecf8"
  ledger-red: "#b3261e"
  ledger-red-wash: "#f8e4e1"
  signal-ok: "#2f7d4f"
  signal-low: "#d39a00"
  signal-out: "#c0352b"
  ok-ink: "#25643f"
  low-ink: "#7d5800"
  out-ink: "#a32a21"
  low-wash: "#fbf0d2"
  steel: "#2c3d3a"
  steel-2: "#3a4f4a"
  steel-3: "#4b625c"
  steel-ink: "#eef3ee"
  steel-muted: "#b7c7c1"
  ground: "#e4e7e1"
  card: "#fbf8ef"
  card-2: "#f2eee1"
  paper-white: "#fffdf7"
  ink: "#1f2a44"
  ink-2: "#47506b"
  ink-3: "#5f6783"
  rule: "#d5dbe5"
  rule-strong: "#a9b8cf"
typography:
  display:
    fontFamily: "Bahnschrift, DIN Alternate, DIN 2014, Barlow, Roboto Condensed, Arial Narrow, sans-serif"
    fontSize: "2.875rem"
    fontWeight: 600
    lineHeight: 1
    letterSpacing: "-0.02em"
    fontFeature: "tnum"
  headline:
    fontFamily: "Bahnschrift, DIN Alternate, DIN 2014, Barlow, Roboto Condensed, Arial Narrow, sans-serif"
    fontSize: "2rem"
    fontWeight: 600
    lineHeight: 1
    letterSpacing: "-0.015em"
    fontFeature: "tnum"
  title:
    fontFamily: "Bahnschrift, DIN Alternate, DIN 2014, Barlow, Roboto Condensed, Arial Narrow, sans-serif"
    fontSize: "1.3125rem"
    fontWeight: 600
    lineHeight: 1.15
    letterSpacing: "-0.005em"
  figure:
    fontFamily: "Bahnschrift, DIN Alternate, DIN 2014, Barlow, Roboto Condensed, Arial Narrow, sans-serif"
    fontSize: "1.0625rem"
    fontWeight: 500
    lineHeight: 1
    fontFeature: "tnum"
  body:
    fontFamily: "Segoe UI, system-ui, -apple-system, Roboto, Helvetica Neue, Arial, sans-serif"
    fontSize: "15px"
    fontWeight: 400
    lineHeight: 1.45
  label:
    fontFamily: "Bahnschrift, DIN Alternate, DIN 2014, Barlow, Roboto Condensed, Arial Narrow, sans-serif"
    fontSize: "0.75rem"
    fontWeight: 600
    lineHeight: 1.2
    letterSpacing: "0.06em"
  field-label:
    fontFamily: "Bahnschrift, DIN Alternate, DIN 2014, Barlow, Roboto Condensed, Arial Narrow, sans-serif"
    fontSize: "0.8125rem"
    fontWeight: 500
    lineHeight: 1.2
    letterSpacing: "0.02em"
rounded:
  clip: "2px"
  tag: "3px"
  control: "5px"
  search: "6px"
  panel: "7px"
  dialog: "8px"
spacing:
  xs: "4px"
  sm: "8px"
  md: "12px"
  lg: "16px"
  xl: "20px"
  page: "24px"
components:
  button-primary:
    backgroundColor: "{colors.ledger-blue}"
    textColor: "#ffffff"
    rounded: "{rounded.control}"
    padding: "0 14px"
    height: "38px"
  button-primary-hover:
    backgroundColor: "{colors.ledger-blue-deep}"
  button-primary-big:
    backgroundColor: "{colors.ledger-blue}"
    textColor: "#ffffff"
    typography: "{typography.title}"
    rounded: "{rounded.control}"
    padding: "0 24px"
    height: "54px"
  button-secondary:
    backgroundColor: "{colors.paper-white}"
    textColor: "{colors.ink}"
    rounded: "{rounded.control}"
    padding: "0 14px"
    height: "38px"
  button-danger-solid:
    backgroundColor: "{colors.ledger-red}"
    textColor: "#ffffff"
    rounded: "{rounded.control}"
    padding: "0 14px"
    height: "38px"
  input:
    backgroundColor: "{colors.paper-white}"
    textColor: "{colors.ink}"
    rounded: "{rounded.control}"
    padding: "0 10px"
    height: "38px"
  search:
    backgroundColor: "{colors.paper-white}"
    textColor: "{colors.ink}"
    rounded: "{rounded.search}"
    padding: "0 14px 0 42px"
    height: "46px"
  tab:
    backgroundColor: "{colors.steel-2}"
    textColor: "{colors.steel-muted}"
    padding: "9px 16px 10px"
  tab-active:
    backgroundColor: "{colors.ground}"
    textColor: "{colors.ink}"
  segment-selected:
    backgroundColor: "{colors.steel}"
    textColor: "{colors.steel-ink}"
    height: "34px"
  panel:
    backgroundColor: "{colors.card}"
    textColor: "{colors.ink}"
    rounded: "{rounded.panel}"
    padding: "18px 20px 20px"
  tag:
    backgroundColor: "{colors.card-2}"
    textColor: "{colors.ink-2}"
    rounded: "{rounded.tag}"
    padding: "0 7px"
    height: "20px"
  kardex-signal:
    width: "40px"
    height: "16px"
    rounded: "{rounded.clip}"
  toast:
    backgroundColor: "{colors.steel}"
    textColor: "{colors.steel-ink}"
    rounded: "{rounded.panel}"
    padding: "12px 16px"
---

# Design System: AppInventory

## Overview

**Creative North Star: "The Kárdex Cabinet"**

AppInventory is a visible-record card cabinet set on a counter PC. The shell is the cabinet itself, cabinet-steel green with index tabs along its lower edge; everything the owner works on is a buff card pulled out of it and laid on a cool office ground. Each card is written in blue-black ink, ruled like a ledger, and every figure on it is set in DIN forms with tabular digits so columns of pesos and quantities line up the way they would on a printed stock card.

The system is dense and quiet. Most of the screen is ink on card; color is spent only where money or stock state lives: ledger blue for entradas and the one primary action, ledger red for salidas, faltantes and negative results, and a fixed green/amber/red vocabulary for Disponible/Bajo/Agotado. Hierarchy comes from scale and rules, not from color or decoration: the sale total is the largest thing on screen, a statement total sits under a 2px ink rule, and ordinary rows are separated by hairlines.

The recurring signature is the kárdex signal, a small colored clip that slides along a short track with a tick at the minimum, leading every product row wherever a product appears. Its companion is the ruled statement, a +/−/= column of figures that shows where every cash and profit number comes from. No gradients, no glass.

**Key Characteristics:**
- Steel cabinet shell with index-tab navigation; buff card panels on a cool green-grey ground.
- Bahnschrift (DIN) for headings, column heads and every figure, always tabular; Segoe UI for prose.
- Color only where money or state lives.
- Hairline row rules, 2px ink rules for heads and totals.
- The kárdex signal leads every product row; the ruled +/−/= statement explains every computed figure.
- Small, square-ish corners (2-8px) and soft, low shadows.

## Colors

A muted office palette (steel, buff, blue-black ink) carrying two ledger inks and one fixed three-state signal set.

### Primary
- **Ledger Blue** (`ledger-blue`): entradas in the kárdex, the primary action (Cobrar, Guardar), focus rings, caret, link text, the active tab icon and report chart bars. Hovers to **Deep Ledger Blue** (`ledger-blue-deep`). **Blue Wash** (`ledger-blue-wash`) marks the active picker option, the transferencia tag and the post-action flash.

### Secondary
- **Ledger Red** (`ledger-red`): salidas in the kárdex, destructive actions, the strike-through on voided sales and the faint red column rules of the movement table. **Red Wash** (`ledger-red-wash`) backs error notices, the anulada tag and delete hovers.

### Tertiary (stock state)
- **Signal Green / Amber / Red** (`signal-ok`, `signal-low`, `signal-out`): fill of the kárdex signal clip, the backup-state dot, and negative chart bars. Saturated, used only on small solid marks.
- **State Inks** (`ok-ink`, `low-ink`, `out-ink`): darker text versions of the same three states for words (Disponible, Bajo, Agotado), positive/negative differences and stock warnings, where the signal hues would fail contrast on card.
- **Low Wash** (`low-wash`): backup reminder notice and crédito tag.

### Neutral
- **Cabinet Steel** (`steel`, `steel-2`, `steel-3`): top bar, inactive tabs and their hover, selected segment, toasts, and the current-period chart bar. `steel-ink` and `steel-muted` are the text colors on steel.
- **Office Ground** (`ground`): page background; also the active tab, so the tab reads as continuous with the work area.
- **Card Stock** (`card`, `card-2`): panels and sheets; `card-2` for sheet headers/footers, ghost hovers and neutral tags.
- **Paper White** (`paper-white`): writable surfaces: inputs, search, secondary buttons, segmented controls, the picker list.
- **Blue-Black Ink** (`ink`, `ink-2`, `ink-3`): text in three steps (primary, labels and column heads, secondary notes); `ink` also draws the 2px structural rules.
- **Rules** (`rule`, `rule-strong`): `rule` for hairline row separators and panel borders; `rule-strong` for control borders, the signal track and dashed empty states.

### Named Rules
**The Money-or-State Rule.** Color appears only where money or stock state lives. Labels, headings, chrome and empty states stay in ink and steel.

**The Two Inks Rule.** Blue means in, red means out, everywhere: kárdex entradas/salidas, statement results, payment tags. Never swap them, never use red for decoration.

**The Fixed Vocabulary Rule.** Stock state has exactly three words and three colors: Disponible (green), Bajo (amber), Agotado (red). Solid marks use the signal hues; words use the state inks.

## Typography

**Form Font:** Bahnschrift (with DIN Alternate, DIN 2014, Barlow, Roboto Condensed, Arial Narrow)
**Body Font:** Segoe UI (with system-ui, -apple-system, Roboto, Helvetica Neue, Arial)

**Character:** Bahnschrift is the DIN face of printed forms and stock cards; Segoe UI is the plain Windows reading voice. Both are local system faces by design: the app is one offline HTML file and its target is the owner's Windows counter PC, so no font is fetched or embedded.

### Hierarchy
- **Display** (600, 2.875rem, 1; 2.25rem under 640px): the running sale total only.
- **Headline** (600, 2rem, 1): the large result of a ruled statement (Ganancia de hoy, Ganancia bruta/neta).
- **Title** (600, 1.3125rem, 1.15): panel headings; 1.0625rem for sub-panel and section headings, 1.375rem in sheet headers.
- **Figure** (500, 1.0625rem, 1, tabular): statement values and figure cells; 1.375rem at a statement total.
- **Body** (400, 15px, 1.45): product names, row text, notes and dialog prose.
- **Label** (600, 0.75rem, 0.06em, uppercase): table column heads and kárdex card field names; the same treatment at 0.8125rem/500 labels the sale total.
- **Field label** (500, 0.8125rem, 0.02em, sentence case): form-field labels.

### Named Rules
**The Form Face Rule.** Every number, column head and heading is set in the form face with tabular numerals. Prose and product names stay in the body face.

**The Scale Not Color Rule.** The importance of a figure is shown by size and by the rule above it, never by tinting it, unless it is negative.

## Layout

A centered work area capped at 1440px with 24px page padding (16px under 640px). The Vender screen is a two-column split, roughly 1.7fr work column to a 330px-minimum side column, with 20px gutters; side columns stack panels with 20px gaps. Reportes uses a 1fr / 1.25fr statement-and-chart split. Both collapse to one column under 1080px.

Under 640px, tabs wrap into a grid of pills without icons, the date leaves the top bar, and the sales-lines and inventory tables reflow into stacked row cards with the signal still leading. Forms use an auto-fit grid of 160px-minimum fields with 12px gaps. Rhythm runs on 4/8/12/16/20/24px; panels pad 18-20px, rows pad 8-9px vertically.

Edit and kárdex views open as right-side sheets (540px, 760px wide variant) over a dimmed steel backdrop; confirmations are small centered dialogs (440px).

## Elevation & Depth

Depth is physical and shallow: card on ground, cabinet over cards. Panels carry a soft two-layer shadow plus a hairline border; floating layers (picker list, sheet, confirmation, toast) step up in blur and opacity. Nothing glows, nothing uses glass or gradients.

### Shadow Vocabulary
- **Card rest** (`box-shadow: 0 1px 2px rgba(31,42,68,.07), 0 6px 16px -6px rgba(31,42,68,.12)`): every panel.
- **Picker** (`box-shadow: 0 12px 32px -8px rgba(31,42,68,.28)`): the search results list.
- **Sheet** (`box-shadow: -12px 0 40px rgba(20,30,28,.25)`): right-side sheets.
- **Dialog** (`box-shadow: 0 24px 60px rgba(20,30,28,.35)`): confirmations.
- **Toast** (`box-shadow: 0 10px 30px -6px rgba(20,30,28,.45)`): steel toasts.
- **Clip** (`box-shadow: 0 1px 1.5px rgba(0,0,0,.28), inset 0 1px 0 rgba(255,255,255,.35)`): only the kárdex signal clip, so it reads as a physical slider on its track.

### Named Rules
**The Card-on-Ground Rule.** Work lives on card stock resting on the ground; steel is reserved for the cabinet (bar, tabs, selected segment, toasts). Never set a work surface in steel.

## Shapes

Square-ish and small. Controls use 5px corners, the main search and picker 6px, panels and toasts 7px, confirmations 8px, tags 3px, the signal clip 2px. Index tabs round only their top corners (7px) and sit flush on the ground. Structure is drawn with rules rather than boxes: 1px hairlines between rows, 2px ink lines under column heads, above totals and around the kárdex card. Empty states use a 1.5px dashed `rule-strong` border.

### Named Rules
**The Double Rule.** A 2px ink rule means "this is a head or a total": table heads, table footers, statement totals, the sale footer, the kárdex card. Hairlines separate everything else.

## Components

### Buttons
Plain, solid, and quick: 38px tall, 600 weight, 5px corners, a 1px press on active.
- **Primary:** ledger blue with white text; deepens on hover. One per view, on the act that records something (Cobrar, Guardar).
- **Big:** 54px, form face at 1.125rem, used for Cobrar at the foot of the sale column, with its key hint (F2) in a kbd.
- **Secondary:** paper white with a `rule-strong` border; border darkens to `ink-3` on hover.
- **Danger / Danger-solid:** red text with a pale red border, or solid ledger red for confirmed destruction.
- **Ghost and icon buttons:** transparent, picking up `card-2` on hover; delete icons turn red-wash on hover.
- **Focus:** a 2px ledger-blue outline offset 2px across the whole app.

### Index Tabs
- **Style:** form face 500 at 0.9375rem with a 17px line icon; steel-2 tabs with steel-muted text, hovering to steel-3.
- **Active:** takes the ground color and ink text at 600, with its icon turned ledger blue, so the selected card appears pulled out of the cabinet.
- **Mobile:** wrap into rounded pills, icons hidden.

### Segmented Control
Paper-white track with a 1px `rule-strong` border and 2px inset; the selected option is solid steel with steel-ink text. Used for payment method, inventory filters and report periods, with small counts in the form face.

### Inputs / Fields
- **Style:** paper white, 1px `rule-strong` border, 5px corners, 38px; numeric inputs right-aligned.
- **Focus:** border turns ledger blue with a 3px blue halo at 18%.
- **Error:** red border with a 3px red halo at 12%.
- **Search (lupa):** 46px, 1.5px border, 19px search icon inset left, 1.0625rem text; a 38px small variant for toolbars. Keyboard hints sit under it in small kbd chips.

### Panels (Cards)
- **Corner Style:** 7px.
- **Background:** card stock, 1px `rule` border, card-rest shadow.
- **Internal Padding:** 18px 20px 20px (14px 14px 16px on mobile); heading row with right-aligned meta or link.

### Tags
Form face 600 at 0.6875rem, uppercase, 0.05em tracking, 20px tall, 3px corners, tinted wash plus matching border. Payment tags: efectivo (green wash, ok-ink), transferencia (blue wash), crédito (low wash), anulada (red wash). Sample data carries a dashed transparent "Ejemplo" tag.

### Tables
Column heads in the label style over a 2px ink rule; rows on hairlines with a faint blue hover; numbers right-aligned and tabular; footers sit under a 2px ink rule. Voided rows fade to `ink-3` with a red strike-through.

### Kárdex Signal (signature)
A 40×16px mark that leads every product row: picker results, Inventario, Existencia baja, and the kárdex card's Existencia field. A 2px `rule-strong` track carries a 1px `ink-3` tick at one third of its length (the minimum); an 8×12px clip with 2px corners slides along it, positioned at stock ÷ (3 × minimum), clamped to the track, and filled with the signal color for its state. The clip eases into place over .35s. It is always paired with a state word in the state ink where space allows, and carries a title with the state and minimum.

### Ruled Statement (signature)
The shared device for Hoy, Cruce de caja, Caja menor and Reportes. Each row is an 18px operator column (+, −, = or blank in `ink-3`), a label in body text, and a right-aligned tabular figure. Rows sit on hairlines; a total row is introduced by a 2px ink rule with a 600 label and a 1.375rem figure, or the 2rem headline figure for the period's result. Negative results take `out-ink`; differences in Cruce de caja add a sobrante/faltante tag. Inputs inside a statement (saldo inicial, efectivo contado) sit inline in the figure column in the form face.

### Kárdex Card and Movement Table
The product sheet opens with a ruled four-column card (unidad, mínimo, costo, precio; entradas, salidas, existencia) between 2px ink rules, entradas in blue and salidas in red. Below it, the movement table separates Entrada, Salida and Saldo with faint red vertical rules, like a printed stock card.

### Toasts
Steel with steel-ink text, 7px corners, a check icon in pale green; errors in deep red. Bottom-right, stacked; full-width on mobile.

## Do's and Don'ts

### Do:
- **Do** lead every product row with the kárdex signal, in every view where a product is listed.
- **Do** show every computed cash or profit figure as a ruled +/−/= statement whose sources are visible.
- **Do** set every figure, column head and heading in Bahnschrift with tabular numerals.
- **Do** use ledger blue for entradas and ledger red for salidas and faltantes, without exception.
- **Do** mark heads and totals with a 2px ink rule and separate rows with 1px hairlines.
- **Do** keep work on card stock (#fbf8ef) over the ground and reserve steel for the shell, the selected segment and toasts.
- **Do** keep one primary blue button per view, on the act that records something.

### Don't:
- **Don't** add color to labels, headings or empty states; an icon takes color only from the action or state it belongs to.
- **Don't** invent stock states or recolor Disponible/Bajo/Agotado.
- **Don't** fetch or embed web fonts; the app must work offline as one file.
- **Don't** use gradients, glass or backdrop blur.
- **Don't** replace the statement with KPI tiles or the steel shell with a white POS and blue sidebar.
- **Don't** round corners beyond 8px.
