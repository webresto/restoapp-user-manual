# RestoApp 2.5: localization follow-up from manual screenshots

## English: technical status codes on Current Orders

**Reproduction:** on RestoApp 2.5 (`0b5432f7`), select English for the admin user and open `/admin/order-kanban` with sample orders in several states. The grid and list show `CHECKOUT`, `ORDER`, `COOKING`, `ON_THE_WAY`, `DONE`, and `REJECT`; the Russian interface shows human-readable localized names.

**Expected:** display readable English names, for example Checkout, Ordered, Cooking, On the way, Done and Rejected, while retaining state codes for API and filtering. Check column headings, status summary cards, list rows, and the status selector in both locales. Evidence: `docs/screenshots/orders_kanban.png` and `orders_stack.png`.

## Russian: strings remaining in English

On the same release with Russian selected:

- `/admin/orders-report`: title, column names, status labels and From / To / Apply remain in English; the month uses Russian. Evidence: `docs/screenshots/orders_report.ru.png`.
- `/admin/catalog/products`: the heading “Product catalog” remains English. Evidence: `docs/screenshots/catalog_tree.ru.png`.
- `/admin/stock-manager`: the help button has the English accessible name “How it works”.
- `/admin/sales-channels-manager`: explanatory text above the editing form and the Platforms field helper remain English. Evidence: `docs/screenshots/sales_channels_editor.ru.png`.

Translate the interface strings and verify both locales. English dish, promotion and notification text in the Russian screenshots is synthetic example data, not proof of an interface translation defect.

## Screenshot work completed

The older shared screenshots in the stock manager, catalog, notifications and marketing sections were replaced with separate English and Russian captures. The remaining task is product localization, not simply recapturing those pictures; recapture affected examples after the fixes land.

## Russian: initial project setup wizard

On a clean RestoApp 2.5 installation, create an administrator with locale `RU`, sign in and open `/admin/install/project`. The wizard navigation button is Russian, but the About Project heading, required fields and help text, and Advanced Settings remain in English. Translate the wizard UI and verify the administrator initialization and project form in both languages. Evidence: `docs/screenshots/installation_project.ru.png` and `installation_advanced.ru.png`. The names and URLs inside these screenshots are example data.
