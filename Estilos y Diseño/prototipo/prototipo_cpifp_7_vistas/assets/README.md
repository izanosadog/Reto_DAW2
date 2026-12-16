# Activos locales pendientes

El prototipo funciona sin internet y no carga ficheros que todavía no existen.

## Logotipo institucional

Los bloques `.institution-logo` son huecos de texto, no una reproducción del logotipo oficial.
Cuando se disponga del archivo autorizado, guardarlo aquí como `logo-cpifp.svg` (y, si existe, la variante blanca `logo-cpifp-blanco.svg`), y sustituir el contenido de cada hueco por:

```html
<img src="assets/logo-cpifp.svg" alt="Logotipo CPIFP Bajo Aragón - Alcañiz, Teruel" width="180">
```

En la barra lateral y las cabeceras marino, usar la versión blanca oficial. Las cabeceras internas se generan desde `app.js`, en la sección «Cabeceras de las vistas 3-7».

## Foto del centro

El fondo del login se muestra como un degradado de la paleta. Al obtener una fotografía autorizada, guardarla como `centro.jpg` y añadir a `.login-view`:

```css
background: linear-gradient(rgba(10,61,98,.55),rgba(10,61,98,.55)), url("assets/centro.jpg") center/cover no-repeat;
```

## Tipografía

Se utiliza Open Sans cuando está instalada; en su ausencia, la pila de fallback de la guía.
Para garantizar Open Sans también sin conexión, guardar un archivo oficial WOFF2 variable (pesos 400–700) en `assets/open-sans.woff2` y añadir al inicio de `styles.css`:

```css
@font-face {
  font-family: "Open Sans";
  src: url("assets/open-sans.woff2") format("woff2");
  font-style: normal;
  font-weight: 400 700;
  font-display: swap;
}
```
