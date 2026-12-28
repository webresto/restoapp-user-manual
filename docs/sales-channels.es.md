# 🛒 Canales de venta

Un **canal de venta** es una vía para hacer pedidos a través de RestoApp: el sitio web, la aplicación móvil, un quiosco o un mensajero. En **Sales Channels** se gestionan los proveedores de canal instalados, se comprueba si pueden recibir pedidos, se asignan menús y plataformas y se activan o desactivan.

Ruta: **Menú lateral → Tienda → Sales Channels** (`/admin/sales-channels-manager`)

> [!IMPORTANT]
> **Los canales los aportan módulos proveedores.** Instale primero un proveedor desde el [Marketplace](extensions.md); al arrancar, el módulo registra su canal como **Needs setup**, usted completa la configuración en la página del proveedor y, cuando informe **Working**, active el canal.

---

## Por qué importan los canales

Cada pedido guarda su origen en `orderedOnPlatform`. Gestionar los canales aporta:

- **orígenes verificados**: solo un canal activo (activado, en estado **Working** y con su módulo en marcha) cuenta como entrada de pedidos en `SalesChannel.resolve`, en los widgets y en la [Lista de configuración](setup-checklist.md);
- **asignación de plataformas**: un mismo cliente puede informar varios identificadores (`web`, `pwa-ios`, `pwa-android`, `app-ios`) sin duplicar el canal;
- **vínculo con conceptos**: qué menú puede servir cada canal;
- **informes limpios**: pedidos e ingresos por canal en el [Informe de pedidos](orders-report.md).

---

## Estructura de la página

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/sales_channels_overview.es.annotate.yml" markdown="1">
![Canales de venta](screenshots/sales_channels_overview.png){ loading=lazy }
  </div>
  <figcaption>Figura 1. Proyecto en Vietnam con un canal web (su proveedor aún no está instalado) y recomendaciones regionales.</figcaption>
</figure>

1. **All sales channels in marketplace** (arriba a la derecha): abre [Extensiones → Agregar módulo](extensions.md) filtrado por la etiqueta `sales-channel`.
2. **Your sales channels**: una tarjeta por canal con título, clave, tipo, **estado**, etiquetas, interruptor de activación y los botones **Set up** / **Settings**, **Open**, **Edit**, **Eliminar**.
   - Si el módulo proveedor no está instalado o cargado, la tarjeta lo explica, bloquea el interruptor y ofrece **Install provider**.
3. **Recommended for …**: canales sugeridos según el país del proyecto (`COUNTRY_ISO` en los [Ajustes](settings-manager.md)).

| País | Canales sugeridos |
|------|-------------------|
| Estados Unidos (`US`) y Reino Unido (`GB`) | Sitio web, aplicación móvil, pedido por QR en la mesa |
| Vietnam (`VN`) | Sitio web, cuenta oficial de Zalo, página de Facebook / Messenger, pedido por QR |
| Tailandia (`TH`) | Sitio web, cuenta oficial de LINE, pedido por QR |
| Japón (`JP`) | Sitio web, cuenta oficial de LINE, aplicación móvil |

Las recomendaciones con proveedor disponible ofrecen **Install from marketplace**; las que aún no lo tienen muestran **Coming soon** y un acceso a la búsqueda.

---

## Ciclo de vida y estados

El estado que informa el proveedor y el interruptor del operador son independientes:

| Estado | Significado |
|--------|-------------|
| **Working** (`ready`) | Proveedor instalado, en marcha y configurado. Acepta pedidos si el canal está activado. |
| **Needs setup** (`needs_setup`) | Falta configuración. Pulse **Set up**. |
| **Error** (`error`) | Falta el proveedor, falló la comprobación o venció el tiempo de espera. El detalle aparece en la tarjeta. |
| **Disabled** / **Draft** | Canal apagado o aún sin activar. |

> [!NOTE]
> RestoApp no permite activar un canal hasta que su proveedor responda **Working** (`409 Finish setup first`). Los canales creados por un proveedor no se pueden eliminar mientras el módulo siga instalado: desactívelos o desinstale el módulo en [Extensiones](extensions.md).

---

## Editar un canal y añadir más instancias

Si el proveedor admite varias instancias, el botón **Custom channel** al final de la página crea otro canal. **Edit** abre el editor:

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/sales_channels_editor.es.annotate.yml" markdown="1">
![Editor de canal](screenshots/sales_channels_editor.png){ loading=lazy }
  </div>
  <figcaption>Figura 2: Datos, plataformas y conceptos de un canal.</figcaption>
</figure>

| Campo | Descripción |
|-------|-------------|
| **Título** *(obligatorio)* | Nombre visible, por ejemplo *Main website*. |
| **Channel key** *(obligatorio)* | Identificador único que coincide con el origen del pedido (`orderedOnPlatform`). Se genera a partir del título. |
| **Tipo** | Tipo de canal del proveedor (fijo tras la creación). |
| **URL / link** | Dirección pública de la tienda o enlace del bot, usado por **Open**. |
| **Countries** | Códigos ISO separados por comas (`US, GB`). |
| **Platforms** | Identificadores `orderedOnPlatform` separados por comas. Cada uno puede pertenecer a un solo canal. |
| **Conceptos** | Menús permitidos. **Vacío = todos.** |
| **Default concept** | Menú por defecto. |
| **Allow concept switching** | Permite al cliente cambiar entre los conceptos asignados. |
| **Enabled** | Interruptor principal. |

> **Los secretos no se guardan en el canal.** Tokens y claves se gestionan en la pantalla del proveedor o en los [Ajustes](settings-manager.md), ocultos.

---

## Compatibilidad y vista móvil

- Los orígenes de pedidos existentes se conservan al actualizar, de modo que el historial y el [Informe de pedidos](orders-report.md) no cambian; eliminar un canal propio no altera pedidos pasados.
- En pantallas móviles las tarjetas se apilan en una columna y los botones ocupan todo el ancho.
