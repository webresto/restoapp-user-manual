# 🔔 Gestión de notificaciones

La sección **Notificaciones** reúne estadísticas, reglas y plantillas, canales, envíos manuales, pruebas de eventos e historial en cuatro pestañas.

Ruta: **Menú lateral → Notificaciones → Notificaciones** (`/admin/notifications-manager`)

---

## 📊 1. Dashboard

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/notifications_dashboard.es.annotate.yml" markdown="1">
![Panel de notificaciones](screenshots/notifications_dashboard.png){ loading=lazy }
  </div>
  <figcaption>Figura 1: Las cuatro pestañas, los indicadores y la distribución por estado.</figcaption>
</figure>

Elija el periodo (**7 / 30 / 90 days**) y pulse **Actualizar**:

- **Indicadores**: total de notificaciones, coste total, coste medio y canales usados.
- **Por canal y por estado**: enviadas, leídas, pendientes y fallidas.
- **Gráficos diarios** de volumen y coste por canal.

---

## 🧩 2. Configuración (tipos, reglas y plantillas)

Define **qué** mensajes se envían automáticamente ante eventos como `order_accepted`, `order_on_the_way`, códigos OTP o felicitaciones.

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/notifications_types.es.annotate.yml" markdown="1">
![Tipos de notificación](screenshots/notifications_types.png){ loading=lazy }
  </div>
  <figcaption>Figura 2: Catálogo de eventos, tipo nuevo y pestañas de un tipo.</figcaption>
</figure>

- **Events**: eventos registrados y sus variables de plantilla (`order`, `user`, `customer`…).
- **+ Add Type** o un tipo existente abre cuatro pestañas:
  1. **General**: nombre, clave `snake_case` fija, descripción, evento, prioridad, activación, **Important** (ignora el límite de canales en avisos críticos) y **Send delay (sec)**.
  2. **Delivery Rules**: **Waterfall** (prueba canales por prioridad y escala según `read` o `delivered`) o canales fijos, y presupuesto por mensaje (`maxDeliveryCost` o `NOTIFICATION_MAX_COST_PER_MESSAGE`). Los canales gratuitos se prueban primero.
  3. **Templates**: título y texto con variables, traducciones por idioma y variantes por canal.
  4. **Logs & Test**: envíos recientes y prueba de renderizado.

---

## 📡 3. Canales

La pestaña **Canales** muestra la misma tabla que [Canales de notificación](notification-channels.md).

---

## 📋 4. Activity (historial, envío manual y prueba)

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/notifications_list.es.annotate.yml" markdown="1">
![Actividad y filtros](screenshots/notifications_list.png){ loading=lazy }
  </div>
  <figcaption>Figura 3: Historial, envío y prueba, con sus filtros.</figcaption>
</figure>

### Historial y reintento

Filtre por texto, estado, grupo de destinatarios, fecha, ID de pedido, canal, número de intentos o destinatario. Al pulsar una fila se abren los **Detalles de notificación**: texto, estado, intentos, coste, enlaces al usuario y al pedido, **Carga útil** (JSON) y **Registros**.

![Detalles de una notificación](screenshots/notifications_detail.png)
*Figura 4: Detalles, registros por intento y botón Reintentar entrega.*

En las notificaciones fallidas, **Reintentar entrega** vuelve a enviarlas por los canales disponibles.

### Enviar notificación

Requiere el permiso `Notifications manage`:

- Elija el grupo de destinatarios (usuario o gerente).
- Para un usuario, busque por nombre, teléfono, correo, ID de pedido o **UserDevice ID**; puede apuntar a un solo dispositivo sin escalado.
- Indique título, texto, insignia (`info` / `error`), importancia, carga útil JSON y canales.

### Send test

Lanza un evento en modo **simulación** (por defecto) con datos de ejemplo, para ver qué tipos se activan y cómo quedan las plantillas.
