# 🎟️ Marketing

**Marketing** reúne dos áreas con formularios, **Códigos promocionales** y **Promociones**, para lanzar descuentos y regalos, seguir su uso y pausarlos al momento sin editar JSON.

Ruta: **Menú lateral → Marketing**

> Un **código promocional** no hace nada por sí solo: al introducirlo en el carrito activa las **promociones** vinculadas. Cree primero la promoción y después el código.

---

## 🏷️ Códigos promocionales

Ruta: **Marketing → Códigos promocionales** (`/admin/promocodes-manager`)

Tres pestañas: **Dashboard**, **Códigos promocionales** y **Activity**.

### Dashboard

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/marketing_promocodes_dashboard.es.annotate.yml" markdown="1">
![Panel de códigos promocionales](screenshots/marketing_promocodes_dashboard.png){ loading=lazy }
  </div>
  <figcaption>Figura 1: Indicadores a 7, 30 o 90 días, aplicaciones por día y códigos principales.</figcaption>
</figure>

Elija el periodo (**7 / 30 / 90 days**) y pulse **Actualizar**:

| Tarjeta | Significado |
|---------|-------------|
| **Códigos activos** | Códigos activos y habilitados sobre el total |
| **Aplicaciones** | Pedidos con código en el periodo |
| **Descuento total** | Suma de descuentos concedidos |
| **Descuento medio** | Media por aplicación |

Debajo: **Aplicaciones a lo largo del tiempo**, **Códigos promocionales principales** y **Estado de aplicación**.

### Lista y editor de códigos

![Lista de códigos promocionales](screenshots/marketing_promocodes_list.png)
*Figura 2: Lista de códigos con filtros y estado.*

- **Búsqueda y filtros**: por código, descripción o promoción, estado, disponibilidad y vínculo con promociones.
- **Enlaces directos**: `/admin/promocodes-manager#id/<id>` o `#code/<code>`.

| Campo | Descripción |
|-------|-------------|
| **Code** | Lo introduce el cliente; se recorta y se convierte a mayúsculas. **Generate** crea uno aleatorio. |
| **Código activado** | Interruptor principal (`enable`); al apagarlo deja de aplicarse de inmediato. |
| **Description** *(obligatorio)* | Nota del operador que queda en el pedido. |
| **Type** | *Static (un código)*; los demás tipos están reservados. |
| **Promociones vinculadas** | Una o varias, con un resumen de su efecto. |
| **Periodo de validez** | Fechas de inicio y fin opcionales. |
| **Advanced** | ID externo, prefijo en mayúsculas, horario (`workTime`) y datos propios en JSON. |

Puede **guardar**, **duplicar** como borrador o **eliminar** el código.

### Activity

![Actividad de códigos promocionales](screenshots/marketing_promocodes_activity.png)
*Figura 3: Pedidos en los que se introdujo un código.*

Muestra fecha y hora, código, pedido, descuento y estado (**Aplicado** o no válido). Pulse una fila para ver el detalle.

---

## 🔖 Promociones

Ruta: **Marketing → Promociones** (`/admin/promotions-manager`)

- **Configurada**: se crea y edita en el panel con un formulario (con vista **JSON** opcional).
- **Programada**: la registra un módulo en código; solo permite cambiar la activación y la prioridad.

![Lista de promociones](screenshots/marketing_promotions_list.png)
*Figura 4: Promociones con filtros por tipo y estado.*

### Formulario de promoción configurada

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/marketing_promotions_form.es.annotate.yml" markdown="1">
![Formulario de promoción](screenshots/marketing_promotions_form.png){ loading=lazy }
  </div>
  <figcaption>Figura 5: Editor de una promoción, con el selector Formulario / JSON.</figcaption>
</figure>

| Bloque | Campos y comportamiento |
|--------|-------------------------|
| **Básico** | **Nombre** y **descripción** *(obligatorios)*, **Conceptos** (vacío = `origin`), **Activado** y **Prioridad** (un valor menor se aplica antes). |
| **Descuento** | **Porcentaje** o **Importe fijo**. |
| **Se aplica a** | Todo el carrito o artículos elegidos (grupos y platos), forma de entrega, exclusión de modificadores (`excludeModifiers`) y exclusiones. |
| **Avisos de estado** | Los platos elegidos muestran una advertencia si están eliminados, desactivados, no a la venta, ocultos o agotados. |
| **Comportamiento** | Acumulable o exclusiva (las exclusivas se aplican primero y detienen la acumulación) y visibilidad en la tienda o API (`isPublic`). |
| **Regalo y condiciones** | Importe mínimo para el código, artículos de regalo, umbral y cantidades. |
| **Horario y resumen** | Editor de horario y vista previa en lenguaje claro. |

> [!TIP]
> Para un regalo que no se venda por separado, mantenga el plato **activado** (`enable: true`) en la [Gestión de stock](stock-manager.md) y apague su **ojo** (`visible: false`). En el formulario aparecerá como oculto, pero seguirá valiendo como regalo.
