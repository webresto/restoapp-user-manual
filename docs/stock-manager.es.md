# 📦 Gestión de stock (lista de agotados)

La **Gestión de stock** controla en tiempo real la disponibilidad de platos y categorías: revisar lo que detuvo el RMS (por ejemplo, iiko), ajustar las raciones disponibles, ocultar platos promocionales o desactivarlos por completo.

Ruta: **Menú lateral → Catálogo → Gestión de stock** (`/admin/stock-manager`)

---

## 🚫 Agotados

La sección se abre en la pestaña **Agotado**: platos con stock limitado, incluidos los de saldo cero (`balance = 0`), sincronizados desde el RMS o definidos manualmente.

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/stock_out_of_stock.es.annotate.yml" markdown="1">
![Artículos con stock limitado](screenshots/stock_out_of_stock.png){ loading=lazy }
  </div>
  <figcaption>Figura 1: Artículos con stock limitado; con saldo cero el artículo queda agotado.</figcaption>
</figure>

---

## 🔍 Explorar el stock

La pestaña **Explorar** permite recorrer las carpetas del menú y gestionar categorías y platos.

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/stock_overview.es.annotate.yml" markdown="1">
![Explorar el stock](screenshots/stock_overview.png){ loading=lazy }
  </div>
  <figcaption>Figura 2: Pestaña Explorar y grupos del catálogo.</figcaption>
</figure>

### Control de grupos (el ojo)

Cada carpeta tiene un botón con un **ojo**. Al apagarlo, la categoría se oculta en la tienda (visibilidad comercial) sin romper los enlaces directos ni las promociones.

### Acciones sobre los platos de un grupo

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/stock_product_actions.es.annotate.yml" markdown="1">
![Acciones sobre platos](screenshots/stock_product_actions.png){ loading=lazy }
  </div>
  <figcaption>Figura 3: Acciones masivas de disponibilidad y visibilidad.</figcaption>
</figure>

Cada plato tiene tres controles independientes:

1. **Desactivar / Permitir (`enable`)**: un plato desactivado no se puede pedir, añadir al carrito ni regalar.
2. **Esconder / Espectáculo (mostrar) (`visible`, el ojo)**: oculta el plato en los listados, pero se puede seguir pidiendo mediante códigos promocionales y regalos automáticos (véase [Marketing](marketing.md)).
3. **Establecer saldo (`balance`)**: raciones disponibles (`0` = agotado; `-1` = ilimitado, **Establecer ilimitado**). Si está activa la sincronización de agotados con el RMS, sus datos sobrescriben los saldos manuales salvo que `NO_SYNC_OUT_OF_STOCKS` esté activado en los [Ajustes](settings-manager.md) (requiere reinicio).

### Filtros, orden y vista de lista

- **Mostrar todo**: incluye los artículos ocultos y desactivados.
- Orden: **Activo primero** (por defecto), **Por orden** (orden del catálogo o del RMS), **Nombre (A-Z)** y **Nombre (Z-A)**.

![Ordenación](screenshots/stock_sorting.png)
*Figura 4: Modos de ordenación.*

- **Vista de lista**: tabla compacta para revisar muchos platos rápidamente.

![Vista de lista](screenshots/stock_list_view.png)
*Figura 5: Vista compacta en lista.*

> [!TIP]
> Use **Desactivar** para retirar un artículo de todas partes, y el **ojo** para ocultar un plato de regalo del menú público sin desactivarlo para las promociones.
