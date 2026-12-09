# Propuestas de cambio a documentos protegidos

Cambios que los agentes proponen para `AGENTS.md`, `DESIGN.md`, `README.md`, `_planificacion/README.md`, `_planificacion/plantillas/`, `_planificacion/00_producto/reglas-de-negocio.md` o `.claude/`. **Ningún agente los aplica:** los revisa y aplica el desarrollador. Es la única fuente vigente de propuestas: no se repiten en las bitácoras, que solo enlazan aquí.

> Se crea en `00_producto/propuestas-documentos-protegidos.md` con la primera propuesta del proyecto.

## Cómo aplicarlas

1. Revisa la tabla de estado y abre cada propuesta `Pendiente`.
2. Comprueba que el «Texto actual» siga igual en el documento. Si cambió, la propuesta ya no vale: pídele al agente que la rehaga.
3. Aplica el «Texto propuesto» o descártala, y cambia su estado en la tabla con la fecha.

## Estado de las propuestas

| ID | Documento y sección | Origen | Fecha | Estado |
| :- | :------------------ | :----- | :---- | :----- |
| P-001 | `AGENTS.md` · sección | Iteración XX-YY o revisión al cierre | AAAA-MM-DD | Pendiente / Aplicada AAAA-MM-DD / Descartada AAAA-MM-DD |

## P-001 · Título breve

- **Documento:** `AGENTS.md`
- **Sección:** …
- **Por qué:** qué problema resuelve y qué pasa si no se aplica.

**Texto actual** (copiado literalmente del documento):

```text
…
```

**Texto propuesto:**

```text
…
```

## Propuestas de reglas de negocio

Una regla nueva, o una que reemplaza a otra, se propone aquí con el mismo formato:

- **Documento:** `_planificacion/00_producto/reglas-de-negocio.md`
- **Sección:** «Reglas vigentes · regla nueva» o «Reglas vigentes · reemplaza a RN-NNN».
- **Texto actual:** para una regla nueva, «(no existe)»; para un reemplazo, el bloque de la regla actual copiado literalmente.
- **Texto propuesto:** el bloque completo con el formato de `plantillas/regla-de-negocio.md`, **sin número** (se deja `RN-NNN`). El desarrollador asigna el siguiente ID al aceptarla y mueve la regla reemplazada a la sección de obsoletas.
- **Por qué:** qué dice el cliente o qué se observó, y quién lo confirmó. No se propone una regla que nadie confirmó: se pregunta.
