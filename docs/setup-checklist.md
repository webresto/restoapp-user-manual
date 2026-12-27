# ✅ Setup Checklist

The **Setup Checklist** tracks the configuration steps required to get a RestoApp 2.5 instance ready for live orders. It evaluates live settings, installed providers, and database records automatically on every visit — without blocking access to the rest of the panel.

Path: **Sidebar → System → Setup checklist** (`/admin/setup-checklist`) or the **Setup checklist** progress tile on the Dashboard.

---

## Overview

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/setup_checklist_overview.en.annotate.yml" markdown="1">
![Setup checklist overview](screenshots/setup_checklist_overview.png){ loading=lazy }
  </div>
  <figcaption>Figure 1: Setup checklist — overall readiness summary, per-step status, and Go to setup deep-links.</figcaption>
</figure>

When every mandatory check passes, the header displays a **Ready to go** badge; otherwise it reports how many **required steps** remain (matching the percentage tile on the Dashboard). Three chips summarize progress by severity:

| Chip | Meaning |
|------|---------|
| **Required** | Mandatory steps (such as timezone `TZ`, project URL, or at least one active [Sales Channel](sales-channels.md)). Required items **cannot be hidden or snoozed**. |
| **Recommended** | Strongly advised operational checks (delivery zones, working hours, notification setup). |
| **Optional** | Polish and non-essential enhancements. |

Click **Refresh** to re-run all checks immediately, and **Show hidden** to inspect items you previously dismissed.

---

## Checklist items & deep-links

Checks are grouped by functional area (core settings, sales channels, catalog, delivery, modules). Each row shows:

- **Title, description, and live detail** (for example, *2 of 3 enabled* or the current configured value).
- **Go to setup** — jumps straight to the target page or deep-links directly to the exact key in [Settings Manager](settings-manager.md) (e.g. `/admin/settings-manager#TZ`).

If an individual check times out or throws an error, it is isolated as **Could not check** without affecting the rest of the page.

---

## Hiding and snoozing non-required steps

For **Recommended** and **Optional** items you do not need right now:

- **Hide** removes the check from the active list (bring it back anytime via **Show hidden → Restore**).
- **Snooze for 7 days** hides it temporarily; it reappears automatically after seven days.

> [!TIP]
> Complete the **Required** group top-to-bottom first — including installing and enabling at least one [Sales Channel](sales-channels.md) provider — before moving on to **Recommended** and **Optional** checks.
