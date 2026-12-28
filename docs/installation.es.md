# Instalación y configuración inicial

## Instalar RestoApp

Siga las [instrucciones oficiales de instalación](https://webresto.github.io/restoapp/install.html), enlazadas desde **How to install** en [restoapp.org](https://restoapp.org/). Esa guía cubre el despliegue; los pasos siguientes empiezan cuando su instancia de RestoApp ya está en marcha.

## Crear el primer administrador

1. Abra el panel de administración en `https://<su-dominio>/admin`.
2. En una instancia nueva, cree el primer administrador: elija un nombre de usuario, escriba y confirme la contraseña y seleccione **ES** en **Locale** para ver el panel en español. Guarde las credenciales en un lugar seguro.
3. Pulse **Create** e inicie sesión con la cuenta creada. Se abrirá el asistente de configuración.

![Crear el primer administrador](screenshots/installation_admin.png)
*Figura 1: Formulario del primer administrador en una instalación limpia.*

## Indicar los datos del proyecto

![Asistente About Project](screenshots/installation_project.png)
*Figura 2: Configuración inicial del proyecto, con valores de ejemplo.*

Complete los campos obligatorios de **About Project**:

- **Project ID**: identificador técnico de la instalación, no el nombre comercial del restaurante. Al menos tres letras latinas minúsculas, dígitos o guiones; por ejemplo, `demo-restaurant`.
- **Country** y **City**: país y ciudad donde opera el restaurante.
- **Timezone**: zona horaria real del restaurante. De ella dependen los horarios y las fechas de los pedidos; compruebe el valor detectado automáticamente.

Despliegue **Advanced Settings** para revisar la URL del backend, la moneda y el idioma por defecto, y las URL de las páginas de pago y de pedido. Los valores propuestos deben coincidir con su despliegue real. Las direcciones `restaurant.example` de la imagen son solo ejemplos.

![Ajustes avanzados de la instalación](screenshots/installation_advanced.png)
*Figura 3: Ajustes avanzados y botón Próximo.*

> [!WARNING]
> En la versión 2.5 no seleccione **Spanish (es)** en **Default Locale**: la lista lo ofrece, pero el servidor solo acepta `en`, `ru`, `fr` y `de`, y el asistente no se guarda. Este ajuste es independiente del idioma del panel, que puede seguir en español.

Cuando los campos obligatorios sean válidos, pulse **Próximo**. Al terminar el asistente se abre el panel. Continúe con la [Lista de configuración](setup-checklist.md) para revisar lo que falta antes de aceptar pedidos.
