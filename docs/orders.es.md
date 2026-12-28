# 📋 Gestión de pedidos

**Pedidos actuales** muestra los pedidos entrantes en tiempo real (flujo SSE) y permite ver sus detalles y cambiar su estado, en **lista** o en **cuadrícula** (columnas tipo Kanban).

Ruta: **Menú lateral → Pedidos → Pedidos actuales** (`/admin/order-kanban`)

> [!IMPORTANT]
> La **vista de lista** es la recomendada para el trabajo diario con muchos pedidos. Arriba a la derecha puede alternar entre **Vista de cuadrícula** y **Vista de lista**; el navegador recuerda la elección.

---

## 📚 Vista de lista y periodo

![Pedidos en vista de lista](screenshots/orders_stack.png)
*Figura 1: Pedidos actuales en lista, con contadores por estado e indicador de conexión en vivo.*

**Barra de herramientas**

- **Búsqueda**: por ID del pedido, teléfono, cliente o comentario.
- **Periodo del tablero**: por defecto **Hoy** (desde la medianoche local según la zona horaria `TZ` del restaurante), o ventanas de 1, 3, 6, 12 o 24 horas.
- **Indicador de conexión**: confirma las actualizaciones en tiempo real.
- **Tarjetas de estado**: pulse una para filtrar; pulse una fila para abrir los **detalles del pedido** (artículos, modificadores, cliente, entrega o recogida, descuentos y cambios de estado).

**Columnas:** ID del pedido, Estado, Cliente, Total, Creado y Comentario.

---

## 🚀 Ciclo del pedido y validación de la hora

![Pedidos en vista de cuadrícula](screenshots/orders_kanban.png)
*Figura 2: Columnas del ciclo del pedido; cada una se puede plegar.*

1. **Verificar (`CHECKOUT`)**: el cliente está completando el pago.
2. **Pedido (`ORDER`)**: confirmado y a la espera de preparación.
3. **Cocinando (`COOKING`)**: en cocina.
4. **En camino (`ON_THE_WAY`)**: el repartidor lo está entregando.
5. **Entregado (`DONE`)**: completado.
6. **Rechazado (`REJECT`)**: cancelado o rechazado.

> [!NOTE]
> La hora programada de un pedido se valida según la **zona horaria del restaurante (`TZ`)**, no según el reloj del servidor. Si un carrito queda inactivo hasta que pasa la hora elegida, esa hora se borra automáticamente para que no llegue a cocina.

---

## 🧾 Registros del pedido (`Plataforma → Pedidos`)

Para investigar problemas (cálculo de promociones, pagos, confirmaciones del RMS o hooks de Node-RED), abra **Plataforma → Pedidos** (`/admin/model/order`) y edite un pedido.

![Registros del pedido](screenshots/orders_logs_viewer.png)
*Figura 3: Visor de registros con niveles, filtro por módulo, búsqueda y descarga.*

El bloque **Order logs** ofrece:

- **Filtros por nivel**: `Debug`, `Info`, `Warn`, `Error`, con contadores.
- **Filtro por módulo y búsqueda**: `core:order`, `core:promotion`, `core:checkout`, `rms:sync` o adaptadores de pago.
- **Descarga**: exporta la cronología filtrada a un archivo `.txt`.
