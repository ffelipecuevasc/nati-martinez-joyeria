# Natalia Martínez · Joyería Sustentable

Sitio web estático de la orfebre chilena Natalia Martínez: su portafolio de joyería sustentable, la filosofía de su taller y sus clases, con una interfaz minimalista de alta gama en modo claro y oscuro.

🔹 **Sitio:** PENDIENTE_DESARROLLADOR
🔹 **Repositorio:** https://github.com/ffelipecuevasc/nati-martinez-joyeria
🔹 **Desarrollo:** Felipe Cuevas (https://github.com/ffelipecuevasc)

---

## 1. De qué trata el proyecto

Natalia Martínez crea joyas de autor con un enfoque sustentable y enseña el oficio. El sitio le da una vitrina propia para mostrar sus obras, contar cómo trabaja y presentar sus clases a quienes quieren aprender orfebrería, con una estética que respeta el carácter orgánico y artesanal de sus piezas.

El sitio tiene cinco páginas:

- **Inicio:** presentación de la orfebre con un tríptico fotográfico (creación, reparación y clases), obras destacadas y acceso a las clases.
- **Galería:** las obras de autor, con una barra de progreso de lectura.
- **El Taller:** la filosofía de trabajo, los ciclos sustentables y la enseñanza.
- **Clases:** los programas de aprendizaje, por nivel.
- **Contacto:** correo, WhatsApp y redes sociales.

## 2. Tecnologías y para qué sirve cada una

🔸 **HTML5 semántico:** la estructura de cada página, pensada para lectores de pantalla y buscadores.
🔸 **Tailwind CSS 3.4, con PostCSS y Autoprefixer:** los estilos de la interfaz, a partir de un sistema de tokens de color y tipografía documentado en `DESIGN.md`.
🔸 **JavaScript (ES Modules, sin frameworks):** las microinteracciones (cambio de tema, menú móvil, revelado al hacer scroll, progreso de la galería), cada una en su propio módulo.
🔸 **View Transitions API:** la transición del cambio entre modo claro y oscuro, en los navegadores que la soportan.
🔸 **Node.js y pnpm:** compilar y minificar los estilos de Tailwind.
🔸 **Cloudflare:** el hosting del sitio publicado.

## 3. Cómo está construido

Es un sitio estático: cada página es un archivo HTML independiente que el navegador recibe tal cual, sin servidor de aplicación ni base de datos. Los estilos se escriben como utilidades de Tailwind en el HTML y como componentes propios en una hoja de entrada; Tailwind los compila en una sola hoja minificada, que se versiona junto al código.

Los colores se organizan en tres capas: una paleta cruda, unos roles semánticos (fondo, texto, título, acento, ornamento) que cambian según el modo claro u oscuro, y los componentes que consumen esos roles. Así, cambiar de tema es alternar una sola clase en la página.

Todas las páginas comparten un único punto de entrada de JavaScript, que arranca cada módulo solo si su parte de la página existe. Sin JavaScript, el contenido sigue visible.

## 4. Organización del repositorio

```text
/
├── public/                            Lo único que se publica
│   ├── index.html · galeria.html · taller.html · clases.html · contacto.html   Las cinco páginas
│   ├── _headers · _redirects          Cabeceras y redirecciones de Cloudflare
│   └── static/
│       ├── css/input/styles.css       Tokens y componentes propios (fuente)
│       ├── css/output/tailwind.css    Hoja compilada que se publica
│       ├── img/                       Imágenes y favicon
│       └── js/
│           ├── index.js               Punto de entrada único
│           ├── modules/               Un módulo por funcionalidad (tema, revelado, galería, contacto, menú)
│           └── utils/                 Utilidades compartidas
├── tailwind.config.js · postcss.config.js                                  Configuración de los estilos
├── package.json · pnpm-lock.yaml                                           Dependencias de desarrollo
├── wrangler.jsonc                     Configuración del Worker de Cloudflare
├── AGENTS.md · DESIGN.md · README.md
├── .claude/                       Permisos y protecciones para Claude Code
└── _planificacion/                Producto, backlog, decisiones, auditorías, épicas e iteraciones
```

## 5. Qué necesitas para trabajar con el proyecto

Node.js y pnpm para compilar los estilos, y un servidor HTTP local para ver el sitio (abrir los archivos directamente en el navegador bloquea los módulos de JavaScript). Los comandos de desarrollo y compilación están en `AGENTS.md`.

## 6. Cómo se publica

Cloudflare sirve la carpeta `public/` como sitio estático: entrega las páginas, la hoja de estilos compilada y los módulos de JavaScript tal como están en esa carpeta, con rutas relativas entre ellos. Lo que queda fuera de `public/` (documentos, configuración y planificación) no se publica.

## 7. Metodología de trabajo

El desarrollo se organiza en épicas e iteraciones documentadas en `_planificacion/`, a partir de un backlog priorizado. Cada iteración deja una bitácora con lo que se hizo, cómo se verificó y qué se aprendió, y las decisiones técnicas se registran como RDA (Registro de Decisión Arquitectónica). El detalle está en `_planificacion/README.md`.

Los agentes de IA que colaboran en el proyecto siguen las reglas de `AGENTS.md`. Los commits, pushes y merges los hace exclusivamente el desarrollador.

## 8. Autoría y licencia

Desarrollado por **Felipe Cuevas (https://github.com/ffelipecuevasc)** para **Natalia Martínez (orfebre)**.

Licencia y reserva de marca: PENDIENTE_DESARROLLADOR.