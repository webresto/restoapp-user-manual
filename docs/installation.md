# Installation and first-time setup

## Install RestoApp

Follow the [official installation instructions](https://webresto.github.io/restoapp/install.html) linked from **How to install** on [restoapp.org](https://restoapp.org/). The installation guide covers deployment; the steps below start after your RestoApp instance is running.

## Create the first administrator

1. Open your instance's admin panel at `https://<your-domain>/admin`. Use the address configured for your installation.
2. On a fresh instance, create the first administrator: choose a login, enter and confirm a password, and select the administrator's interface language. Store the credentials securely.
3. Select **Create**, then sign in with the account you just created. The initial setup wizard opens.

![Create the first administrator](screenshots/installation_admin.png)
*Figure 1: The first-administrator form on a clean installation.*

## Enter project details

![About Project wizard](screenshots/installation_project.png)
*Figure 2: The initial project setup, with example values.*

Complete the required fields on **About Project**:

- **Project ID** — the technical identifier of this installation, not the restaurant's display name. Use at least three lowercase Latin letters, digits or hyphens; for example, `demo-restaurant`.
- **Country** and **City** — where the restaurant operates.
- **Timezone** — the restaurant's actual timezone. Working hours and order dates use it; check any automatically detected value.

Expand **Advanced Settings** to review the backend URL, default currency and locale, and the storefront checkout and order-page URLs. The form suggests values, but they must match your actual deployment. The `restaurant.example` addresses in the illustration are examples only.

![Advanced installation settings](screenshots/installation_advanced.png)
*Figure 3: Advanced settings and the Next button.*

Once the required fields are valid, select **Next**. When the wizard finishes, the admin dashboard opens. Continue with the [Setup Checklist](setup-checklist.md) to review what remains before accepting orders.
