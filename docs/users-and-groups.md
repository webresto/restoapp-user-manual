# 👥 Users and Groups (Access Permissions)

RestoApp 2.5 separates **administrative staff accounts** (who sign in to `/admin`) from **storefront customers** (guests who place food orders). Staff accounts and role-based permission groups are managed under the **System** sidebar section.

Path: **Sidebar → System → Users** (`/admin/model/User`) and **Sidebar → System → Groups** (`/admin/model/Group`)

> [!NOTE]
> Looking for restaurant guests and loyalty accounts? Storefront customers and their registered mobile/browser sessions live under **Sidebar → Platform → User** (`/admin/model/Customer`) and **Platform → User Devices** (`/admin/model/userdevice`).

---

## 👤 Managing staff accounts (`System → Users`)

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/admin_users_list.en.annotate.yml" markdown="1">
![Admin staff users list](screenshots/admin_users_list.png){ loading=lazy }
  </div>
  <figcaption>Figure 1: Administrative accounts under System → Users — login, full name, administrator flag, confirmation status, and personal API key.</figcaption>
</figure>

Click **`+ create`** to register a new staff member, or open the row action menu on an existing account to **View**, **Edit**, or **Delete** it:

- **Administrator (`isAdministrator`)** — grants unrestricted access to every section, model, and system setting.
- **Role-scoped staff** — leave `isAdministrator` unchecked, mark the account active/confirmed, and assign the user to one or more **Groups** so they see only the sections their job requires.
- **Interface locale & timezone** — each operator can keep their own preferred admin panel language (`en`, `ru`, etc.).

---

## 🛡️ Access groups & default v2.5 roles (`System → Groups`)

Instead of granting checkboxes user by user, RestoApp organizes permissions into **Groups**. On first boot, RestoApp 2.5 automatically creates two ready-to-use operational groups:

![Default groups in RestoApp 2.5](screenshots/admin_groups_list.png)
*Figure 2: Pre-seeded `Operator` and `Marketer` groups under System → Groups.*

| Default group | Pre-configured access |
|---------------|-----------------------|
| **Operator** | Dashboard widgets, **Current Orders** (`/admin/order-kanban`), `Order` model read/update, and `Operator` global role tokens. |
| **Marketer** | Dashboard widgets, **Product Catalog**, **Promo codes**, **Promotions**, read-only **Notifications** and **Sales Channels**, **Orders Report**, `Promotion` / `PromotionCode` CRUD, and `Marketer` global role tokens. |

---

## 🔐 Configuring the permission matrix

Open any group and choose **Edit** to assign **Members** and toggle permissions across two layers:

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/admin_group_permissions.en.annotate.yml" markdown="1">
![Group permission matrix](screenshots/admin_group_permissions.png){ loading=lazy }
  </div>
  <figcaption>Figure 3: Department-grouped module permissions, AI assistant access, and Global role permissions in RestoApp 2.5.</figcaption>
</figure>

### 1. Section & module tokens

Fine-grained capabilities grouped by department:

- **Catalog** — `Product catalog` (plus per-catalog tokens), `Stock Manager`, `Navigation`.
- **Orders & Reports** — `Current Orders`, `Orders Report`.
- **Marketing** — `Promo codes`, `Promotions`.
- **Notifications & Store (view vs. manage)** — separate read-only (`Notifications view`, `Sales Channels view`) and write (`Notifications manage`, `Sales Channels manage`) tokens so marketers or analysts can inspect configuration without altering live transports.
- **System & AI assistant** — `Setup checklist`, and `RestoApp Assistant` (`ai-assistant-openharness`) for the streaming data agent.
- **Global role permissions** — `Operator can create/view/write/delete` and `Marketer can create/view/write/delete` tokens consumed by Marketplace extensions.

### 2. Data model CRUD matrix

For every underlying data model (`dish`, `DishGroup`, `order`, `Customer`, `userdevice`, `place`, `paymentmethod`, `page`, `banner`, etc.), you can independently grant **Create**, **Read**, **Update**, and **Delete**.

> [!IMPORTANT]
> Assigning a staff member to multiple groups **combines** their permissions (union of all granted tokens). Grant `Delete` on core models and `isAdministrator` only to trusted administrators.
