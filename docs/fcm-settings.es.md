# 🔥 Ajustes de FCM (push móvil y del navegador)

RestoApp integra Firebase Cloud Messaging con dos transportes que comparten una clave de cuenta de servicio:

- **`fcm-mobile`**: notificaciones para aplicaciones **iOS y Android** (`/admin/firebase-notifications/mobile`).
- **`fcm-web`**: **push del navegador** (`/admin/firebase-notifications/web`).

Cómo abrirlos: **Notificaciones → Canales de notificación → Configure →** junto a `fcm-mobile` o `fcm-web`.

> **Problema conocido de esta versión.** Ambas páginas pueden mostrar `window.axios is not a function` al cargar (se ve en la figura 1). Si aparece, contacte con el administrador de RestoApp antes de cambiar los ajustes de FCM.

---

## 📱 1. Push móvil (iOS / Android)

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/fcm_mobile_settings.es.annotate.yml" markdown="1">
![Ajustes de push móvil](screenshots/fcm_mobile_settings.png){ loading=lazy }
  </div>
  <figcaption>Figura 1. Carga del archivo JSON de la cuenta de servicio.</figcaption>
</figure>

1. Abra la [consola de Firebase](https://console.firebase.google.com) → **Project settings** → **Service accounts**.
2. Pulse **Generate new private key** para descargar el `.json`.
3. En la página de push móvil pulse **Cargar archivo JSON** (o arrástrelo) y después **Guardar**.
4. Compruebe que `fcm-mobile` esté activado en [Canales de notificación](notification-channels.md).

> [!WARNING]
> La clave privada se guarda como secreto en `FCM_SERVICE_ACCOUNT_KEY` y **nunca vuelve al navegador**. La tarjeta de la clave muestra solo `project_id`, `client_email` y `private_key_id`.

### APNs para iOS

Para iPhone y iPad, suba la clave **APNs (`.p8`)** o el certificado de Apple en la consola de Firebase (Cloud Messaging) y marque después la confirmación opcional en la página móvil.

---

## 🌐 2. Push del navegador

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/fcm_web_settings.es.annotate.yml" markdown="1">
![Ajustes de push del navegador](screenshots/fcm_web_settings.png){ loading=lazy }
  </div>
  <figcaption>Figura 2: Campos Web config y VAPID.</figcaption>
</figure>

Además de la cuenta de servicio común, hace falta la configuración pública `FCM_WEB_CONFIG`:

1. En **Project settings → General → Your apps** elija o cree la **aplicación web (`</>`)** y copie su `firebaseConfig` (o súbalo con **Cargar web config JSON**). Obligatorios: `apiKey`, `projectId`, `messagingSenderId`, `appId`.
2. En **Cloud Messaging → Web Push certificates** genere un par de claves y pegue la clave pública en **`vapidKey`**.
3. Pulse **Guardar** y compruebe que `fcm-web` esté activado.

Con el canal activo, RestoApp inicializa `firebase-admin`, publica el fragmento `firebase` para la tienda y elimina los tokens de dispositivo no válidos.
