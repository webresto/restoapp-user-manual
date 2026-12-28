# Spanish admin UI (RestoApp 2.5): follow-up

Found while capturing the Spanish manual.

## Bug
- First-run wizard offers `Spanish (es)` in **Default Locale**, but `DEFAULT_LOCALE` allows only `en`, `ru`, `fr`, `de`: the submit fails with HTTP 500 (`value "es" was rejected`).

## Wrong translations
- Save → "Ahorrar" (expected "Guardar")
- Show (stock manager) → "Espectáculo" (expected "Mostrar")
- Next → "Próximo" (expected "Siguiente")
- Read (notification status) → "Leer" (expected "Leído")
- Checkout (order status) → "Verificar"
- Clean → "Limpio" (expected "Limpiar")

## Still in English
First-run forms, Sales Channels, Orders Report, Setup Checklist items, Notifications tabs and filters, Activity tabs, dish edit fields, modifiers and work-time editors, settings manager, sidebar "Sales Channels" and "Tools".

After fixing, recapture the `*.es.png` screenshots and update the button names in `docs/*.es.md`.
