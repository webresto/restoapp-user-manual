# ⚙️ Ajustes del sistema

El gestor de ajustes es el único lugar para ver y editar la configuración global de RestoApp, protegiendo los secretos y validando cada cambio.

Ruta: **Menú lateral → Sistema → Configuración** (`/admin/settings-manager`; admite enlaces como `/admin/settings-manager#TZ`)

---

## 📋 Lista, etiquetas y protección de secretos

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/settings_secret_env.es.annotate.yml" markdown="1">
![Ajuste secreto fijado por ENV](screenshots/settings_secret_env.png){ loading=lazy }
  </div>
  <figcaption>Figura 1: Lista con Export / Import y un ajuste secreto fijado por variable de entorno.</figcaption>
</figure>

La lista permite buscar por clave, título o módulo. Las etiquetas indican el comportamiento:

| Etiqueta | Significado |
|----------|-------------|
| **`Type string` / `number` / `boolean` / `json`** | Tipo de dato y control de edición. |
| **`Required`** | Necesario para funcionar (lo controla la [Lista de configuración](setup-checklist.md)). |
| **`Secret`** | Solo escritura (`••••••••`); el valor nunca se envía al navegador. |
| **`Set via ENV`** | Fijado por una variable de entorno, que tiene prioridad; se cambia en el despliegue del contenedor. |
| **`Read only`** | Estado gestionado por el sistema. |
| **`Restart required`** | Se guarda ya, pero se aplica tras reiniciar. |

---

## ✏️ Edición, validación y reinicio

![Edición de un ajuste](screenshots/settings_edit_25.png)
*Figura 2: Ajuste booleano que requiere reinicio, con su valor por defecto.*

- **Validación en vivo** según el esquema JSON del ajuste; un valor no válido desactiva **Save**.
- **Reset to default** restaura el valor por defecto.
- **Aviso de reinicio pendiente**: lista las claves modificadas hasta que se reinicie el proceso.

---

## 📤 Exportar e importar

- **Export** descarga en `.json` los ajustes no secretos.
- **Import** compara el archivo antes de escribir: cada clave aparece como cambiada o sin cambios; las de solo lectura o fijadas por ENV se omiten y los secretos siguen ocultos. Seleccione las claves y pulse **Apply**.

---

## 🔐 Carrito solo para usuarios identificados

Este ajuste está disponible en versiones posteriores a la que cubre este manual.

`REQUIRE_AUTH_FOR_CART` (`boolean`, desactivado por defecto).

- **Activado**: un invitado no puede abrir un carrito ni añadir platos sin iniciar sesión.
- **Desactivado**: el carrito de invitado funciona como siempre.

Se aplica de inmediato, sin reiniciar. El carrito creado en el mismo dispositivo antes de iniciar sesión pasa a la cuenta.

> [!WARNING]
> Defina este valor solo en el gestor de ajustes, no con variables de entorno: allí los booleanos se leen como texto y `REQUIRE_AUTH_FOR_CART=false` **activa** el modo tras el reinicio.
