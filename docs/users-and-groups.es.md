# 👥 Usuarios y grupos (permisos de acceso)

RestoApp separa las **cuentas del personal** (que entran en `/admin`) de los **clientes de la tienda**. El personal y los grupos de permisos se gestionan en **Sistema**.

Ruta: **Sistema → Usuarios** (`/admin/model/User`) y **Sistema → Grupos** (`/admin/model/Group`)

> [!NOTE]
> Los clientes y sus cuentas de fidelización están en **Plataforma → Usuario** (`/admin/model/Customer`) y **Plataforma → User Devices** (`/admin/model/userdevice`).

---

## 👤 Cuentas del personal

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/admin_users_list.es.annotate.yml" markdown="1">
![Lista de usuarios](screenshots/admin_users_list.png){ loading=lazy }
  </div>
  <figcaption>Figura 1: Cuentas del personal y marca de administrador.</figcaption>
</figure>

Pulse **crear** para dar de alta a un empleado, o use el menú de la fila para ver, editar o eliminar:

- **Administrador (`isAdministrator`)**: acceso total a secciones, modelos y ajustes.
- **Personal con rol**: deje esa casilla sin marcar, active la cuenta y asígnele uno o varios **grupos**.
- **Idioma y zona horaria**: cada operador elige los suyos.

---

## 🛡️ Grupos y roles por defecto

En el primer arranque se crean dos grupos:

![Grupos por defecto](screenshots/admin_groups_list.png)
*Figura 2: Grupos `Operator` y `Marketer`.*

| Grupo | Acceso preconfigurado |
|-------|-----------------------|
| **Operator** | Widgets, **Pedidos actuales**, lectura y modificación del modelo `Order` y permisos globales `Operator`. |
| **Marketer** | Widgets, catálogo, códigos promocionales, promociones, notificaciones y canales de venta en solo lectura, informe de pedidos, gestión de `Promotion` / `PromotionCode` y permisos globales `Marketer`. |

---

## 🔐 Matriz de permisos

Abra un grupo y pulse **Editar** para asignar **Miembros** y permisos. Guarde con **Ahorrar**.

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/admin_group_permissions.es.annotate.yml" markdown="1">
![Permisos de un grupo](screenshots/admin_group_permissions.png){ loading=lazy }
  </div>
  <figcaption>Figura 3: Miembros del grupo y permisos por modelo de datos.</figcaption>
</figure>

### 1. Permisos de secciones y módulos

- **Catálogo**: catálogo de productos, gestión de stock, navegación.
- **Pedidos e informes**: pedidos actuales, informe de pedidos.
- **Marketing**: códigos promocionales, promociones.
- **Notificaciones y tienda**: permisos separados de lectura (`view`) y gestión (`manage`).
- **Sistema y asistente**: lista de configuración y `RestoApp Assistant` (`ai-assistant-openharness`).
- **Permisos globales de rol**: `Operator can …` y `Marketer can …`, usados por las extensiones.

### 2. Permisos por modelo de datos

Para cada modelo (`dish`, `DishGroup`, `order`, `Customer`, `place`, etc.) se conceden por separado **Create**, **Read**, **Update** y **Delete**.

> [!IMPORTANT]
> Un empleado en varios grupos **suma** sus permisos. Conceda `Delete` en los modelos principales e `isAdministrator` solo a personas de confianza.
