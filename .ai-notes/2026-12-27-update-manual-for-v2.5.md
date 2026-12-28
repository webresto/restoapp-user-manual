# Update RestoApp User Manual for Final v2.5 Release (2026-12-27)

## Context & Goal
Update the bilingual (English + Russian) RestoApp User Manual (`mkdocs.yml`, `README.md`, `docs/*.md`, `docs/*.ru.md`, screenshots, `.meta`, and `.annotate.yml` seeds) to reflect the final published **RestoApp 2.5** image (`webresto/restoapp:2.5`, commit `0b5432f` / `@webresto/core` `6240868d` / Adminizer `5.2.0-build.32`).

The pre-existing `REQUIRE_AUTH_FOR_CART` section was preserved in both languages, with a note that the setting is absent from the 2.5 release.

## Stand & Seeding
1. Launched a clean local Docker Compose stack using `webresto/restoapp:2.5` + `postgres:15` on `http://127.0.0.1:42885` (`NODE_ENV=development`, `ENABLE_ADMIN_CAPTCHA=false`, `MCP_ENABLED=true`, `TZ=Europe/Moscow`).
2. Completed `/admin/init_user` and the `About Project` install stepper (`/admin/install/project`).
3. Seeded exclusively synthetic, pre-anonymized demo data via MCP (`/mcp/call/*`) and Postgres:
   - Categories (`Pizza`, `Burgers`, `Salads`, `Drinks`, `Add-ons`) and dishes including modifier options, two-level modifier groups, tags (`vegetarian`, `hit`, `spicy`), `worktime` schedules, balances, two stop-list dishes (`balance = 0`), and a hidden promo gift dish.
   - Configured promotions (`Welcome 15% Off`, `Free Berry Tart from 1500 RUB`) and promo codes (`WELCOME15`, `GIFT1500`, and disabled `SUMMER25`).
   - Synthetic customers (`Имя Клиента`, `+7 (999) 000-00-00`, `email@example.com`, `guest@example.com`), role staff users (`operator_1`, `marketer_1` assigned to pre-seeded `Operator` and `Marketer` groups), sample orders across statuses with structured `logs`, sample notifications (`read`, `sent`, `failed`), and a `web` sales channel record.

## Pages Visited & Screenshots Captured (1440x900, EN & RU)
- `/admin/modules/versions` -> `extensions_installed.png`, `extensions_installed.ru.png` (+ `.meta`)
- `/admin/modules/catalog` -> `extensions_catalog.png`, `extensions_catalog.ru.png` (+ `.meta`)
- `/admin/openharness-agent` with a simulated connection status -> `ai_assistant_overview.png`, `ai_assistant_overview.ru.png` (+ `.meta`)
- `/admin/sales-channels-manager` -> `sales_channels_overview.png`, `sales_channels_overview.ru.png` (+ `.meta`)
- `/admin/notifications-manager` (`Dashboard`, `Settings`, `Activity`) -> `notifications_dashboard(.ru).png`, `notifications_types(.ru).png`, `notifications_list(.ru).png` (+ `.meta`)
- `/admin/notification-channels` -> `notification_channels_list.png`, `notification_channels_list.ru.png` (+ `.meta`)
- `/admin/firebase-notifications/mobile` and `/web` -> `fcm_mobile_settings(.ru).png`, `fcm_web_settings(.ru).png` (+ `.meta`). Both routes display `window.axios is not a function` on the unmodified 2.5 image. The screenshots used a browser-only adapter to load the forms.
- `/admin/settings-manager#JWT_SECRET` & `#NO_SYNC_OUT_OF_STOCKS` -> `settings_secret_env(.ru).png`, `settings_edit_25(.ru).png` (+ `.meta`)
- `/admin/model/User`, `/admin/model/Group`, `/admin/model/Group/edit/2` -> `admin_users_list(.ru).png`, `admin_groups_list(.ru).png`, `admin_group_permissions(.ru).png` (+ `.meta`)
- `/admin/model/dish/edit/<id>` -> `catalog_dish_edit_25(.ru).png`, `catalog_modifiers_editor(.ru).png`, `catalog_modifiers_tags(.ru).png` (+ `.meta`)
- `/admin/model/order/edit/ord-demo-1001` -> `orders_logs_viewer(.ru).png` (+ `.meta`)
- `/admin/promocodes-manager#codes` -> `marketing_promocodes_list(.ru).png` (+ `.meta`)

## Masking Applied
- Only synthetic placeholder identities (`Имя Клиента`, `Shift Operator`, `Brand Marketer`, `+7 (999) 000-00-00`, `email@example.com`, `guest@example.com`) were seeded.
- On `/admin/model/User` (`admin_users_list.png` and `admin_users_list.ru.png`), the `apiKey` UUID value on the `admin` row was replaced in the DOM with `API-KEY-MASKED` prior to screenshot capture and documented in `Masking:` inside both `.meta` files.
- In `catalog_dish_edit_25(.ru).png`, the dish UUID was replaced in the DOM with `UUID-MASKED`.

## Annotation Configs Created/Updated & Calibrated
Created/updated `.annotate.yml` seeds with factual `description`, `annotation_goal`, and per-mark `description`, `target`, and `success_criteria`:
- `extensions_installed.{en,ru}.annotate.yml`
- `extensions_catalog.{en,ru}.annotate.yml`
- `ai_assistant_overview.{en,ru}.annotate.yml`
- `sales_channels_overview.{en,ru}.annotate.yml`
- `notifications_dashboard.{en,ru}.annotate.yml`
- `notifications_types.{en,ru}.annotate.yml`
- `notifications_list.en.annotate.yml`, `notifications_list.annotate.yml`
- `notification_channels_list.{en,ru}.annotate.yml`
- `fcm_mobile_settings.{en,ru}.annotate.yml`, `fcm_web_settings.{en,ru}.annotate.yml`
- `settings_secret_env.{en,ru}.annotate.yml`, `settings_list.annotate.yml`
- `admin_users_list.{en,ru}.annotate.yml`
- `admin_group_permissions.{en,ru}.annotate.yml`
- `catalog_dish_edit_25.{en,ru}.annotate.yml`, `catalog_modifiers_editor.{en,ru}.annotate.yml`

Performed visual calibration passes to eliminate label overlaps and correct offsets on headers and filter bars. The final `npm run build:annotations` built all 52 configs.

## Documentation & Build Verification
- Added new chapters `docs/extensions(.ru).md` and `docs/ai-assistant(.ru).md`.
- Updated `index`, `catalog`, `stock-manager`, `orders`, `sales-channels`, `marketing`, `users-and-groups`, `notifications-manager`, `notification-channels`, `settings-manager`, `setup-checklist`, `orders-report`, `fcm-settings` (EN & RU), `mkdocs.yml`, `README.md`, and `screenshots.{en,ru}.yml`.
- Fixed broken `<figure>` image and `data-annotation-config` paths in English pages (`<figure markdown="1">` and `../screenshots/...`). Built both locales with `mkdocs build --strict`. Chromium checked 30 pages, 74 article images, 46 SVG overlays, and the language links on every page. The theme issued optional per-page sitemap probes that returned 404 with the local static server.

## Follow-up on version labeling and channel examples (2026-12-28)

- Moved the release number to a single line below the title on each homepage. The rest of the published text uses the generic guide name.
- Recaptured the English Sales Channels overview at 1440×900 on the release image with an English admin locale and `COUNTRY_ISO=VN`. The frame highlights the Marketplace shortcut, country heading and Facebook page / Messenger recommendation. The recommendation is labeled **Coming soon** in the UI. The Russian guide uses its original `RU` screenshot, including MAX.
- Checked the rendered article text and regional screenshot files through the HTTPS preview on port 4200.
