# 🧩 Extensions & Marketplace

The **Extensions** manager lets you inspect installed WebResto modules, install new integrations from the RestoApp Marketplace, apply version updates, remove non-system extensions, and control when the server restarts to apply changes.

Path: **Sidebar → Store → Extensions** (`/admin/modules/versions`)

---

## 📦 Installed extensions

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/extensions_installed.en.annotate.yml" markdown="1">
![Installed Extensions](screenshots/extensions_installed.png){ loading=lazy }
  </div>
  <figcaption>Figure 1: Installed Extensions — current module versions, Marketplace catalog button, and Remove actions.</figcaption>
</figure>

Each row displays the package **name** (`appId`) and its currently installed **version**:

- **Managed extensions** (such as `base-pages`, `base-promotions`, `simple-navigation`, payment or RMS adapters, and sales-channel providers) can be updated or removed from this screen.
- **Core system packages** (`@webresto/core`, `@webresto/graphql`) are shown for version reference and cannot be removed (`Remove` is hidden for system modules).

### Updating an extension

When your instance has a license configured and a newer compatible release exists on the Marketplace channel, the row displays **`Version X.Y.Z is available`** alongside an **Update** button. Clicking **Update** downloads and unpacks the new release and schedules an application restart.

### Removing an extension

Click **Remove** on any non-system module and confirm the prompt. Removing a module deletes its files and module-owned settings, and cleans up untouched sales channels registered by that provider.

> [!WARNING]
> Removing an active payment, RMS, notification, or sales-channel module disables the corresponding integration after restart. Verify no active storefront or channel depends on the module before removing it.

---

## 🛍️ Installing from the Marketplace

You can also browse the public module catalog on the web: [marketplace.restoapp.org](https://marketplace.restoapp.org/).

Click **Install module** in the top-right corner (or follow an **Install provider** / **All sales channels in marketplace** link from [Sales Channels](sales-channels.md)) to open the Marketplace catalog (`/admin/modules/catalog`).

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/extensions_catalog.en.annotate.yml" markdown="1">
![Marketplace Catalog](screenshots/extensions_catalog.png){ loading=lazy }
  </div>
  <figcaption>Figure 2: Adding a module from the Marketplace — search, group and tag filters, and one-click Install.</figcaption>
</figure>

Use the filter bar to narrow down available extensions:

| Filter | Description |
|--------|-------------|
| **Search** | Matches module ID, title, teaser, description, category, or tags. |
| **Group** | Filters by functional category (e.g. storefronts, payments, delivery, messengers). |
| **Tags** | Comma-separated tags such as `sales-channel`, `iiko`, `popup`, or `sales-channel:web-storefront`. |

Click **Apply filters** to refresh the list, then click **Install** on the desired module. Modules not covered by the current license display *Unavailable for this license*.

---

## 🔄 Application restart & setup wizard

Installing, updating, or removing an extension requires a process restart before hooks, models, and database migrations take effect:

- **Automatic midnight restart** — by default, RestoApp schedules a non-disruptive restart for **`00:00` server time** and displays a notice banner at the top of the Extensions page.
- **Restart now** — click **Restart now** in the banner to restart the server immediately during a maintenance window.

If a newly installed module includes interactive setup steps, opening the admin panel after the restart launches the **Install Stepper** (`/admin/install/:id`) to guide you through its required settings before returning to the panel.
