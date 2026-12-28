# 📊 Informe de pedidos

Resume el volumen, los estados y los ingresos de un periodo, agrupados por origen del pedido (`orderedOnPlatform` / [canales de venta](sales-channels.md)).

Ruta: **Menú lateral → Informes → Informe de pedidos** (`/admin/orders-report`)

---

## 📅 Periodo

Use las flechas **`‹` / `›`** para cambiar de mes, o elija un rango **From / To** y pulse **Apply**. El botón **`↺`** recarga los datos.

---

## 📈 Tabla resumen

Cada fila es una plataforma (`web`, `pwa-ios`, `app-ios`…); la fila **Total** suma todas.

![Informe de pedidos](screenshots/orders_report.png)
*Figura 1: Pedidos por plataforma y estado.*

| Columna | Descripción |
|---------|-------------|
| **Platform** | Origen del pedido, o `—` si no consta |
| **Total** | Pedidos del periodo |
| **Revenue** | Ingresos |
| **Ordered** | Confirmados, pendientes de preparación (`ORDER`) |
| **Cooking** | En cocina (`COOKING`) |
| **On the way** | En reparto (`ON_THE_WAY`) |
| **Done** | Completados (`DONE`) |
| **Rejected** | Cancelados o rechazados (`REJECT`) |
