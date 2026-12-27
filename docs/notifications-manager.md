# 🔔 Notifications Manager

In RestoApp 2.5, the **Notifications Manager** combines analytics, event-driven notification rules and templates, channel routing, manual dispatches, event testing, and full delivery history in a single four-tab workspace.

Path: **Sidebar → Notifications → Notifications** (`/admin/notifications-manager`)

---

## 📊 1. Dashboard

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/notifications_dashboard.en.annotate.yml" markdown="1">
![Notifications Dashboard](screenshots/notifications_dashboard.png){ loading=lazy }
  </div>
  <figcaption>Figure 1: Notifications Dashboard — four section tabs, 7/30/90-day KPI cards, and status breakdown.</figcaption>
</figure>

Switch the period (**7 / 30 / 90 days**) and click **Refresh** to inspect delivery health:

- **KPI summary cards** — **Total notifications**, **Total cost**, **Average cost** per notification, and **Channels used**.
- **Notifications by channel & By status** — distribution across `sent`, `read`, `pending`, and `failed` messages.
- **Daily volume & cost charts** — stacked bar charts per day by channel, with failed deliveries highlighted separately.

---

## 🧩 2. Settings (Notification Types, Rules & Templates)

The **Settings** tab defines *which* messages are sent automatically when system events occur (such as `order_accepted`, `order_on_the_way`, OTP codes, or birthday greetings).

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/notifications_types.en.annotate.yml" markdown="1">
![Notification Types and Templates](screenshots/notifications_types.png){ loading=lazy }
  </div>
  <figcaption>Figure 2: Configuring notification types, delivery rules, multi-locale templates, and the Events catalog.</figcaption>
</figure>

- **Events catalog (`Events`)** — browse all registered system events and their available template context variables (`order`, `user`, `customer`, etc.).
- **Type configuration (`+ Add Type` or select an existing type)** — organized into four tabs:
  1. **General** — human-readable **Name**, immutable `snake_case` **Key**, **Description**, bound **Event**, **Priority**, **Enabled** toggle, **Important** flag (ignores waterfall channel cap for critical alerts such as OTPs or incidents), and **Send delay (sec)**.
  2. **Delivery Rules** — choose **Waterfall** (tries channels by priority and escalates after the unread/undelivered interval according to **Escalation Trigger**: `read` or `delivered`) or **Fixed channels only**, and set the per-message **Cost Budget** (`maxDeliveryCost` or global `NOTIFICATION_MAX_COST_PER_MESSAGE`). Free channels (`cost = 0`) are always tried first.
  3. **Templates** — default title/body template with variable placeholders, per-locale translations, and channel-specific template overrides.
  4. **Logs & Test** — inspect recent dispatches for this type and run quick rendering checks.

---

## 📡 3. Channels

The **Channels** tab embeds the same transport routing table available at [Notification Channels](notification-channels.md), letting you adjust **Enabled**, **Weight**, **Cost**, and **Final channel** (`stopEscalation`) without leaving the manager.

---

## 📋 4. Activity (History, Manual Send & Event Test)

The **Activity** tab contains three operational sub-tabs:

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/notifications_list.en.annotate.yml" markdown="1">
![Notifications Activity and Filters](screenshots/notifications_list.png){ loading=lazy }
  </div>
  <figcaption>Figure 3: Activity tab — History, Send notification, and Send test sub-tabs with multi-criteria filtering.</figcaption>
</figure>

### Notification history & retry

Filter records by text query, **status** (`pending`, `sent`, `failed`, `read`), **recipient group** (`user`, `manager`), date, **order ID**, **channel types**, **delivery attempts** range, or recipient user/device.

Click any row to open **Notification details** on the right — showing title, body, status, delivery attempts, spent cost, links to the user and order, JSON **Payload**, per-attempt **Logs**, and **Raw record**.

![Notification details](screenshots/notifications_detail.png)
*Figure 4: Notification details panel with per-attempt logs and Retry delivery.*

For `failed` notifications, click **Retry delivery** to re-run delivery across eligible channels.

### Send notification (manual dispatch)

Users with `Notifications manage` permission can send a one-off notification directly from the panel:

- Pick **Recipient group** (`User` or `Manager`).
- For `User`, search by login, phone, email, cart/order short ID, or **UserDevice ID** — with an optional **Priority device** toggle to target a single device directly without waterfall escalation.
- Enter **Title**, **Body**, **Badge** (`info` / `error`), optional **Important** flag, JSON **Payload**, and target **Channels**, then send.

### Send test (event simulation)

Fires a registered event on the server (**dry-run by default**) with sample context and locale so you can preview which notification types match and how their templates render before enabling live sends.
