# 🎟️ Marketing

The **Marketing** section provides two form-driven workspaces — **Promo codes** and **Promotions** — so marketers can launch discounts and gift campaigns, track usage analytics, and pause offers immediately without editing raw JSON.

Path: **Sidebar → Marketing**

> A **promo code** does nothing on its own: it activates the **promotions** linked to it when entered in a cart. Create the promotion first, then create a promo code pointing to it.

---

## 🏷️ Promo codes

Path: **Sidebar → Marketing → Promo codes** (`/admin/promocodes-manager`)

The page has three tabs: **Dashboard**, **Promo codes**, and **Activity**.

### Dashboard

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/marketing_promocodes_dashboard.en.annotate.yml" markdown="1">
![Promo codes dashboard](screenshots/marketing_promocodes_dashboard.png){ loading=lazy }
  </div>
  <figcaption>Figure 1: Promo codes Dashboard — 7/30/90-day KPI cards, daily applications chart, and top codes.</figcaption>
</figure>

Pick a range (**7 / 30 / 90 days**) and click **Refresh**:

| Card | Meaning |
|------|---------|
| **Active codes** | Currently active and enabled codes out of total codes |
| **Applications** | Orders that applied a promo code during the period |
| **Total discount** | Total discount value granted |
| **Average discount** | Mean discount per application |

Below the KPI row: **Applications over time**, **Top promo codes**, and **Application status** (*Applied* vs *Invalid*).

### Promo codes list & editor (v2.5 updates)

![Promo codes list and editor in v2.5](screenshots/marketing_promocodes_list.png)
*Figure 2: Promo codes list and editor in RestoApp 2.5 — Availability filter, Disabled status badge, and immediate Enable toggle.*

- **Search & filters** — filter by code/description/promotion, **Status** (*All statuses / Active / Disabled / Scheduled / Expired*), **Availability** (*All availability / Enabled / Disabled*), and **Binding** (*With promotions / Without promotions*).
- **Direct deep-links** — each code can be opened directly via `/admin/promocodes-manager#id/<id>` or `#code/<code>`.

| Field | Description |
|-------|-------------|
| **Code** | Entered by the guest at checkout (letters and digits). Automatically trimmed and **normalized to uppercase**; click **Generate** for a random unique code. |
| **Promo code is enabled** | **New in v2.5:** master switch (`enable`). Switching a code off takes effect immediately — disabled codes cannot be applied to new or existing carts. |
| **Description** *(required)* | Operator note stored on the order when the code is redeemed. |
| **Type** | *Static (one code)*. (*Generated / Serial / External* reserved for future releases.) |
| **Linked promotions** | One or more promotions activated by this code, with an instant summary of each promotion's effect. |
| **Validity period** | Optional **Start / End date** bounds. |
| **Advanced** | **External ID**, uppercase **Prefix**, visual **Schedule** (`workTime`), and **Custom data (JSON)**. |

Use **Save** to apply changes, **Duplicate** to clone a code into a new draft, or **Delete** to remove it permanently.

### Activity

![Promo code activity](screenshots/marketing_promocodes_activity.png)
*Figure 3: Activity log of orders where a promo code was entered.*

Lists every order with a promo code (**date/time, code, order link, discount, and Applied / Invalid status**). Click any row to inspect the recorded promotion state.

---

## 🔖 Promotions

Path: **Sidebar → Marketing → Promotions** (`/admin/promotions-manager`)

RestoApp supports two promotion kinds:

- **Configured** — created and edited directly in the admin panel with a guided form (plus an optional **Form / JSON** toggle for inspection).
- **Programmed** — registered in code by a module; **view-only** except for **Enabled** and **Priority**.

![Promotions list](screenshots/marketing_promotions_list.png)
*Figure 4: Promotions list with kind and status filters.*

### Configured promotion form

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/marketing_promotions_form.en.annotate.yml" markdown="1">
![Configured promotion form](screenshots/marketing_promotions_form.png){ loading=lazy }
  </div>
  <figcaption>Figure 5: Configured promotion editor — discount rules, exclusions, gift items, and work-time schedule.</figcaption>
</figure>

| Block | Fields & v2.5 behavior |
|-------|------------------------|
| **Basic** | **Name** *(required)*, **Description** *(required)*, **Concepts** (empty = `origin`), **Enabled** switch, and **Priority (sort order)** (lower runs earlier). |
| **Discount** | **Percentage** or **Fixed amount** and **Amount**. |
| **Applies to** | **Whole cart** or **Selected items** (**Groups** and **Dishes**), **Delivery method** (*Delivery / Self-service*; leave both off for any), **Do not apply to modifiers** (`excludeModifiers` — discounts only base dish prices, excluding modifier add-ons), and **Exclusions**. |
| **Dish status warnings** | **New in v2.5:** picked target, excluded, or gift dishes automatically display a **`⚠ deleted / disabled / not for sale / hidden / out of stock`** badge if their catalog state would prevent the offer or gift from working as expected. |
| **Behaviour** | **Compatibility** (*Stacks with others* vs *Exclusive* — exclusive promotions run first and stop further stacking) and **Show in storefront / API** (`isPublic`). |
| **Gift & conditions** | **Minimum basket for promo code**, **Add gift items** toggle → **Gift threshold** and **Gift items** with quantities (auto-added when eligible basket total reaches the threshold, and checked against live dish availability). |
| **Schedule & Summary** | Visual **Work Time** schedule editor and a plain-language **Summary** preview of the offer. |

> [!TIP]
> For hidden promo gifts (items that should never be bought separately in the menu), keep the dish **Enabled** (`enable: true`) in [Stock Manager](stock-manager.md) and turn off its storefront **Eye** (`visible: false`). Its chip in the promotion form will note `⚠ hidden`, confirming it is hidden from browsing while remaining valid as an auto-gift.
