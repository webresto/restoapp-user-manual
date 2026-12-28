# 🤖 RestoApp Assistant

**RestoApp Assistant** (basado en OpenHarness) es el asistente de datos con IA integrado. Permite preguntar en lenguaje natural por pedidos, platos, promociones, ajustes y herramientas MCP, sin SQL.

Ruta: **Menú lateral → Tools → RestoApp Assistant** (`/admin/openharness-agent`) o el icono del asistente en la barra superior.

---

## 💬 Chat y controles

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/ai_assistant_overview.es.annotate.yml" markdown="1">
![RestoApp Assistant](screenshots/ai_assistant_overview.png){ loading=lazy }
  </div>
  <figcaption>Figura 1: Campo de mensaje, paneles de modelo y límites y consultas sugeridas.</figcaption>
</figure>

- **Consultas sugeridas**: pulse una (por ejemplo, *Resume los pedidos de hoy*) para ejecutarla.
- **Mensaje y adjuntos**: escriba libremente, use `/` para comandos o **`+`** para adjuntar archivos. Mientras responde puede ver las llamadas a herramientas o detener la generación.
- **Nuevo chat**: borra la conversación y reinicia el contexto.

---

## 🧠 Modelo, contexto y límites

| Panel | Qué muestra |
|-------|-------------|
| **Modelo y contexto** | Modelo activo, selector de modelo (con su multiplicador de gasto), turnos, uso del contexto y **Compact** para resumir los turnos antiguos. |
| **Límites** | Porcentaje consumido del presupuesto diario y de la ventana corta, con el tiempo hasta el reinicio. |

---

## 🔌 Conexión y permisos

- **Registro automático**: sin `OPENHARNESS_API_KEY`, el asistente se registra en el broker de RestoApp cuando `PROJECT_NAME` está configurado. Se emite como máximo una clave por hora e instancia, así que un servidor nuevo puede mostrar durante un rato que espera el siguiente turno de registro.
- **Acceso**: requiere el permiso **`RestoApp Assistant`** (`ai-assistant-openharness`) en [Grupos](users-and-groups.md). El asistente solo usa los datos permitidos a su cuenta.
