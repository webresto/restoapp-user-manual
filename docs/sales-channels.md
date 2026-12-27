# 🛒 Sales Channels

A **sales channel** is a backend client that can create orders — your web storefront, a Telegram or MAX bot, a mobile app, a self-order kiosk, or a staff order-entry surface. On the **Sales Channels** page you manage installed channel providers, verify their readiness, bind menus (concepts) and runtime platforms, and switch channels on or off.

Path: **Sidebar → Store → Sales Channels** (`/admin/sales-channels-manager`)

> [!IMPORTANT]
> In RestoApp 2.5, **channels come from provider modules**. Install a channel provider from the [Marketplace](extensions.md) first; on boot the module registers its channel in **Needs setup** state, you complete setup on the provider's page, and once it reports **Working** you switch the channel **Enabled**.

---

## Why channels matter

Every order records its origin in `orderedOnPlatform`. Managing channels explicitly gives you:

- **verified order sources** — only an active channel (**Enabled** + **Working** + live provider module) counts as a working order entry point in `SalesChannel.resolve`, dashboard widgets, and the [Setup Checklist](setup-checklist.md);
- **runtime platform mapping** — one storefront client can report several platform identifiers (`web`, `pwa-ios`, `pwa-android`, `app-ios`) without duplicating the channel;
- **concept binding** — control which menu (`origin`, `burgers`, …) each channel is allowed to serve;
- **clean reporting** — orders and revenue grouped accurately by channel in [Orders Report](orders-report.md).

---

## Page layout

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/sales_channels_overview.en.annotate.yml" markdown="1">
![Sales Channels overview](screenshots/sales_channels_overview.png){ loading=lazy }
  </div>
  <figcaption>Figure 1: Sales Channels in RestoApp 2.5 — Marketplace providers link, channel card with provider check, and country recommendations.</figcaption>
</figure>

The page is organized into three areas:

1. **All sales channels in marketplace** (top right) — opens [Extensions → Add module](extensions.md) pre-filtered by the `sales-channel` tag.
2. **Your sales channels** — cards for every configured channel, showing its title, key, type, **readiness badge**, concept/country/platform tags, **Enabled** switch, and action buttons (**Set up** / **Settings**, **Open**, **Edit**, **Delete**).
   - If a channel's provider module is not installed or not loaded, the card explains why, locks the switch off, and offers a one-click **Install provider** button.
3. **Recommended for your country** — suggested channel types based on `COUNTRY_ISO` in [Settings Manager](settings-manager.md):

| Country | Suggested channels |
|---------|--------------------|
| Russia (`RU`) | Website, Telegram bot, VK mini app, MAX bot |
| Vietnam (`VN`) | Website, Zalo Official Account, Facebook / Messenger, QR table ordering |
| Thailand (`TH`) | Website, LINE Official Account, QR table ordering |
| *Other markets* | Website, Mobile app, QR table ordering |

Cards with an available Marketplace module offer **Install from marketplace**; types awaiting a public provider show **Coming soon** with a **Search the marketplace** shortcut.

---

## Channel lifecycle & statuses

Readiness (reported live by the provider module) and the operator's **Enabled** switch are independent:

| Status badge | Meaning |
|--------------|---------|
| **Working** (`ready`) | Provider is installed, running, and configured. Ready to accept orders when **Enabled** is on. |
| **Needs setup** (`needs_setup`) | Provider is running, but required setup is incomplete. Click **Set up** to finish configuration. |
| **Error** (`error`) | Provider is missing, failed its readiness check, or timed out. Details appear directly on the card. |
| **Disabled** / **Draft** | Channel record is turned off or not yet activated. |

> [!NOTE]
> RestoApp 2.5 refuses to switch a channel on until its provider answers **Working** (`409 Finish setup first`). Provider-created channels cannot be deleted while their module remains installed — switch them off instead, or uninstall the module in [Extensions](extensions.md).

---

## Editing a channel & adding multi-instance channels

When a provider supports multiple instances (`supportsMultipleInstances`), click **Custom channel** at the bottom of the page (`?view=custom`) to create an additional channel for an installed, running provider. Clicking **Edit** on any channel opens the editor:

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/sales_channels_editor.en.annotate.yml" markdown="1">
![Channel editor](screenshots/sales_channels_editor.png){ loading=lazy }
  </div>
  <figcaption>Figure 2: Configuring a sales channel's metadata, runtime platforms, and concept binding.</figcaption>
</figure>

| Field | Description |
|-------|-------------|
| **Title** *(required)* | Display name, e.g. *Main website*. |
| **Channel key** *(required)* | Unique slug matching the order source (`orderedOnPlatform`). Auto-slugified from the title (including Cyrillic transliteration) on creation. |
| **Type** | Provider channel type (fixed after creation). |
| **URL / link** | Public storefront URL or bot deep-link used by the **Open** button. |
| **Countries** | Comma-separated ISO country codes (e.g. `RU` or `VN, TH`). |
| **Platforms** | Comma-separated runtime `orderedOnPlatform` identifiers (e.g. `web, pwa-android, pwa-ios, app-ios`) routed through this channel. Each platform value can belong to at most one channel. |
| **Concepts** | Allowed menu concepts. **Leave empty to allow all concepts.** |
| **Default concept** | Default menu concept used by this channel. |
| **Allow concept switching** | Permits the storefront or bot to let guests switch between bound concepts. |
| **Enabled** | Master switch (shown when editing an existing channel). |

> **Secrets stay out of channel records.** Bot tokens, API keys, and signing secrets are managed on the provider's setup screen or in [Settings Manager](settings-manager.md) (with secret masking), never in public channel metadata.

---

## Backward compatibility & mobile layout

- Existing order sources found in the database on upgrade are preserved so historical orders and [Orders Report](orders-report.md) totals remain intact; deleting a custom channel never alters past orders.
- On mobile screens, channel cards stack into a single column and action buttons expand full-width for touch navigation.
