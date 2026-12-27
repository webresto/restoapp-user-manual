# 📊 Orders Report

The **Orders Report** summarizes order volume, status outcomes, and revenue for a selected period, grouped by order source (`orderedOnPlatform` / [Sales Channels](sales-channels.md)).

Path: **Sidebar → Reports → Orders Report** (`/admin/orders-report`)

---

## 📅 Period selection

Use the **`‹` / `›`** arrows to step between months, or pick a custom **From / To** date range and click **Apply** (and **`↺`** to reload live figures).

---

## 📈 Summary table

Each row represents an order platform (`web`, `mobile-app`, `telegram`, etc., matching keys and runtime platforms configured in [Sales Channels](sales-channels.md)), with an aggregated **Total** row at the bottom.

![Orders Report](screenshots/orders_report.png)
*Figure 1: Orders Report broken down by platform and order status.*

| Column | Description |
|--------|-------------|
| **Platform** | Order source (`orderedOnPlatform`), or `—` when unset |
| **Total** | Total orders placed in the selected range |
| **Revenue** | Aggregated order revenue |
| **Ordered** | Confirmed orders awaiting preparation (`ORDER`) |
| **Cooking** | Orders currently in kitchen preparation (`COOKING`) |
| **On the way** | Orders dispatched with a courier (`ON_THE_WAY`) |
| **Done** | Completed orders (`DONE`) |
| **Rejected** | Cancelled / rejected orders (`REJECT`) |
