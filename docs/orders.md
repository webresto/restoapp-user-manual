# 📋 Order Management

The **Current Orders** workspace displays incoming orders in real time over a live Server-Sent Events (SSE) stream and lets operators inspect details and update order states in either **Stack** (table) or **Kanban** (columns) view.

Path: **Sidebar → Orders → Current Orders** (`/admin/order-kanban`)

> [!IMPORTANT]
> **Stack mode** is the primary high-volume view recommended for daily dispatch. You can switch between **Grid view** (Kanban) and **List view** (Stack) at the top right, and your preference is saved in the browser.

---

## 📚 "Stack" Mode & period selector

![Order lookup in Stack mode](screenshots/orders_stack.png)
*Figure 1: Current orders in Stack (list) mode with status filter counters and live stream badge.*

**Toolbar controls in RestoApp 2.5:**

- **Search** — instant filter by order ID / short ID, customer name, phone number, or comment.
- **Board period** — defaults to **Today** (since local midnight in the restaurant's configured timezone `TZ`), or switch to rolling windows of **1h / 3h / 6h / 12h / 24h**.
- **Live stream indicator** — confirms real-time SSE updates (with automatic background resync).
- **Status summary cards** — click any status card at the top to filter the list; click an order row to open the **Order Details popup** (items, modifiers, customer, delivery/pickup info, discounts, and status actions).

**Key table columns:** `ORDER ID` (short hash & UUID), `STATUS`, `CUSTOMER` (name & phone), `TOTAL` (amount & item count), `CREATED` (created & updated timestamps), and `COMMENT`.

---

## 🚀 Order flow & time validation

![Order lookup in Kanban mode](screenshots/orders_kanban.png)
*Figure 2: Order lifecycle columns in Kanban mode (columns can be collapsed/expanded individually; `Order` and `Done` start expanded by default).*

1. **Checkout (`CHECKOUT`)** — guest is completing checkout / payment.
2. **Order (`ORDER`)** — confirmed order awaiting preparation.
3. **Cooking (`COOKING`)** — kitchen is preparing the dishes.
4. **On the way (`ON_THE_WAY`)** — courier is delivering the order.
5. **Done (`DONE`)** — completed order.
6. **Rejected (`REJECT`)** — cancelled or rejected order.

> [!NOTE]
> In RestoApp 2.5, scheduled order times (`date`) are validated against the **restaurant's timezone (`TZ`)**, not the server OS clock. If a guest leaves a cart idle until the chosen order time has already passed, the expired timestamp is automatically cleared so stale pre-order times cannot reach the kitchen.

---

## 🧾 Order Logs Viewer (`Platform → Orders`)

For deep troubleshooting (promo calculations, payment callbacks, RMS delivery acknowledgments, or custom Node-RED hooks), open **Sidebar → Platform → Orders** (`/admin/model/order`) and click **Edit** on any order.

![Order Logs Viewer](screenshots/orders_logs_viewer.png)
*Figure 3: Built-in Order Logs Viewer in RestoApp 2.5 — level pills, module filter, search, and log download.*

The **Order logs** control provides:

- **Level filter pills** — toggle `Debug`, `Info`, `Warn`, and `Error` entries with live counts.
- **Module filter & text search** — isolate events from `core:order`, `core:promotion`, `core:checkout`, `rms:sync`, or payment adapters.
- **Download button** — exports the filtered order timeline as a `.txt` file for support analysis.
