# 🥗 Gestión del catálogo y los platos

Esta sección explica cómo gestionar categorías, platos, jerarquía y los editores visuales de modificadores, etiquetas y horarios.

Rutas: **Menú lateral → Catálogo → Productos** para el árbol de categorías, y **Menú lateral → Plataforma → Productos** (`/admin/model/dish`) para buscar y editar en tabla.

---

## 📁 Navegar por el árbol de categorías

La **vista de árbol** permite ver y organizar las carpetas y los platos de un concepto.

![Árbol del catálogo](screenshots/catalog_tree.png)
*Figura 1: Estructura jerárquica del catálogo de productos.*

1. Abra **Catálogo → Productos**.
2. Elija el concepto o terminal (por ejemplo, `origin`) junto al título de la página.
3. Despliegue las categorías, use **crear**, **Editar**, **Borrar** o **Limpio** (limpiar), y filtre con el campo **Buscar**.

### Menú contextual (clic derecho)

- **crear**: añade un elemento donde sea posible.
- **Editar**: abre la ficha completa del producto o de la categoría.
- **Borrar**: elimina el elemento del catálogo.

![Acciones sobre un producto](screenshots/product_actions.png)
*Figura 2: Menú contextual de un plato en el árbol.*

---

## 📝 Editar un plato

Al abrir un plato (desde el árbol o desde **Plataforma → Productos**) aparece la ficha completa:

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/catalog_dish_edit_25.es.annotate.yml" markdown="1">
![Ficha de un plato](screenshots/catalog_dish_edit_25.png){ loading=lazy }
  </div>
  <figcaption>Figura 3. La ficha muestra el código (SKU), la descripción y los ingredientes; el botón Ahorrar (guardar) está arriba a la derecha.</figcaption>
</figure>

**Campos principales:**

- **SKU / Code** y **External Id**: código de artículo e identificador de sincronización con el RMS.
- **Name, Description, Ingredients**: textos visibles para el cliente y composición.
- **Media Manager**: fotos del plato (imágenes de hasta 5 MB).
- **Nutrición y peso**: proteínas, grasas, hidratos de carbono, energía (kcal) y peso de la ración.
- **Precio y SEO**: precio, slug, título SEO, palabras clave y meta descripción.

---

## 🧩 Editores visuales

Platos, grupos y locales disponen de editores visuales para modificadores, etiquetas y horarios.

### 1. Editor de modificadores de dos niveles

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../../screenshots/catalog_modifiers_editor.es.annotate.yml" markdown="1">
![Editor de modificadores](screenshots/catalog_modifiers_editor.png){ loading=lazy }
  </div>
  <figcaption>Figura 4: Editor de modificadores — vista previa, grupo nuevo y reglas del grupo.</figcaption>
</figure>

- **Add group** añade un grupo de modificadores ligado a una **categoría** del catálogo, con **Min amount**, **Max amount**, cantidad gratuita (**Free of charge**) y elección obligatoria (**Required**).
- Dentro de cada grupo, **Add option** elige los **platos modificadores** y define por opción **Default**, **Min**, **Max** y **Free**.
- **Preview** muestra cómo verá el cliente el selector antes de guardar.

### 2. Etiquetas y horario de disponibilidad

![Etiquetas de un plato](screenshots/catalog_modifiers_tags.png)
*Figura 5: Grupo superior, etiquetas con autocompletado y campo Balance.*

- **Tags**: etiquetas libres para distintivos y filtros de la tienda (por ejemplo, `vegetarian`, `spicy`, `hit`). Escriba y pulse **Enter** o **coma**; las etiquetas existentes se autocompletan.
- **Work Time**: horario visual común para **Productos**, **Grupos** y **Lugares**. Añada uno o varios intervalos, elija días (o **Weekdays**, **Weekend**, **Every day**), defina **Opens / Closes** y, si hace falta, **Lunch break**.

> [!TIP]
> Los cambios manuales del catálogo y los de la sincronización con el RMS quedan en los registros de auditoría, para saber cuándo cambió el precio, la visibilidad o el estado de un plato.
