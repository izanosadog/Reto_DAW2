# Prototipo de las siete vistas · CPIFP Bajo Aragón

Prototipo estático HTML5, CSS3 y JavaScript vanilla basado exclusivamente en la tercera fila («Mockup») de la referencia visual y en la guía de estilos aportada.

## Cómo probarlo

Abre `index.html` directamente en Chrome, Safari o Firefox. No se requiere servidor, conexión a internet, instalador ni dependencia.

En la barra superior puedes alternar las siete vistas. También puedes entrar desde el formulario de login (cualquier usuario y contraseña no vacíos) y usar la navegación interna del panel. Para manejar el selector con teclado, utiliza las flechas izquierda/derecha y las teclas Inicio/Fin.

## Vistas

1. Inicio de sesión.
2. Panel principal.
3. Gestión de usuarios (CRUD, búsqueda y paginación).
4. Horarios y guardias (calendario, cambio de mes y detalle de ausencias).
5. Bolsa de empleo (búsqueda, detalle y creación local).
6. Calidad documental (carpetas, búsqueda, subir y recuperar archivos durante la sesión).
7. Asistente virtual (respuestas predefinidas).

## Archivos

- `index.html`: estructura y selector accesible.
- `styles.css`: tokens de la guía, componentes y diseño adaptable.
- `app.js`: navegación y lógica de las siete pantallas.
- `assets/README.md`: integración del logotipo oficial, foto del centro y fuente local.

## Alcance y limitaciones

- Solo contiene las siete vistas. No incorpora cabeceras o pies globales ajenos al mockup.
- Los nombres, las ofertas, los horarios y los documentos son datos de ejemplo. Los cambios se mantienen solo en memoria: desaparecen al recargar.
- No hay autenticación real, backend, base de datos, conexión a servicios, IA ni carga remota.
- No se ha recibido un archivo del logo ni una imagen del edificio. Los huecos institucionales y el fondo azul son provisionales. Consultar `assets/README.md`.
- Open Sans está declarada en la pila tipográfica; si no está instalada, se usa el fallback indicado en la guía.
