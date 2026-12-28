# 📖 RestoApp User Manual

**For RestoApp 2.5**

## First login & dashboard

- **[Installation and first-time setup](installation.md)** — install RestoApp, create the first administrator, and complete the project wizard.
- **Login security (PoW CAPTCHA)** — the admin sign-in screen protects against brute-force attacks with an automatic Proof-of-Work CAPTCHA solved directly in the browser over HTTPS or `localhost`. *(For local plain-HTTP development stacks only, administrators can set `ENABLE_ADMIN_CAPTCHA=false` in development mode.)*
- **Dashboard widgets & top bar** — the home screen summarizes live store health (**Dish count**, **Today's Orders**, **Dishes on Stop**, **Working sales channels**, and **Setup checklist** progress), while the top bar provides global search, light/dark theme switching, interface language selection, and quick access to **RestoApp Assistant**.

## System sections

- **Catalog & Operations:** [Product Catalog](catalog.md) (tree view, visual modifiers, tags, and work-time editors), [Stock Manager](stock-manager.md) (real-time stop-lists and balances), [Order Management](orders.md) (Stack & Kanban boards, live SSE stream, and Order Logs Viewer), and [Orders Report](orders-report.md).
- **Store & Growth:** [Sales Channels](sales-channels.md) (Marketplace provider modules, platforms, and concept binding), [Extensions & Marketplace](extensions.md) (installing, updating, and restarting modules), and [Marketing](marketing.md) (Promo codes & Configured/Programmed Promotions). Module catalog: [marketplace.restoapp.org](https://marketplace.restoapp.org/).
- **Communications:** [Notifications Manager](notifications-manager.md) (Dashboard, Notification Types & Templates, manual send, and event testing), [Notification Channels](notification-channels.md) (routing priority, cost, and stop-escalation), and [FCM Settings](fcm-settings.md) (Mobile & Browser web push).
- **Administration & AI:** [Users and Groups](users-and-groups.md) (`System → Users / Groups`, default `Operator` and `Marketer` roles), [Settings Manager](settings-manager.md) (secret masking, ENV locks, restart tracking, and diff import), [Setup Checklist](setup-checklist.md), and [RestoApp Assistant](ai-assistant.md).

## Using this manual

Select any topic in the left sidebar under **System Sections**, use the top search bar to find specific settings or fields, and switch between **English**, **Русский** and **Español** in the header.

---
*RestoApp Team*
