# 📖 Manual de usuario de RestoApp

**Para RestoApp 2.5**

## Primer acceso y panel principal

- **[Instalación y configuración inicial](installation.md)**: instale RestoApp, cree el primer administrador y complete el asistente del proyecto.
- **Protección del acceso (PoW CAPTCHA)**: la pantalla de inicio de sesión bloquea los ataques de fuerza bruta con una CAPTCHA automática de prueba de trabajo, que el navegador resuelve a través de HTTPS o en `localhost`. *(Solo en entornos locales de desarrollo sin HTTPS, el administrador puede definir `ENABLE_ADMIN_CAPTCHA=false` en modo de desarrollo.)*
- **Widgets y barra superior**: la pantalla de inicio resume el estado del establecimiento (número de platos, pedidos de hoy, platos agotados, canales de venta activos y progreso de la lista de configuración). La barra superior ofrece la búsqueda global, el cambio de tema claro u oscuro y el acceso a **RestoApp Assistant**.

## Secciones del sistema

- **Catálogo y operación:** [Catálogo de productos](catalog.md), [Gestión de stock](stock-manager.md), [Gestión de pedidos](orders.md) e [Informe de pedidos](orders-report.md).
- **Tienda y crecimiento:** [Canales de venta](sales-channels.md), [Extensiones y Marketplace](extensions.md) y [Marketing](marketing.md). Catálogo de módulos: [marketplace.restoapp.org](https://marketplace.restoapp.org/).
- **Comunicaciones:** [Notificaciones](notifications-manager.md), [Canales de notificación](notification-channels.md) y [Ajustes de FCM](fcm-settings.md).
- **Administración e IA:** [Usuarios y grupos](users-and-groups.md), [Ajustes del sistema](settings-manager.md), [Lista de configuración](setup-checklist.md) y [RestoApp Assistant](ai-assistant.md).

## Cómo usar este manual

Elija un tema en el menú lateral **Secciones del sistema**, utilice la búsqueda superior para localizar ajustes o campos, y cambie de idioma en la cabecera.

> [!NOTE]
> La traducción al español del panel de RestoApp 2.5 es parcial: algunas pantallas muestran textos en inglés. En este manual los nombres de botones y pestañas aparecen tal como se ven en pantalla.

---
*El equipo de RestoApp*
