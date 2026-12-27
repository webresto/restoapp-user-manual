# ⚙️ Settings Manager

The **Settings Manager** is the single place for viewing and editing global RestoApp configuration parameters — project details, order rules, synchronization intervals, adapter credentials, and feature flags — while protecting secrets and validating every change against its schema.

Path: **Sidebar → System → Settings** (`/admin/settings-manager`, supports direct deep-links like `/admin/settings-manager#TZ`)

---

## 📋 Split-pane list, badges & secret protection

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/settings_secret_env.en.annotate.yml" markdown="1">
![Settings Manager secret and ENV protection](screenshots/settings_secret_env.png){ loading=lazy }
  </div>
  <figcaption>Figure 1: Settings Manager in RestoApp 2.5 — searchable list, Export/Import buttons, and a Secret setting pinned via ENV.</figcaption>
</figure>

The left panel lists every registered setting with live search by **key**, **title**, or **module**. Badges on each item and in the editor header indicate how the setting behaves:

| Badge | Meaning |
|-------|---------|
| **`Type string` / `number` / `boolean` / `json`** | Value data type and dedicated input control (text/dropdown, numeric input, radio toggle, or schema-aware JSON editor). |
| **`Required`** | Must be populated for normal operation (tracked by the [Setup Checklist](setup-checklist.md)). |
| **`Secret`** | Write-only credential (`••••••••`). Stored values are **never sent to the browser** or shown in logs; enter a new value only when replacing it. |
| **`Set via ENV`** | Pinned by a container environment variable. Because environment variables outrank the database on read, editing in the UI is locked — change it in the container deployment config instead. |
| **`Read only`** | System-managed state field that cannot be edited manually. |
| **`Restart required`** | Value is saved immediately to the database, but takes effect only after the RestoApp process restarts. |

---

## ✏️ Editing, validation & restart tracking

Select any setting on the left to open its editor on the right:

![Editing a setting with Restart required](screenshots/settings_edit_25.png)
*Figure 2: Editing a boolean setting flagged `Restart required`, with Default value indicator, Save, and Reset to default.*

- **Live schema validation** — values are checked against each setting's JSON Schema as you type (numeric bounds, allowed enum options, URL/regex formats, and JSON structure). Invalid values display a clear explanation and disable **Save** until fixed.
- **Reset to default** — restores the manifest's `defaultValue` in one click when available.
- **Restart pending banner** — after saving any setting marked **`Restart required`**, a persistent warning banner lists all modified keys awaiting a restart. The banner survives page reloads and clears automatically once the application process restarts.

---

## 📤 Export & interactive diff Import

Use the buttons at the top of the left panel to back up or migrate configuration:

- **Export** — downloads current non-secret settings as a `.json` snapshot.
- **Import** — pick a `.json` file to open the **Import settings** comparison dialog before anything is written:
  - each key is classified as **Changed** (showing **Current** vs **Import** values side by side) or **Unchanged**;
  - `Read only` and `Set via ENV` keys are automatically skipped, and `Secret` values remain masked (`••••••••`);
  - select or deselect individual changed keys (**Select all changed** / **Deselect all**) and click **Apply** to update only the chosen settings.

---

## 🔐 Cart Only for Signed-in Users

This setting is available in newer builds. RestoApp 2.5 does not include it.

The `REQUIRE_AUTH_FOR_CART` setting (`boolean`, off by default).

- **On** — a guest can neither open a cart nor add a dish to it: the site and the app ask for a login before the first item.
- **Off or not set** — the guest cart works as usual.

Flip it with the toggle in the edit panel; it applies immediately, no restart. A cart a guest built on the same device before logging in is moved into their account at login.

> [!WARNING]
> Set this value only through the Settings Manager, not through environment variables. For `boolean` settings a value from the environment is read as text, so `REQUIRE_AUTH_FOR_CART=false` **turns the mode on** after a restart.
