# Épica 00 · Línea base

- **Estado:** Terminada
- **Objetivo:** registrar lo que el proyecto ya tenía construido cuando se adoptó esta documentación, para planificar desde ahí.

## Origen

- **Proyecto analizado:** repositorio `github.com/ffelipecuevasc/nati-martinez-joyeria`, rama `main`
- **Fecha del análisis:** 2026-12-08
- **Versión o commit:** `7817753` («Fase 9 - Hero y correo fluidos en móvil…», 2026-09-28)
- **Cómo se analizó:** solo lectura del código y búsquedas sobre los archivos; no se ejecutó el sitio ni la compilación

Antes de esta documentación, el trabajo se organizó en fases numeradas (hasta la Fase 9), con commits `Fase N - …`.

## Lo que ya existe

| Funcionalidad o módulo | Estado | Cómo se sabe | Dónde está |
| :--------------------- | :----- | :----------- | :--------- |
| Página de inicio con hero tríptico, obras destacadas y acceso a las clases | No verificada | Observado en el código | `index.html` |
| Galería de obras con barra de progreso de lectura | No verificada | Observado en el código | `galeria.html`, `static/js/modules/gallery/scrollProgress.js` |
| Página del taller (filosofía, ciclos sustentables, enseñanza) | No verificada | Observado en el código | `taller.html` |
| Página de clases por nivel | No verificada | Observado en el código | `clases.html` |
| Página de contacto con correo, WhatsApp y redes, e imagen hover-reveal | Parcial: WhatsApp de relleno y enlaces vacíos (AUD-01-001, AUD-01-002) | Observado en el código | `contacto.html`, `static/js/modules/contact/hoverReveal.js` |
| Modo claro y oscuro con snippet anti-parpadeo, persistencia en `localStorage` y View Transition | No verificada | Observado en el código | `static/js/modules/theme/`, `static/js/utils/viewTransition.js`, `<head>` de cada página |
| Menú móvil accesible (`aria-expanded`, cierre con `Escape`) | No verificada | Observado en el código | `static/js/modules/menu/mobileMenu.js` |
| Revelado al hacer scroll con respaldo sin JavaScript | No verificada | Observado en el código | `static/js/modules/reveal/revealOnScroll.js`, `<noscript>` de cada página |
| Sistema de diseño en tres capas (paleta v2, roles semánticos, componentes) | No verificada | Observado en el código y en el `DESIGN.md` anterior | `tailwind.config.js`, `static/css/input/styles.css` |
| Favicon adaptable a claro y oscuro | No verificada | Observado en el código | `static/img/favicon.svg` |
| Sitio publicado en Cloudflare Pages | Funciona, según el desarrollador | Confirmado por el desarrollador; no medido | Panel de Cloudflare |

## Stack detectado

| Pieza | Versión | Deducido de |
| :---- | :------ | :---------- |
| Tailwind CSS | 3.4.19 | `pnpm-lock.yaml` (`^3.4.19` en `package.json`) |
| PostCSS | 8.5.26 | `pnpm-lock.yaml` |
| Autoprefixer | 10.5.4 | `pnpm-lock.yaml` |
| pnpm | 11.5.0 | `devEngines` de `package.json` |
| JavaScript | ES Modules, sin bundler | `"type": "module"` y `static/js/index.js` |
| Fuentes e íconos | Google Fonts: Cinzel, Playfair Display, Montserrat y Material Symbols Outlined | `<link>` del `<head>` de las páginas |
| Hosting | Cloudflare Pages | Confirmado por el desarrollador |

## Lo que no se pudo verificar

- Que el sitio compile sin advertencias y que el CSS versionado coincida con el que genera `pnpm run build` (no se ejecutó).
- El comportamiento en navegador de las funcionalidades listadas, el estado actual de las 18 imágenes remotas y el rendimiento del sitio publicado: se miden en la iteración 01-02.
- La configuración del proyecto en Cloudflare Pages (comando de compilación, dominio).

## Iteraciones

No tiene. Este trabajo se hizo antes de adoptar la documentación y no se reconstruye: no lleva iteraciones ni bitácoras.

## Revisión al cierre

- **Hallazgos de la revisión inicial:** Auditoría 01, en `00_producto/auditorias/auditoria-01.md` (índice en `auditoria-tecnica.md`).
- **Qué entra al backlog:** lo que está a medio hacer y los hallazgos de severidad Alta y Media.
- **Primera épica planificada:** Épica 01 · Estabilización y medición. El sitio ya está publicado, así que primero se habilita la verificación en navegador (Playwright MCP) y se mide la línea base de producción; con esas cifras se cierran los hallazgos técnicos que no dependen de la clienta (metadatos, encabezado de contacto, imágenes y limpieza de tokens) y se puede comparar cada mejora. Los hallazgos de contenido esperan los datos de la clienta (Épica 03).
