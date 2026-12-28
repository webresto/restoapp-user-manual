# 📡 Canales de notificación

Esta página configura el envío por push móvil, push del navegador, SMS, correo y adaptadores del Marketplace, además de la prioridad, el coste y el fin del escalado.

Ruta: **Menú lateral → Notificaciones → Canales de notificación** (`/admin/notification-channels`)

> Aquí se gestionan los **transportes**. Las reglas, plantillas y el historial están en [Notificaciones](notifications-manager.md).

---

## 📋 Tabla de canales

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/notification_channels_list.es.annotate.yml" markdown="1">
![Canales de notificación](screenshots/notification_channels_list.png){ loading=lazy }
  </div>
  <figcaption>Figura 1: Estado, activación, peso, coste y canal final.</figcaption>
</figure>

| Columna | Descripción |
|---------|-------------|
| **Channel** | Nombre y clave del adaptador (`fcm-mobile`, `fcm-web`). |
| **Estado** | Listo o **No configurado**, con el enlace **Configure →** (véase [Ajustes de FCM](fcm-settings.md)). |
| **Activado** | Permite usar el canal. |
| **Grupos** | Destinatarios que atiende (`user`, `manager`, `device`). |
| **Peso** | Orden en la cascada de entrega. |
| **Costo** | Coste por mensaje (`0` = gratis). Los gratuitos van primero; los de pago consumen el presupuesto. |
| **Canal final** | Detiene el escalado (`stopEscalation`) cuando este canal entrega el mensaje. |
| **Forzar envío** | Envía por este canal aunque otro anterior haya tenido éxito. |
| **Class** | Clase del adaptador. |

**Actualizar canales** vuelve a leer los adaptadores registrados. Puede instalar más desde [Extensiones](extensions.md).

---

## 🛑 Escalado y canal final

Con la estrategia **Waterfall** por falta de lectura (`escalateBy: read`), RestoApp espera `NOTIFICATION_UNREAD_ESCALATION_MINUTES` y, si no se ha abierto el mensaje, pasa al canal siguiente (normalmente un SMS de pago).

Canales como el correo entregan sin confirmar la lectura. Marque en ellos **Canal final**: la entrega detiene el escalado (`escalationExhausted`) y evita el SMS.

---

## 🔐 Permisos

- **`Notifications view`** (`notifications-manager-view`) permite consultar.
- Para cambiar activación, peso, coste o canal final se necesita **`Notifications manage`** (`notifications-manager-manage`), en [Grupos](users-and-groups.md).

> [!WARNING]
> Un canal desactivado o mal configurado detiene todas las reglas que dependen de él. Tras los cambios, revise la pestaña **Activity** o use **Send test**.
