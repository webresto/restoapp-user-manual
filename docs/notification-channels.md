# 📡 Notification Channels

The **Notification Channels** page configures delivery through mobile push, browser push, SMS, email, and Marketplace adapters. It also controls delivery priority, per-message cost, and when escalation stops.

Path: **Sidebar → Notifications → Notification channels** (`/admin/notification-channels`)

> This screen manages delivery **transports**. Event rules, templates, and delivery history live in the [Notifications Manager](notifications-manager.md).

---

## 📋 Channel routing table

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/notification_channels_list.en.annotate.yml" markdown="1">
![Notification channels list](screenshots/notification_channels_list.png){ loading=lazy }
  </div>
  <figcaption>Figure 1: Notification channels — readiness status, enabled switch, weight, cost, and Final channel (stop escalation).</figcaption>
</figure>

Each registered transport displays:

| Column | Description |
|--------|-------------|
| **Channel** | Display name and adapter key (e.g. `Mobile push (fcm-mobile)`, `Browser push (fcm-web)`). |
| **Status** | Live readiness (`Ready` or `Not configured`) with a **Configure →** link to the adapter's credentials screen (such as [FCM Settings](fcm-settings.md)). |
| **Enabled** | Master switch allowing the dispatcher to route notifications through this channel. |
| **Groups** | Recipient groups served by this transport (`user`, `manager`, `device`). |
| **Weight** | Priority order in the delivery waterfall when multiple channels can reach the recipient. |
| **Cost** | Cost per message in budget units (`0` = free). Free channels are tried first; paid channels draw from the notification's delivery budget (`maxDeliveryCost`). |
| **Final channel** | Stops unread escalation (`stopEscalation`) once this channel delivers the message — essential for messengers and bots that do not report read receipts (see below). |
| **Force send** | Forces delivery through this channel even if an earlier channel already succeeded. |
| **Class** | Implementing adapter class (e.g. `FCMMobileChannel`, `FCMWebChannel`). |

Click **Refresh channels** (top right) to re-read registered adapters, or install additional notification channel modules from [Extensions & Marketplace](extensions.md).

---

## 🛑 Escalation & the "Final channel" toggle

When a notification type uses the **Waterfall** strategy and escalates on **unread** (`escalateBy: read`), RestoApp waits `NOTIFICATION_UNREAD_ESCALATION_MINUTES` after a delivery and, if the recipient has not opened the notification, escalates to the next channel (typically a paid SMS fallback).

Some channels, such as email, can deliver a message without sending a read receipt back to RestoApp. Turn on **Final channel** for those channels. When delivery through a final channel succeeds, RestoApp marks the notification `escalationExhausted` and skips the SMS fallback.

---

## 🔐 View vs. manage permissions

- Administrators and roles with **`Notifications view`** (`notifications-manager-view`) can inspect channel readiness and routing weights.
- Changing **Enabled**, **Weight**, **Cost**, or **Final channel** requires **`Notifications manage`** (`notifications-manager-manage`) in [System → Groups](users-and-groups.md).

> [!WARNING]
> Disabling or misconfiguring a channel halts every notification rule that depends on it. After updating channel settings, check the [Notifications Manager](notifications-manager.md) **Activity** tab or run **Send test**.
