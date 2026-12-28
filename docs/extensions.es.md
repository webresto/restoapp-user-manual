# 🧩 Extensiones y Marketplace

**Extensiones** permite ver los módulos WebResto instalados, instalar integraciones desde el Marketplace de RestoApp, actualizar versiones, eliminar extensiones que no sean del sistema y decidir cuándo se reinicia el servidor.

Ruta: **Menú lateral → Tienda → Extensiones** (`/admin/modules/versions`)

---

## 📦 Extensiones instaladas

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/extensions_installed.es.annotate.yml" markdown="1">
![Extensiones instaladas](screenshots/extensions_installed.png){ loading=lazy }
  </div>
  <figcaption>Figura 1: Versiones instaladas, botón Instalar módulo y botones Eliminar.</figcaption>
</figure>

Cada fila muestra el nombre del paquete (`appId`) y su versión:

- Las **extensiones gestionadas** (`base-pages`, `base-promotions`, `simple-navigation`, adaptadores de pago o RMS, proveedores de canales) se pueden actualizar o eliminar.
- Los **paquetes del sistema** (`@webresto/core`, `@webresto/graphql`) solo se muestran; no se pueden eliminar.

### Actualizar una extensión

Si la instancia tiene licencia y hay una versión compatible más reciente, la fila muestra **`Version X.Y.Z is available`** y el botón **Update**, que descarga la versión y programa el reinicio.

### Eliminar una extensión

Pulse **Eliminar** y confirme. Se borran los archivos y ajustes del módulo y los canales de venta sin modificar que registró.

> [!WARNING]
> Eliminar un módulo activo de pagos, RMS, notificaciones o canal de venta desactiva esa integración tras el reinicio. Compruebe antes que ninguna tienda dependa de él.

---

## 🛍️ Instalar desde el Marketplace

También puede consultar el catálogo público en la web: [marketplace.restoapp.org](https://marketplace.restoapp.org/).

Pulse **Instalar módulo** (o siga un enlace **Install provider** desde [Canales de venta](sales-channels.md)) para abrir el catálogo (`/admin/modules/catalog`).

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/extensions_catalog.es.annotate.yml" markdown="1">
![Catálogo del Marketplace](screenshots/extensions_catalog.png){ loading=lazy }
  </div>
  <figcaption>Figura 2: Agregar módulo — búsqueda, filtros por grupo y etiquetas, e instalación en un clic.</figcaption>
</figure>

| Filtro | Descripción |
|--------|-------------|
| **Buscar** | ID, título, descripción, categoría o etiquetas. |
| **Grupo** | Categoría funcional (tiendas, pagos, reparto, mensajeros…). |
| **Tags** | Etiquetas separadas por comas, como `sales-channel`, `iiko`, `popup`. |

Pulse **Apply filters** y después **Instalar**. Los módulos no incluidos en la licencia aparecen como *Unavailable for this license*.

---

## 🔄 Reinicio y asistente de configuración

Instalar, actualizar o eliminar una extensión requiere reiniciar el proceso:

- **Reinicio a medianoche**: por defecto se programa a las **`00:00` (hora del servidor)** y aparece un aviso en la página.
- **Restart now**: reinicia de inmediato desde ese aviso.

Si el módulo necesita configuración, tras el reinicio se abre el **asistente** (`/admin/install/:id`).
