# 📖 Руководство пользователя админ-панели RestoApp 2.5

Двуязычное (English + Русский) руководство пользователя по административной панели **RestoApp 2.5** на базе MkDocs Material (`mkdocs-static-i18n`) с интерактивными браузерными SVG-аннотациями скриншотов.

## 📑 Разделы руководства (актуальный список в `mkdocs.yml`)

1. **[🏠 Главная](docs/index.ru.md)** ([EN](docs/index.md)) — первый вход, мастер `About Project`, PoW CAPTCHA, виджеты дашборда и обзор разделов v2.5.
2. **[🥗 Каталог блюд](docs/catalog.ru.md)** ([EN](docs/catalog.md)) — дерево категорий, карточка блюда и визуальные редакторы модификаторов, тегов и расписания (`Work Time`).
3. **[📦 Менеджер склада (Стоп-листы)](docs/stock-manager.ru.md)** ([EN](docs/stock-manager.md)) — стоп-лист из RMS, остатки, видимость («Глазик») и отключение позиций.
4. **[📋 Управление заказами](docs/orders.ru.md)** ([EN](docs/orders.md)) — режимы «Стопка» и «Канбан», живой поток SSE, проверка часового пояса и просмотрщик логов заказа (`Order Logs Viewer`).
5. **[🛒 Каналы продаж](docs/sales-channels.ru.md)** ([EN](docs/sales-channels.md)) — модули-провайдеры каналов из Marketplace, статусы готовности, платформы и привязка концепций.
6. **[🧩 Расширения и Marketplace](docs/extensions.ru.md)** ([EN](docs/extensions.md)) — установленные модули, каталог Marketplace, обновления, удаление и планировщик перезапуска.
7. **[🎟️ Маркетинг](docs/marketing.ru.md)** ([EN](docs/marketing.md)) — менеджер промокодов (с мгновенным отключением и аналитикой) и настраиваемые/программируемые акции (подарки, исключения, индикаторы статуса блюд).
8. **[👥 Пользователи и группы](docs/users-and-groups.ru.md)** ([EN](docs/users-and-groups.md)) — учётные записи сотрудников (`System → Users`), группы прав (`System → Groups`) и предустановленные роли `Operator` и `Marketer`.
9. **[🔔 Менеджер уведомлений](docs/notifications-manager.ru.md)** ([EN](docs/notifications-manager.md)) — дашборд, типы и шаблоны по событиям, ручная отправка, тест событий и журнал доставок.
10. **[📡 Каналы уведомлений](docs/notification-channels.ru.md)** ([EN](docs/notification-channels.md)) — маршрутизация транспортов, приоритет (вес), стоимость и флаг «Финальный канал» (`stopEscalation`).
11. **[⚙️ Менеджер настроек](docs/settings-manager.ru.md)** ([EN](docs/settings-manager.md)) — маскирование секретов, блокировка ENV, контроль `Restart required`, JSON Schema-валидация и интерактивный дифф-импорт.
12. **[✅ Чек-лист настройки](docs/setup-checklist.ru.md)** ([EN](docs/setup-checklist.md)) — автоматическая проверка обязательных и рекомендуемых шагов запуска с прямыми ссылками.
13. **[📊 Отчёт по заказам](docs/orders-report.ru.md)** ([EN](docs/orders-report.md)) — сводная аналитика заказов и выручки по платформам и статусам.
14. **[🤖 RestoApp Ассистент](docs/ai-assistant.ru.md)** ([EN](docs/ai-assistant.md)) — встроенный потоковый ИИ-ассистент данных на базе OpenHarness, управление контекстом и лимитами.
15. **[🔥 Настройки FCM](docs/fcm-settings.ru.md)** ([EN](docs/fcm-settings.md)) — настройка мобильных (iOS / Android) и браузерных (`Web Config + VAPID`) push-уведомлений Firebase.

---

## 🛠️ Сборка и проверка

```bash
# Пересборка превью аннотаций скриншотов
cd annotator && npm run build:annotations && cd ..

# Сборка статического сайта MkDocs (EN + RU)
.venv/bin/mkdocs build
```

Правила съёмки скриншотов, анонимизации данных, `.meta`-файлов и калибровки аннотаций описаны в [`AGENTS.md`](AGENTS.md) и [`annotator/AGENT_USAGE.md`](annotator/AGENT_USAGE.md).
