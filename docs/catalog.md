# 🥗 Catalog & Dish Management

This section covers managing categories, dishes, hierarchy, and the visual RestoApp 2.5 editors for modifiers, tags, and operating hours.

Paths: **Sidebar → Catalog → Products** (or **Store → Catalog**) for the category tree, and **Sidebar → Platform → Products** (`/admin/model/dish`) for tabular search and editing.

---

## 📁 Navigating the category tree

The **Tree View** lets you browse and organize how folders and dishes are structured within a concept.

![Catalog tree view](screenshots/catalog_tree.png)
*Figure 1: Hierarchical structure of the product catalog.*

1. Open **Catalog → Products** in the sidebar.
2. Choose the concept/terminal (for example `origin`) from the dropdown next to the page title.
3. Expand root categories, use **`+ create`**, **Edit**, **Delete**, or **Clean**, and filter items with the **Search** input.

### Context menu (right-click actions)

Right-click any folder or dish in the tree for quick actions:

- **View** — inspect folder contents or product attributes.
- **Edit** — open the full product or category form.
- **Delete** — remove the item from the catalog.

![Product actions](screenshots/product_actions.png)
*Figure 2: Right-click context menu on a dish in the tree.*

---

## 📝 Editing a dish

Opening a dish (from the tree or via **Platform → Products**) brings up the full attribute form:

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/catalog_dish_edit_25.en.annotate.yml" markdown="1">
![Dish editing form](screenshots/catalog_dish_edit_25.png){ loading=lazy }
  </div>
  <figcaption>Figure 3. The dish form shows the SKU, description, ingredients, and Save button.</figcaption>
</figure>

**Core fields:**

- **SKU / Code & External ID** — article number and RMS synchronization identifier.
- **Name, Description & Ingredients** — customer-facing text and composition.
- **Media Manager** — upload dish photos (images up to 5 MB).
- **Nutrition & Weight** — proteins, fats, carbohydrates, energy (kcal), and portion weight.
- **Pricing & SEO** — price, slug, SEO title, keywords, and meta description.

---

## 🧩 Visual editors in RestoApp 2.5

RestoApp 2.5 replaces raw JSON fields on dishes, groups, and places with three dedicated visual controls:

### 1. Two-level Modifiers Editor

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/catalog_modifiers_editor.en.annotate.yml" markdown="1">
![Modifiers Editor](screenshots/catalog_modifiers_editor.png){ loading=lazy }
  </div>
  <figcaption>Figure 4: Two-level Modifiers Editor — modifier groups, min/max/free rules, option dishes, and live Preview.</figcaption>
</figure>

- Click **`+ Add group`** to attach a modifier group bound to a catalog **Category (Group)** and set **Min amount**, **Max amount**, **Free of charge** allowance, and **Required (guest must choose)**.
- Inside each group, click **`+ Add option`** to pick individual **Modifier dishes** and set per-option **Default**, **Min**, **Max**, and **Free** quantities.
- Click **Preview** to test how the modifier selector behaves for a guest before saving.

### 2. Tags Editor & Work Time schedule

![Tags Editor on a dish](screenshots/catalog_modifiers_tags.png)
*Figure 5: Parent group selector, Tags chips input with autocomplete, and Balance field.*

- **Tags** — free-form labels for storefront badges and filters (such as `vegetarian`, `spicy`, `hit`). Type a tag and press **Enter** or **comma**; existing tags across the catalog autocomplete automatically.
- **Work Time** — visual schedule builder shared across **Products**, **Groups**, and **Places**. Add one or more intervals, pick days (or click **Weekdays**, **Weekend**, **Every day**), set **Opens / Closes** times, and optionally configure a **Lunch break**.

> [!TIP]
> Manual catalog edits made through the admin panel and automatic updates from RMS synchronization are recorded in audit logs so administrators can trace when a dish's price, visibility, or enabled state changed.
