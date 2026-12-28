# 📦 Stock Manager (Stop-lists)

The **Stock Manager** controls dish and category availability in real time, letting operators monitor items stopped by the RMS (e.g. iiko), adjust portion balances, hide promo-only dishes from browsing, or disable items completely.

Path: **Sidebar → Catalog → Stock Manager** (`/admin/stock-manager`)

---

## 🚫 Stop-list (Out of stock)

Opening the Stock Manager starts on the **Stop-list** ("Out of stock") tab — dishes with limited stock, including items at zero balance (`balance = 0`), synchronized from your RMS or set manually by an operator.

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/stock_out_of_stock.en.annotate.yml" markdown="1">
![Out of stock](screenshots/stock_out_of_stock.png){ loading=lazy }
  </div>
  <figcaption>Figure 1: Items with limited stock; a balance of zero places an item on the Stop-list.</figcaption>
</figure>

---

## 🔍 Stock overview

Switch to the **Overview** tab to browse menu folders and manage categories and individual dishes.

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/stock_overview.en.annotate.yml" markdown="1">
![Stock overview](screenshots/stock_overview.png){ loading=lazy }
  </div>
  <figcaption>Figure 2: Overview tab and folder navigation in the Stock Manager.</figcaption>
</figure>

### Group control (the eye — Hide / Show)

Each folder card has an **eye** toggle (**Hide / Show**). Turning the eye off hides the category from storefront browsing (marketing-level visibility) without breaking direct links or promotional mechanics.

### Dish controls inside a group

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/stock_product_actions.en.annotate.yml" markdown="1">
![Dish actions](screenshots/stock_product_actions.png){ loading=lazy }
  </div>
  <figcaption>Figure 3: Dish availability and visibility levers inside a category.</figcaption>
</figure>

Three independent levers control each dish:

1. **Disable / Enable (`enable`)** — hard switch. A disabled dish cannot be ordered, added to a cart, or granted as a gift.
2. **Hide / Show (`visible`, the eye)** — storefront visibility. Hides the dish from catalog listings while keeping it orderable for promo codes and automatic gifts (see [Marketing](marketing.md)).
3. **Set Balance (`balance`)** — remaining portions (`0` places the dish on the Stop-list; `-1` means unlimited). Note: if automatic RMS stop-list sync is active, incoming RMS updates overwrite manual balances unless `NO_SYNC_OUT_OF_STOCKS` is enabled in [Settings Manager](settings-manager.md) (requires a restart).

### Filtering, sorting & list mode

- **Filters** — use **Show all** to include hidden and disabled items alongside active ones.
- **Sort by** — **Active first** (default), **Order** (catalog/RMS sort order), or **Name** (alphabetical).

![Sorting](screenshots/stock_sorting.png)
*Figure 4: Sorting modes in the Stock Manager.*

- **List mode** — switch from cards to a compact table view for rapid bulk checks.

![List mode](screenshots/stock_list_view.png)
*Figure 5: Compact list-mode view.*

> [!TIP]
> Use **Disable** to completely turn an item off everywhere, and the **eye** icon to hide a promo/gift dish from the public menu while keeping it active for promotions.
