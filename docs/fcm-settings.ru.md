# 🔥 Настройки FCM (Мобильные и браузерные push-уведомления)

В RestoApp встроен модуль Firebase Cloud Messaging (FCM), регистрирующий сразу два канала доставки на общем серверном ключе Firebase:

- **`fcm-mobile`** — push-уведомления для мобильных приложений **iOS и Android** (`/admin/firebase-notifications/mobile`).
- **`fcm-web`** — **браузерные push-уведомления** для сайтов на компьютерах и смартфонах (`/admin/firebase-notifications/web`).

Как открыть: **Боковая панель → Уведомления → Каналы уведомлений →** нажмите ссылку **Настроить →** напротив **Мобильные push-уведомления (`fcm-mobile`)** или **Браузерные push-уведомления (`fcm-web`)**.

> **Известная ошибка описываемого релиза.** При загрузке обеих страниц настройки может появиться сообщение `window.axios is not a function`. Если вы увидели эту ошибку, обратитесь к администратору RestoApp перед изменением настроек FCM. На скриншотах показаны успешно загруженные формы.

---

## 📱 1. Мобильные push-уведомления (iOS / Android)

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/fcm_mobile_settings.ru.annotate.yml" markdown="1">
![Настройки FCM Mobile push](screenshots/fcm_mobile_settings.png){ loading=lazy }
  </div>
  <figcaption>Рисунок 1. Загрузка JSON сервисного аккаунта на странице мобильных push-уведомлений.</figcaption>
</figure>

1. Откройте [Firebase Console](https://console.firebase.google.com) → **Project settings (Настройки проекта)** → **Service accounts (Сервисные аккаунты)**.
2. Нажмите **Generate new private key** — скачается JSON-файл сервисного аккаунта.
3. На странице мобильных push-уведомлений нажмите **Загрузить JSON-файл** (или перетащите файл в область загрузки), затем нажмите **Сохранить**.
4. Проверьте, что для `fcm-mobile` включён переключатель **Вкл.** в [Каналах уведомлений](notification-channels.md).

> [!WARNING]
> Закрытый сервисный ключ сохраняется в секретной настройке `FCM_SERVICE_ACCOUNT_KEY` и **никогда не возвращается в браузер**. Для проверки в карточке статуса ключа отображаются только несекретные поля: `project_id`, `client_email` и `private_key_id`.

### APNs для iOS

Для доставки уведомлений на iPhone и iPad загрузите ключ **APNs (`.p8`)** или сертификат из **Apple Developer Console** в настройки вашего проекта **Firebase Console → Cloud Messaging**, после чего при желании отметьте подтверждение загрузки APNs на странице канала.

---

## 🌐 2. Браузерные push-уведомления (`FCM Web push`)

Перейдите по ссылке **Браузерные push-уведомления** в описании страницы (или нажмите **Настроить →** у канала `fcm-web` в [Каналах уведомлений](notification-channels.md)).

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/fcm_web_settings.ru.annotate.yml" markdown="1">
![Настройки FCM Web push](screenshots/fcm_web_settings.png){ loading=lazy }
  </div>
  <figcaption>Рисунок 2: Настройка FCM Web push — статус общего сервисного ключа и публичная веб-конфигурация с VAPID-ключом.</figcaption>
</figure>

Помимо общего **Service account JSON** (`FCM_SERVICE_ACCOUNT_KEY`), для работы web-уведомлений заполняется блок **Конфигурация веб-приложения и VAPID** (`FCM_WEB_CONFIG`):

1. В **Firebase Console → Настройки проекта → Общие → Ваши приложения** выберите (или создайте) **Веб-приложение (`</>`)** и загрузите JSON кнопкой **Загрузить JSON конфигурации веб-приложения** либо заполните поля вручную:
   - обязательные поля: `apiKey`, `projectId`, `messagingSenderId`, `appId` (дополнительно: `authDomain`, `storageBucket`, `measurementId`).
2. Откройте **Настройки проекта → Cloud Messaging → Веб-конфигурация → Сертификаты Web Push**, нажмите **Generate key pair** (если пара ещё не создана) и вставьте открытый ключ в поле **`vapidKey`**.
3. Нажмите **Сохранить**. Проверьте, что для `fcm-web` включён переключатель **Вкл.** в [Каналах уведомлений](notification-channels.md).

После сохранения сервер сразу инициализирует `firebase-admin`, публикует публичный конфиг для фронтенда только при включённом канале и автоматически очищает устаревшие push-токены устройств при ошибках отправки.
