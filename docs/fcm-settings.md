# 🔥 FCM Settings (Mobile & Browser Push)

RestoApp 2.5 ships with built-in Firebase Cloud Messaging (FCM) support providing two distinct delivery transports that share a single Firebase Admin service account key:

- **`fcm-mobile`** — push notifications for native **iOS and Android** apps (`/admin/firebase-notifications/mobile`).
- **`fcm-web`** — **Browser web push** notifications for desktop and mobile browsers (`/admin/firebase-notifications/web`).

How to open: **Sidebar → Notifications → Notification channels →** click **Configure →** next to **Mobile push (`fcm-mobile`)** or **Browser push (`fcm-web`)**.

> **Known issue in RestoApp 2.5.** Both configuration pages can display `window.axios is not a function` when loading. If you see this error, contact your RestoApp administrator before changing the FCM settings. The screenshots show the forms after a successful load.

---

## 📱 1. FCM Mobile push (iOS / Android)

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/fcm_mobile_settings.en.annotate.yml" markdown="1">
![FCM Mobile push settings](screenshots/fcm_mobile_settings.png){ loading=lazy }
  </div>
  <figcaption>Figure 1. Upload the service account JSON file on the Mobile push page.</figcaption>
</figure>

1. Open [Firebase Console](https://console.firebase.google.com) → **Project settings** → **Service accounts**.
2. Click **Generate new private key** to download the service account `.json` file.
3. On the **FCM Mobile push** page, click **Upload JSON file** (or drag and drop the file), then click **Save**.
4. Check that **Enabled** is on for `fcm-mobile` in [Notification Channels](notification-channels.md).

> [!WARNING]
> The private key is stored as a masked secret in `FCM_SERVICE_ACCOUNT_KEY` and is **never sent back to the browser**. After saving, the **Key** summary card confirms only non-secret identifiers (`project_id`, `client_email`, `private_key_id`).

### APNs for iOS

To deliver notifications to iPhone and iPad devices, upload your Apple **APNs Auth Key (`.p8`)** or certificate inside **Apple Developer Console → Firebase Console (Cloud Messaging)**. Once done, you can mark the optional APNs confirmation toggle on the mobile FCM page.

---

## 🌐 2. FCM Web push (browsers)

Click the **Browser push** link in the header (or **Configure →** next to `fcm-web` in [Notification Channels](notification-channels.md)) to configure browser push notifications.

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/fcm_web_settings.en.annotate.yml" markdown="1">
![FCM Web push settings](screenshots/fcm_web_settings.png){ loading=lazy }
  </div>
  <figcaption>Figure 2: FCM Web push (browsers) — shared Service Account status and public Web config & VAPID fields.</figcaption>
</figure>

In addition to the shared **Service account JSON** (`FCM_SERVICE_ACCOUNT_KEY`), browser push requires the public **Web config and VAPID** (`FCM_WEB_CONFIG`):

1. In **Firebase Console → Project settings → General → Your apps**, select (or create) your **Web app (`</>`)** and copy its `firebaseConfig` JSON (or upload it via **Upload web config JSON**):
   - Required fields: `apiKey`, `projectId`, `messagingSenderId`, `appId` (optional: `authDomain`, `storageBucket`, `measurementId`).
2. Open **Project settings → Cloud Messaging → Web configuration → Web Push certificates**, click **Generate key pair** (if none exists), and paste the public key into **`vapidKey`**.
3. Click **Save**. Check that **Enabled** is on for `fcm-web` in [Notification Channels](notification-channels.md).

Once enabled, RestoApp initializes `firebase-admin` immediately, exposes the public `firebase` snippet to the storefront only while the channel is active, and automatically prunes invalid device tokens on delivery errors.
