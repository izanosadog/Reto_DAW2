# Guía de estilos · Plataforma CPIFP Bajo Aragón

> Versión 1.0 · Diciembre 2026
> Base: mockups (bocetos → wireframes → mockups) de 7 pantallas: Inicio de sesión, Panel principal, Gestión de usuarios, Horarios y guardias, Bolsa de empleo, Calidad documental y Asistente virtual.

**Leyenda**
- ✅ **Observado**: se ve en los mockups o en la web oficial.
- 💡 **Propuesta**: no aparece en las imágenes; se propone para completar el sistema.
- ⚠️ **Ajuste**: algo del mockup que conviene cambiar (contraste o identidad).

---

## 0. Punto de partida: identidad del centro

Valores extraídos directamente de la web oficial (estilos computados y píxeles del logo, diciembre 2026):

| Elemento en la web | Valor | Uso en la web |
|---|---|---|
| Azul del logo | `#0080C0` | Icono del logo, botón «Acceder», sliders y etiquetas |
| Naranja del logo | `#E45614` | Texto «Bajo Aragón» del logo, elemento activo del menú |
| Gris oscuro | `#2A2A2A` | Barra de navegación y pie |
| Fondo de página | `#F7F7F7` | Fondo general |
| Gris metadatos | `#979797` | Fechas y metadatos |
| Tipografía | `Open Sans`, Helvetica, Arial, sans-serif | Todo el sitio (cuerpo 14 px) |

**Conclusión:** la identidad es **azul + naranja sobre neutros grises**. Los mockups ya van en azul/azul marino, así que encajan; solo hay que ajustar algunos tonos y acentos.

### Conflictos detectados entre mockup e identidad ⚠️

| Conflicto | Problema | Solución |
|---|---|---|
| Logo de «montaña» en login y sidebar | No es el logo oficial | Usar el logo oficial del CPIFP (versión a color sobre claro, versión blanca sobre el sidebar) |
| Azul marino del sidebar/cabeceras (≈ `#1E3A5F`) | No existe en la web, pero no choca | Mantener la idea con un marino derivado del azul de marca: `#0A3D62` |
| `#0080C0` como color de botón con texto blanco | Contraste 4,33:1 → **no pasa AA** para texto normal | Botones con `#00699E` (5,98:1); `#0080C0` queda para iconos, bordes, fondos decorativos y texto ≥ 18,66 px negrita |
| Naranja `#E45614` con texto blanco | 3,72:1 → no pasa AA en texto normal | Para texto/botones usar `#C2410C` (5,18:1); `#E45614` solo como acento gráfico (indicadores, línea activa, iconos grandes) |
| Tarjetas del panel en verde y **morado** | El morado no pertenece a la identidad; el verde se confunde con «éxito» | Tarjetas con tintes de marca (azul, naranja, marino) — ver §4.4 |
| Carpetas amarillas en Calidad documental | Amarillo ajeno a la paleta | Iconos de carpeta en naranja de marca `#E45614` sobre tinte claro |
| Gris `#979797` de la web para metadatos | 2,92:1 → no pasa AA | Usar `#6B7280` (4,83:1 sobre blanco) |
| Textos de los mockups | Muchos rótulos son ilegibles o están mal escritos («Bienvenidu/a», «Oforisa de empleo») | Revisar copy final; esta guía no los toma como referencia |

---

## 1. Paleta de colores

### 1.1 Marca

| Token | HEX | RGB | Contraste vs blanco | Uso |
|---|---|---|---|---|
| `brand-blue-500` | `#0080C0` | 0, 128, 192 | 4,33 (AA solo texto grande) | Color de marca: iconos, bordes de foco, gráficos, celdas del calendario |
| `brand-blue-600` | `#00699E` | 0, 105, 158 | 5,98 ✅ AA | **Primario de acción**: botones, enlaces, tab activa |
| `brand-blue-700` | `#005A87` | 0, 90, 135 | 7,47 ✅ AAA | Hover / pressed del primario |
| `brand-blue-50` | `#E6F2F9` | 230, 242, 249 | — | Fondos seleccionados, tarjeta «Asistente virtual», burbuja del bot |
| `brand-navy-900` | `#0A3D62` | 10, 61, 98 | 11,31 ✅ AAA | Sidebar, barra superior de las vistas internas, cabeceras de modal |
| `brand-orange-500` | `#E45614` | 228, 86, 20 | 3,72 (solo gráfico) | Acento: ítem activo del menú, marcador «ausencia», iconos grandes |
| `brand-orange-700` | `#C2410C` | 194, 65, 12 | 5,18 ✅ AA | Texto/botón en naranja cuando haga falta |
| `brand-orange-50` | `#FDEDE5` | 253, 237, 229 | — | Fondo de badges/tarjetas de acento |

**Criterio:** azul = acción e interacción; marino = estructura (navegación); naranja = acento puntual (máx. ~10 % de la pantalla). Nunca usar el naranja como color de error (para eso está el rojo semántico).

### 1.2 Neutros

| Token | HEX | Uso |
|---|---|---|
| `neutral-0` | `#FFFFFF` | Superficies (cards, tablas, inputs, modales) |
| `neutral-50` | `#F7F7F7` | Fondo de la aplicación (igual que la web) |
| `neutral-100` | `#F1F3F5` | Cabecera de tabla, filas zebra, fondo de input deshabilitado |
| `neutral-200` | `#E5E7EB` | Bordes de cards, separadores, líneas de tabla |
| `neutral-300` | `#D1D5DB` | Borde de inputs |
| `neutral-400` | `#9CA3AF` | Iconos deshabilitados, placeholders decorativos (no texto esencial) |
| `neutral-500` | `#6B7280` | Texto secundario, metadatos, placeholder (4,83:1 ✅) |
| `neutral-700` | `#374151` | Texto de etiquetas, iconos activos |
| `neutral-900` | `#1F2937` | Texto principal (14,68:1 ✅ AAA) |
| `neutral-950` | `#2A2A2A` | Pie / elementos oscuros heredados de la web |

### 1.3 Semánticos

Todos pasan AA como texto sobre blanco y sobre su fondo claro.

| Estado | Texto / icono | Fondo suave | Borde | Contraste texto/fondo | Uso observado |
|---|---|---|---|---|---|
| Éxito | `#15803D` | `#DCFCE7` | `#86EFAC` | 6,49 | ✅ Badge «Activo» en Usuarios |
| Aviso | `#B45309` | `#FEF3C7` | `#FCD34D` | 6,37 | 💡 No aparece; propuesto |
| Error | `#B91C1C` | `#FEE2E2` | `#FCA5A5` | 6,80 | ✅ Icono papelera (eliminar), iconos PDF |
| Info | `#0369A1` | `#E0F2FE` | `#7DD3FC` | 6,59 | 💡 Propuesto (avisos generales) |

> En el calendario de guardias, la leyenda «Guardia» (azul) / «Ausencia» (naranja) ✅ usa `brand-blue-500` y `brand-orange-500`. Al ser solo color, añadir siempre texto o icono en la celda (WCAG 1.4.1) 💡.

### 1.4 Texto sobre fondo oscuro (sidebar `#0A3D62`)

| Uso | HEX | Contraste |
|---|---|---|
| Ítem activo / títulos | `#FFFFFF` | 11,31 AAA |
| Ítem inactivo | `#C9D6E3` | 7,65 AAA |
| Texto terciario (versión, ayuda) | `#8CA3B8` | 4,33 (solo ≥ 18 px o no esencial) |

---

## 2. Tipografía

### 2.1 Familias

| Rol | Fuente | Motivo |
|---|---|---|
| Interfaz (todo) | **Open Sans** (400, 600, 700) | Es la de la web oficial; muy legible en tamaños pequeños |
| Fallback | `system-ui, -apple-system, "Segoe UI", Roboto, Helvetica, Arial, sans-serif` | Rendimiento y app de escritorio sin conexión |
| Monoespaciada 💡 | `"JetBrains Mono", ui-monospace, "Cascadia Code", Consolas, monospace` | NIA/DNI, códigos de documento, logs |

> 💡 En app de escritorio (Electron/Tauri) incluir Open Sans en local (WOFF2) en vez de Google Fonts.

### 2.2 Escala (base 16 px, ratio ≈ 1,2)

| Estilo | Tamaño | Peso | Interlineado | Uso en mockups |
|---|---|---|---|---|
| H1 | 28 px / 1.75rem | 700 | 1.25 | Título de login «CPIFP Bajo Aragón» |
| H2 | 24 px / 1.5rem | 700 | 1.3 | «Bienvenido/a, Ana» |
| H3 | 20 px / 1.25rem | 600 | 1.35 | Título de página: «Usuarios», «Documentos», «Calendario de guardias» |
| H4 | 18 px / 1.125rem | 600 | 1.4 | Título de card / modal |
| H5 | 16 px / 1rem | 600 | 1.4 | Subsección, título de oferta («Desarrollador Web») |
| H6 | 14 px / 0.875rem | 700 | 1.4 | Encabezados de grupo, uppercase opcional con `letter-spacing: .04em` |
| Cuerpo | 15 px / 0.9375rem | 400 | 1.5 | Texto general 💡 (la web usa 14 px; 15 px mejora la lectura en app) |
| Cuerpo pequeño | 14 px / 0.875rem | 400 | 1.5 | Descripciones, ayudas |
| Etiqueta (label) | 14 px | 600 | 1.4 | Labels de formulario, botones |
| Tabla – cabecera | 13 px / 0.8125rem | 600 | 1.4 | `neutral-700`, fondo `neutral-100` |
| Tabla – celda | 14 px | 400 | 1.4 | |
| Caption / meta | 12 px / 0.75rem | 400 | 1.4 | Fechas «Publicado: 28-09-2026», leyendas |
| Badge | 12 px | 600 | 1 | «Activo» |
| Código | 13 px | 400 | 1.5 | Monoespaciada |

**Reglas:** máximo 3 pesos; longitud de línea 60–80 caracteres en textos largos; no bajar de 12 px.

---

## 3. Espaciado, rejilla y layout

### 3.1 Escala de espaciado (base 4 px)

| Token | px | Uso típico |
|---|---|---|
| `space-1` | 4 | Icono ↔ texto pequeño |
| `space-2` | 8 | Gap en botones, entre badge y texto |
| `space-3` | 12 | Padding vertical de input, celdas de tabla |
| `space-4` | 16 | Padding de botones (horizontal), gap de formulario |
| `space-5` | 20 | Padding interno de card compacta |
| `space-6` | 24 | Padding de card y del área de contenido |
| `space-8` | 32 | Separación entre secciones |
| `space-10` | 40 | Padding de la card de login |
| `space-12` | 48 | Márgenes grandes / estados vacíos |
| `space-16` | 64 | Separación hero (login) |

### 3.2 Estructura observada ✅

```
┌──────────────┬───────────────────────────────────────────────┐
│              │ Topbar 56px: título/breadcrumb · avatar+menú  │
│  Sidebar     ├───────────────────────────────────────────────┤
│  240px       │ Cabecera de página: H3 + acción primaria      │
│  (marino)    │ Barra de herramientas: buscador, filtros      │
│  logo        │ ┌───────────────────────────────────────────┐ │
│  nav icono+  │ │ Contenido (card / tabla / calendario)     │ │
│  texto       │ └───────────────────────────────────────────┘ │
└──────────────┴───────────────────────────────────────────────┘
```

- **Login:** card centrada (ancho 360–400 px) sobre foto del edificio con capa oscura; pie con texto institucional.
- **Panel:** sidebar + grid de 3 tarjetas de acceso + tarjeta ancha «Asistente virtual».
- **Usuarios / Bolsa de empleo:** cabecera + buscador + tabla/lista + paginación.
- **Horarios:** calendario semanal (L–V) + columna lateral «Ausencias» (~25 %).
- **Calidad documental:** 2 columnas: árbol de carpetas (~35 %) + lista de archivos.
- **Asistente:** panel de chat a pantalla completa: cabecera azul, mensajes, chips de sugerencia, input fijo abajo.

⚠️ En los mockups 3–7 la barra superior es marino sin sidebar visible, mientras que en el panel sí hay sidebar. 💡 Propuesta: **mantener sidebar en todas las vistas internas** para coherencia (colapsable).

### 3.3 Rejilla y contenedores

| Elemento | Valor |
|---|---|
| Rejilla de contenido | 12 columnas, gutter 24 px (16 px en móvil) |
| Ancho máximo del contenido | 1280 px |
| Padding del área de contenido | 24 px (16 px en móvil) |
| Sidebar | 240 px expandido · 72 px colapsado (solo iconos) |
| Topbar | 56 px |

### 3.4 Responsive 💡

| Breakpoint | Ancho | Comportamiento |
|---|---|---|
| `sm` | ≥ 640 px | Tarjetas del panel en 2 columnas |
| `md` | ≥ 768 px | Sidebar colapsado (72 px); calendario completo |
| `lg` | ≥ 1024 px | Sidebar expandido; layouts de 2 columnas (Documentos, Horarios) |
| `xl` | ≥ 1280 px | Contenido a ancho máximo |
| < 640 px | — | Sidebar como drawer; tablas → lista de tarjetas; ausencias bajo el calendario; árbol de carpetas en desplegable |

App de escritorio: ventana mínima recomendada 1024 × 640.

---

## 4. Componentes UI

### 4.1 Botones

Altura 40 px (md) · 32 px (sm, p. ej. «Ver más» en ofertas) · 48 px (lg, «Entrar» en login). Radio `8px`. Padding horizontal 16 px. Peso 600, 14 px. Icono 16–18 px con gap 8 px.

| Variante | Reposo | Hover 💡 | Active 💡 | Observado |
|---|---|---|---|---|
| Primario | bg `#00699E`, texto blanco | bg `#005A87` | bg `#004A70` | ✅ «Nuevo usuario», «Nueva oferta», «Entrar» (en el mockup el de login es marino: ⚠️ unificar al primario) |
| Secundario | bg blanco, borde `#00699E`, texto `#00699E` | bg `#E6F2F9` | bg `#CCE5F2` | 💡 |
| Ghost | transparente, texto `#00699E` | bg `#E6F2F9` | bg `#CCE5F2` | ✅ Paginación, flechas del calendario, iconos refrescar/subir |
| Peligro | bg `#B91C1C`, texto blanco | bg `#991B1B` | — | 💡 (confirmación de borrado) |
| Icono | 32×32 px, transparente; editar `#00699E`, borrar `#B91C1C` | bg `neutral-100` | — | ✅ Lápiz y papelera en tabla |
| Deshabilitado | bg `#F1F3F5`, texto `#9CA3AF`, `cursor: not-allowed` | — | — | 💡 No aparece |

Foco (todas): `outline: 2px solid #0080C0; outline-offset: 2px` — 💡 no aparece en mockups; obligatorio para teclado.

Los botones icono necesitan `aria-label` («Editar usuario», «Eliminar usuario»).

### 4.2 Formularios

| Elemento | Especificación |
|---|---|
| Input / select | Alto 40 px, padding 0 12 px, borde 1 px `#D1D5DB`, radio 8 px, fondo blanco, texto `#1F2937`, placeholder `#6B7280` |
| Con icono ✅ | Icono 16 px a la izquierda (usuario, candado/llave, lupa) en `#6B7280`; padding-left 40 px |
| Label 💡 | En el mockup de login solo hay placeholder ⚠️. Añadir label visible (o al menos `aria-label`) encima, 14 px/600, margen 6 px |
| Hover | Borde `#9CA3AF` |
| Foco | Borde `#0080C0` + `box-shadow: 0 0 0 3px rgba(0,128,192,.25)` |
| Error 💡 | Borde `#B91C1C`, sombra roja al 20 %, mensaje 13 px `#B91C1C` con icono debajo; `aria-invalid="true"` + `aria-describedby` |
| Deshabilitado | Fondo `#F1F3F5`, texto `#9CA3AF` |
| Select | Chevron 16 px a la derecha; mismos estados |
| Checkbox / radio 💡 | 18×18 px, radio 4 px (checkbox) / 50 % (radio), borde `#9CA3AF`; marcado: fondo `#00699E` con check blanco; área clicable ≥ 24 px. Uso: «Recordarme» en login |
| Buscador ✅ | Input con lupa, en la barra de herramientas de Usuarios, Bolsa y Documentos |
| Input del chat ✅ | Input + botón enviar cuadrado 40×40 en primario |

### 4.3 Barra de navegación

**Sidebar ✅** — fondo `#0A3D62`, ancho 240 px.
- Logo arriba (alto 40 px, versión blanca).
- Ítem: alto 44 px, padding 0 16 px, icono 20 px + texto 14 px, color `#C9D6E3`.
- Hover 💡: fondo `rgba(255,255,255,.08)`, texto blanco.
- Activo ✅ (en el mockup se ve resaltado): fondo `rgba(255,255,255,.12)`, texto blanco y **barra izquierda 3 px `#E45614`** 💡 (guiño al menú activo naranja de la web).
- Orden observado: Inicio · Usuarios · Guardias y ausencias · Empleo · Calidad documental · Asistente virtual · Bolsa de servicios.

**Topbar ✅** — alto 56 px, fondo blanco (panel) o marino (vistas internas, ⚠️ unificar a blanco con borde inferior `#E5E7EB` 💡). A la derecha: notificaciones + avatar 32 px + nombre + chevron.

### 4.4 Tarjetas (cards)

| Tipo | Especificación |
|---|---|
| Card base | Fondo blanco, borde 1 px `#E5E7EB`, radio 12 px, padding 24 px, sombra `shadow-sm` |
| Card de acceso (panel) ✅ | ~160×140 px, icono 40 px centrado + texto 14/600. Hover: `shadow-md` + `translateY(-2px)` 💡 |
| Colores de las cards de acceso ⚠️ | Mockup: azul / verde / morado → **Propuesta:** Guardias = `#E6F2F9` + icono `#00699E` · Bolsa de empleo = `#FDEDE5` + icono `#C2410C` · Calidad documental = `#E8EEF4` + icono `#0A3D62` |
| Card destacada «Asistente virtual» ✅ | Ancho completo, fondo `#E6F2F9`, borde `#B3D9EC`, icono del bot + texto |
| Ítem de oferta ✅ | Fila-card: icono maletín 40 px en círculo `#E6F2F9`, título H5, empresa (cuerpo), fecha (caption), botón «Ver más» sm a la derecha |

### 4.5 Tablas ✅ (Gestión de usuarios)

- Contenedor en card, sin padding lateral; cabecera con fondo `#F1F3F5`, texto 13 px/600 `#374151`.
- Fila: alto 56 px, padding 12 px 16 px, borde inferior `#E5E7EB`.
- Hover de fila 💡: fondo `#F7FAFC`. Fila seleccionada 💡: `#E6F2F9`.
- Columna nombre: avatar 32 px + nombre. Columna estado: badge. Columna acciones: botones icono alineados a la derecha.
- Paginación ✅ centrada: botones 32×32, actual en primario relleno.
- Estado vacío 💡: icono 48 px `#9CA3AF`, texto y botón primario «Nuevo usuario».
- Carga 💡: filas skeleton `#F1F3F5` con animación de brillo.

### 4.6 Badges

Alto 22 px, padding 0 8 px, radio `999px`, 12 px/600.

| Variante | Texto | Fondo |
|---|---|---|
| Éxito ✅ («Activo») | `#15803D` | `#DCFCE7` |
| Inactivo 💡 | `#374151` | `#F1F3F5` |
| Aviso 💡 («Pendiente») | `#B45309` | `#FEF3C7` |
| Error 💡 («Bloqueado») | `#B91C1C` | `#FEE2E2` |
| Marca 💡 («Nueva» oferta) | `#00699E` | `#E6F2F9` |

### 4.7 Modales 💡 (no aparecen en mockups)

Necesarios para crear/editar usuario, confirmar borrado y ver detalle de oferta.
- Overlay `rgba(15,23,42,.5)`.
- Caja blanca, radio 16 px, `shadow-lg`, ancho 480 px (sm) / 640 px (md) / 800 px (lg), máx. 90 vh con scroll interno.
- Cabecera: H4 + botón cerrar (icono). Cuerpo padding 24 px. Pie: botones alineados a la derecha (secundario + primario/peligro).
- Accesibilidad: `role="dialog"`, `aria-modal="true"`, foco atrapado, cierre con `Esc`, devolver el foco al disparador.

### 4.8 Alertas y notificaciones 💡 (no aparecen en mockups)

- **Alerta en línea:** fondo suave semántico, borde izquierdo 4 px del color del texto, icono 20 px, título 14/600 + texto 14/400, radio 8 px.
- **Toast:** arriba a la derecha, ancho 360 px, `shadow-md`, se cierra solo a los 5 s (los de error no se cierran solos). `role="status"` (o `role="alert"` para errores).

### 4.9 Componentes específicos

| Componente | Especificación |
|---|---|
| Calendario de guardias ✅ | Cabecera de mes con flechas ghost; rejilla L–V × franjas horarias, celdas con borde `#E5E7EB`; guardia = `#0080C0` (o `#E6F2F9` con borde azul y texto); ausencia = `#E45614`/`#FDEDE5`. Hoy 💡: cabecera de columna en `#00699E` con texto blanco. Leyenda abajo con puntos de 8 px |
| Panel «Ausencias» ✅ | Lista lateral: punto naranja + nombre (14/600) + franja (caption) |
| Árbol de carpetas ✅ | Indentación 16 px por nivel, icono carpeta 18 px (⚠️ naranja de marca en vez de amarillo), nodo activo con fondo `#E6F2F9` |
| Lista de archivos ✅ | Icono por tipo (PDF `#B91C1C`), nombre 14 px, fila 44 px; acciones refrescar/subir como botones icono |
| Chat ✅ | Cabecera `#00699E` blanca con icono bot. Burbuja bot: `#E6F2F9`, radio 16 px (esquina sup.-izq. 4 px). Burbuja usuario 💡: `#00699E` texto blanco (esquina sup.-dcha. 4 px). Chips de sugerencia ✅ («Guardias», «Empleo», «Calidad»): borde `#B3D9EC`, texto `#00699E`, radio 999 px, alto 32 px. Indicador «escribiendo…» 💡 |
| Avatar ✅ | Círculo 32 px (tabla/topbar), 40 px (chat); sin foto → iniciales blancas sobre `#0A3D62` 💡 |

---

## 5. Bordes, sombras y elevación

### 5.1 Radios

| Token | Valor | Uso |
|---|---|---|
| `radius-sm` | 4 px | Checkbox, celdas de calendario |
| `radius-md` | 8 px | Botones, inputs, alertas, tooltips |
| `radius-lg` | 12 px | Cards, tabla, dropdowns |
| `radius-xl` | 16 px | Modales, card de login, burbujas de chat |
| `radius-full` | 999 px | Badges, chips, avatares |

### 5.2 Bordes

| Token | Valor | Uso |
|---|---|---|
| `border-width` | 1 px | Por defecto |
| `border-width-strong` | 2 px | Foco (outline), botón secundario opcional |
| `border-width-accent` | 3–4 px | Ítem activo del sidebar, borde de alerta |

### 5.3 Elevación

| Nivel | Token | Valor | Uso |
|---|---|---|---|
| 0 | — | sin sombra, solo borde | Tablas, inputs |
| 1 | `shadow-sm` | `0 1px 2px rgba(16,24,40,.06), 0 1px 3px rgba(16,24,40,.10)` | Cards en reposo |
| 2 | `shadow-md` | `0 4px 8px -2px rgba(16,24,40,.10), 0 2px 4px -2px rgba(16,24,40,.06)` | Hover de cards, dropdowns, toasts |
| 3 | `shadow-lg` | `0 12px 24px -4px rgba(16,24,40,.12), 0 4px 8px -4px rgba(16,24,40,.08)` | Modales, card de login |

Z-index: sidebar 100 · topbar 200 · dropdown 300 · overlay modal 400 · modal 410 · toast 500.

---

## 6. Variables CSS (`:root`)

```css
:root {
  /* ========== 1. COLORES · PRIMITIVOS ========== */
  /* Marca (extraídos de cpifpbajoaragon.com) */
  --color-blue-50:   #E6F2F9;
  --color-blue-100:  #CCE5F2;
  --color-blue-200:  #B3D9EC;
  --color-blue-500:  #0080C0; /* azul del logo */
  --color-blue-600:  #00699E; /* AA sobre blanco */
  --color-blue-700:  #005A87;
  --color-blue-800:  #004A70;
  --color-navy-50:   #E8EEF4;
  --color-navy-900:  #0A3D62;

  --color-orange-50:  #FDEDE5;
  --color-orange-500: #E45614; /* naranja del logo (solo acento gráfico) */
  --color-orange-700: #C2410C; /* AA sobre blanco */

  /* Neutros */
  --color-white:      #FFFFFF;
  --color-gray-50:    #F7F7F7;
  --color-gray-100:   #F1F3F5;
  --color-gray-200:   #E5E7EB;
  --color-gray-300:   #D1D5DB;
  --color-gray-400:   #9CA3AF;
  --color-gray-500:   #6B7280;
  --color-gray-700:   #374151;
  --color-gray-900:   #1F2937;
  --color-gray-950:   #2A2A2A;

  /* Semánticos */
  --color-success-600: #15803D;  --color-success-100: #DCFCE7;  --color-success-300: #86EFAC;
  --color-warning-600: #B45309;  --color-warning-100: #FEF3C7;  --color-warning-300: #FCD34D;
  --color-danger-600:  #B91C1C;  --color-danger-700:  #991B1B;  --color-danger-100:  #FEE2E2;  --color-danger-300: #FCA5A5;
  --color-info-600:    #0369A1;  --color-info-100:    #E0F2FE;  --color-info-300:    #7DD3FC;

  /* ========== 2. COLORES · SEMÁNTICOS (usar estos en componentes) ========== */
  --color-bg-app:            var(--color-gray-50);
  --color-bg-surface:        var(--color-white);
  --color-bg-subtle:         var(--color-gray-100);
  --color-bg-hover:          #F7FAFC;
  --color-bg-selected:       var(--color-blue-50);
  --color-bg-disabled:       var(--color-gray-100);
  --color-bg-overlay:        rgba(15, 23, 42, 0.5);

  --color-text-primary:      var(--color-gray-900);
  --color-text-secondary:    var(--color-gray-500);
  --color-text-label:        var(--color-gray-700);
  --color-text-disabled:     var(--color-gray-400);
  --color-text-inverse:      var(--color-white);
  --color-text-link:         var(--color-blue-600);
  --color-text-link-hover:   var(--color-blue-700);

  --color-border-default:    var(--color-gray-200);
  --color-border-input:      var(--color-gray-300);
  --color-border-hover:      var(--color-gray-400);
  --color-border-focus:      var(--color-blue-500);

  --color-action-primary:          var(--color-blue-600);
  --color-action-primary-hover:    var(--color-blue-700);
  --color-action-primary-active:   var(--color-blue-800);
  --color-action-secondary-hover:  var(--color-blue-50);
  --color-action-danger:           var(--color-danger-600);
  --color-action-danger-hover:     var(--color-danger-700);
  --color-accent:                  var(--color-orange-500);
  --color-accent-text:             var(--color-orange-700);

  /* Navegación */
  --nav-bg:            var(--color-navy-900);
  --nav-text:          #C9D6E3;
  --nav-text-muted:    #8CA3B8;
  --nav-text-active:   var(--color-white);
  --nav-item-hover:    rgba(255, 255, 255, 0.08);
  --nav-item-active:   rgba(255, 255, 255, 0.12);
  --nav-indicator:     var(--color-orange-500);

  /* Dominio: calendario */
  --calendar-duty:      var(--color-blue-500);
  --calendar-duty-bg:   var(--color-blue-50);
  --calendar-absence:   var(--color-orange-500);
  --calendar-absence-bg:var(--color-orange-50);

  --focus-ring: 0 0 0 3px rgba(0, 128, 192, 0.25);

  /* ========== 3. TIPOGRAFÍA ========== */
  --font-sans: "Open Sans", system-ui, -apple-system, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
  --font-mono: "JetBrains Mono", ui-monospace, "Cascadia Code", Consolas, monospace;

  --font-size-xs:   0.75rem;    /* 12 */
  --font-size-sm:   0.8125rem;  /* 13 */
  --font-size-md:   0.875rem;   /* 14 */
  --font-size-base: 0.9375rem;  /* 15 */
  --font-size-lg:   1rem;       /* 16 */
  --font-size-xl:   1.125rem;   /* 18 */
  --font-size-2xl:  1.25rem;    /* 20 */
  --font-size-3xl:  1.5rem;     /* 24 */
  --font-size-4xl:  1.75rem;    /* 28 */

  --font-weight-regular:  400;
  --font-weight-semibold: 600;
  --font-weight-bold:     700;

  --line-height-tight:  1.25;
  --line-height-snug:   1.4;
  --line-height-normal: 1.5;

  /* ========== 4. ESPACIADO ========== */
  --space-1: 0.25rem;  /* 4 */
  --space-2: 0.5rem;   /* 8 */
  --space-3: 0.75rem;  /* 12 */
  --space-4: 1rem;     /* 16 */
  --space-5: 1.25rem;  /* 20 */
  --space-6: 1.5rem;   /* 24 */
  --space-8: 2rem;     /* 32 */
  --space-10: 2.5rem;  /* 40 */
  --space-12: 3rem;    /* 48 */
  --space-16: 4rem;    /* 64 */

  /* ========== 5. LAYOUT ========== */
  --sidebar-width:           240px;
  --sidebar-width-collapsed: 72px;
  --topbar-height:           56px;
  --container-max:           1280px;
  --content-padding:         var(--space-6);
  --grid-gutter:             var(--space-6);

  --control-height-sm: 32px;
  --control-height-md: 40px;
  --control-height-lg: 48px;
  --table-row-height:  56px;

  /* ========== 6. BORDES Y SOMBRAS ========== */
  --radius-sm:   4px;
  --radius-md:   8px;
  --radius-lg:   12px;
  --radius-xl:   16px;
  --radius-full: 999px;

  --border-width:        1px;
  --border-width-strong: 2px;
  --border-width-accent: 3px;

  --shadow-sm: 0 1px 2px rgba(16, 24, 40, 0.06), 0 1px 3px rgba(16, 24, 40, 0.10);
  --shadow-md: 0 4px 8px -2px rgba(16, 24, 40, 0.10), 0 2px 4px -2px rgba(16, 24, 40, 0.06);
  --shadow-lg: 0 12px 24px -4px rgba(16, 24, 40, 0.12), 0 4px 8px -4px rgba(16, 24, 40, 0.08);

  /* ========== 7. MOVIMIENTO Y CAPAS ========== */
  --transition-fast: 120ms ease-out;
  --transition-base: 200ms ease-out;

  --z-sidebar: 100;
  --z-topbar:  200;
  --z-dropdown:300;
  --z-overlay: 400;
  --z-modal:   410;
  --z-toast:   500;
}

@media (prefers-reduced-motion: reduce) {
  :root { --transition-fast: 0ms; --transition-base: 0ms; }
}
```

### Ejemplo de uso mínimo

```css
.btn {
  display: inline-flex; align-items: center; gap: var(--space-2);
  height: var(--control-height-md); padding: 0 var(--space-4);
  border-radius: var(--radius-md); border: var(--border-width) solid transparent;
  font: var(--font-weight-semibold) var(--font-size-md)/1 var(--font-sans);
  cursor: pointer; transition: background-color var(--transition-fast);
}
.btn:focus-visible { outline: var(--border-width-strong) solid var(--color-border-focus); outline-offset: 2px; }
.btn--primary { background: var(--color-action-primary); color: var(--color-text-inverse); }
.btn--primary:hover { background: var(--color-action-primary-hover); }
.btn:disabled { background: var(--color-bg-disabled); color: var(--color-text-disabled); cursor: not-allowed; }

.input {
  height: var(--control-height-md); padding: 0 var(--space-3);
  border: var(--border-width) solid var(--color-border-input); border-radius: var(--radius-md);
  font: var(--font-size-base)/var(--line-height-normal) var(--font-sans); color: var(--color-text-primary);
}
.input:focus { outline: none; border-color: var(--color-border-focus); box-shadow: var(--focus-ring); }
.input[aria-invalid="true"] { border-color: var(--color-danger-600); }
```

---

## 7. Pendientes que no aparecen en los mockups

| Elemento | Estado | Propuesta (resumen) |
|---|---|---|
| Hover / active / foco de todos los controles | 💡 | Definidos en §4 |
| Estados de error y validación de formularios | 💡 | §4.2 |
| Modales | 💡 | §4.7 |
| Alertas y toasts (aviso, info) | 💡 | §4.8 |
| Estados vacío y de carga | 💡 | §4.5 |
| Labels visibles en login | ⚠️ | Añadir sobre los inputs |
| Indicador de día actual en calendario | 💡 | §4.9 |
| Modo oscuro | Fuera de alcance | Los tokens semánticos de §6 permiten añadirlo después con un `[data-theme="dark"]` |
