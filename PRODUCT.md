# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Stack

Static: a single `index.html` (HTML + CSS + vanilla JavaScript), no server, no build step, no install. Opened by double-click in the browser. Data persisted in the browser with IndexedDB. Confirmed by the owner in the original brief.

## Users

The owner of a small hardware store (ferretería) in Colombia, working alone at the counter PC. They register sales between customers, record what the store's technician takes out for service jobs, note petty-cash withdrawals, enter supplier purchases, and close the cash drawer at the end of the day. Not a technical user; the business is small.

## Product Purpose

AppInventory replaces paper and memory with one place that knows how much of each product is on hand, what was sold, how it was paid, and how much the store actually earned per day, week, and month. Success: the owner can sell fast at the counter, close the drawer in a couple of minutes with the difference (sobrante/faltante) visible, and see weekly/monthly profit computed from what was entered day by day.

## Positioning

Built for one specific counter: hardware-store units (unidades, metros, centímetros, and others with decimals), a technician who consumes stock for services that are not sales, and a daily cash count split between efectivo and transferencia/bancos. No accounts, no subscription, no cloud.

## Operating Context

- Desktop PC at the counter, mouse and keyboard; customers waiting while a sale is entered.
- Sales are the most frequent action by far: selling must be one click away and the fastest flow in the app.
- Payment methods: efectivo, transferencia, or mixto.
- Daily ritual: cruce de caja (expected cash vs counted cash, bank movement of the day), then close the day.
- Money in COP, formatted `$ 1.234.567` with no decimals; quantities allow decimals (`2,5 m`).

## Capabilities and Constraints

- Inventory: name, unit of measure (Unidades, Metros, Centímetros, plus user-added units), stock, cost, sale price, low-stock minimum. Stock only changes through sales, services, purchases, or a reasoned adjustment.
- Search by product name (lupa), case- and accent-insensitive, reused in Ventas, Servicios, Compras.
- Ventas: multi-line sales, editable unit price, payment method, cost snapshot per line, void with stock return.
- Servicios: technician consumption that subtracts stock but is not a sale; optional charged value and payment method.
- Compras: supplier purchases add stock and update weighted-average cost; payment efectivo / banco / crédito.
- Caja menor: categorized cash withdrawals.
- Cruce de caja: daily expected cash, counted cash, difference, bank movement; immutable close that seeds next day's opening balance.
- Reportes: today / week / month / range; gross and net profit; cash vs transfer; bar chart; top products; CSV export.
- Backup: JSON export/import; reminder after 7 days without a backup. Data lives only in this browser on this PC; there is no multi-device sync.
- Spanish only.

## Brand Commitments

- Name: **AppInventory** (chosen by the owner).

## Evidence on Hand

None. No real product catalog, prices, logo, or photos were provided. The app ships five clearly labeled sample hardware products that can be deleted with one button; never present sample data as real.

## Product Principles

1. Selling is the main act: the fastest path in the app goes to a recorded sale.
2. Numbers must be trustworthy: every stock and cash change has a recorded cause.
3. Plain Spanish over accounting jargon; the owner should understand every screen without help.
4. Nothing extra: no feature that the daily routine of a small store does not use.
5. Data loss is the worst failure: make backups obvious and easy.
