# ✅ Lista de configuración

Sigue los pasos necesarios para que una instancia de RestoApp pueda recibir pedidos. Comprueba los ajustes, proveedores y datos en cada visita, sin bloquear el resto del panel.

Ruta: **Menú lateral → Sistema → Lista de configuración** (`/admin/setup-checklist`), o el indicador de progreso del panel principal.

---

## Resumen

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/setup_checklist_overview.es.annotate.yml" markdown="1">
![Lista de configuración](screenshots/setup_checklist_overview.png){ loading=lazy }
  </div>
  <figcaption>Figura 1: Progreso general, estado de cada paso y enlaces Go to setup.</figcaption>
</figure>

Cuando todas las comprobaciones obligatorias pasan aparece **Ready to go**; en caso contrario se indica cuántos pasos faltan.

| Nivel | Significado |
|-------|-------------|
| **Required** | Obligatorios (zona horaria, URL del proyecto, al menos un [canal de venta](sales-channels.md) activo). No se pueden ocultar ni posponer. |
| **Recommended** | Muy aconsejables (zonas de reparto, horarios, notificaciones). |
| **Optional** | Mejoras no esenciales. |

**Actualizar** repite las comprobaciones y **Show hidden** muestra los elementos ocultos.

---

## Elementos y enlaces

Los pasos se agrupan por área. Cada fila muestra título, descripción, valor actual y **Go to setup**, que lleva a la página o al ajuste exacto (por ejemplo, `/admin/settings-manager#TZ`). Si una comprobación falla o tarda demasiado, aparece como **Could not check** sin afectar al resto.

---

## Ocultar y posponer pasos opcionales

- **Hide** quita el elemento de la lista (se recupera con **Show hidden → Restore**).
- **Snooze for 7 days** lo oculta durante siete días.

> [!TIP]
> Complete primero el grupo **Required** de arriba abajo, incluido un proveedor de [canal de venta](sales-channels.md).
