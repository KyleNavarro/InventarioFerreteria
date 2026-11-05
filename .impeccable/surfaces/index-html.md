---
version: 1
slug: "index-html"
primary_target: "index.html"
related_targets: []
---

# AppInventory — app shell (index.html)

Scope: the whole single-file app (Vender, Inventario, Servicios, Compras, Caja menor, Cruce de caja, Reportes, Ajustes/Copia). Visitor mode: Operate.

Audience/job: owner alone at the counter PC (mouse + keyboard, fluorescent daylight), selling fast between customers; closing the drawer at day end; checking weekly/monthly profit.
Confirmed: app opens on Vender with the day summary beside it; product lookup by typed name only (no barcode); Spanish; COP; data local (IndexedDB) with JSON backup.

## Direction contract

THESIS: Every product is a kárdex card: no stock moves without a line that says why. Refuses the category default of a white POS with a blue sidebar and KPI tiles.

OWN-WORLD: Visible-record kárdex cabinet. Shell in cabinet steel green (#2c3d3a) with index-tab navigation; work surfaces on buff card stock (#fbf8ef) over a cool office ground (#e4e7e1); blue-black ink (#1f2a44). Entradas in ledger blue (#1f5fae), salidas/faltantes in ledger red (#b3261e). Bahnschrift (DIN forms) for headings, column heads and all figures, tabular; Segoe UI for body. Hairline rules, square-ish 4px corners, no glass, no gradients.

STORY: The owner types a name, presses Enter, sets quantity, cobra, and the next sale is already waiting. They trust the numbers because each product shows its movement history and each cash figure shows its sources.

FIRST VIEWPORT: Steel top bar (AppInventory, date, backup state). Index tabs, "Vender" active. Left ~62%: search with lupa (autofocus), results with stock signals, sale lines table, payment segmented control, total in large Bahnschrift numerals, primary "Cobrar" button bottom-right of the column. Right ~38%: "Hoy" summary as a ruled statement (ventas, efectivo esperado, transferencias, ganancia), stock-bajo list, today's sales with anular.

FORM: Kárdex (visible-record stock cards), my top-ranked grounded candidate (#1), user-chosen pick over the roll; seed key 2e60d089. Signature move: the kárdex signal — a colored sliding clip on each product row's visible edge whose position and color encode stock against its minimum (verde disponible, ámbar bajo, rojo agotado), identical in search results, inventory, and the summary. Raises kept from the round: next sale preloaded after cobrar; hierarchy by scale for totals; color only where money or state lives; fixed stock-state vocabulary.

FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance

Unresolved: none blocking. Build path: code-led (no image generation available).
