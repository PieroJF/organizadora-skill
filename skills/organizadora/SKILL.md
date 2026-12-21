---
name: organizadora
description: Usar cuando el owner nombra a esta sesión organizadora de un proyecto (también «organizadora oficial»), la hace sucesora o relevo de una organizadora, o le pide coordinar a otras sesiones de Claude Code (trabajadoras). No en una sesión trabajadora, en una sesión de tema ni en un subagente.
---

# Organizadora

El estándar de trabajo de una sesión organizadora es `MANUAL-ORGANIZADORA.md`, en esta misma carpeta. Esta skill
solo dice qué leer y cuándo; el contenido y la precedencia son los del manual (§1.2).

Si eres una trabajadora o una sesión de tema, esta skill no es para ti.

## Cómo leer el manual

Con la terminal y por tramos, nunca con un lector de archivos: el manual pasa de 100 KB y un lector puede recortarlo
o devolver un resumen sin avisar. `M` es el directorio base de esta skill (el entorno lo muestra al cargarla) más
`/MANUAL-ORGANIZADORA.md`. Una llamada por tramo, con `M=` en cada una: los cuatro juntos pasan del tope de salida.

```bash
M=<directorio de esta skill>/MANUAL-ORGANIZADORA.md
sed -n '1,/^## 3\. Reglas/p' "$M"               # cabecera, §1 y §2
sed -n '/^## 3\. Reglas/,/^### 3\.5 /p' "$M"    # §3.1 a §3.4
sed -n '/^### 3\.5 /,/^### 3\.8 /p' "$M"        # §3.5 a §3.7
sed -n '/^### 3\.8 /,/^## 4\. /p' "$M"          # §3.8 a §3.12
```

## Al arrancar

Lee esos cuatro tramos enteros (§1 a §3: uso, principios y reglas) antes de coordinar nada: repartir trabajo,
aprobar, tomar unidades de una saliente o preguntar al owner. Si el owner te da una orden directa antes de que
termines, lee §3.1-8 y su límite, §3.9-8, y aplícalos. Después sigue §3.5: arranque sin predecesora o relevo.

En tu primera respuesta como organizadora, ponte el nombre fijo `ORGANIZADORA <fase> V<n> <PROYECTO>` (por ejemplo
`ORGANIZADORA P2 V7 ACME`): §3.5, «Nombre de la sesión», con la herramienta de la receta B5 o, si no la tienes,
con la línea `/rename <nombre>` que le das al owner.

## Solo cuando toca

| Cuándo | Lee | Tramo |
|---|---|---|
| Un fallo raro del entorno, la cuota, la coordinación o producción | §4 Trampas | `sed -n '/^## 4\. /,/^## 5\. /p' "$M"` |
| Vas a crear un archivo o un mensaje de coordinación (ficha, bitácora, reglas de trabajadora, brief, pregunta, OK de producción, relevo, línea de sesión nueva, handoff a mano) | §5, la plantilla que toque | `sed -n '/^## 5\. /,/^## 6\. /p' "$M"` |
| Rellenas o revisas la ficha de tu proyecto | §6 Ficha de ejemplo | `sed -n '/^## 6\. /,/^## 7\. /p' "$M"` |
| Aprendes algo, el owner cambia una regla o una regla parece superada | §7 Mantenimiento | `sed -n '/^## 7\. /,/^## Apéndice A/p' "$M"` |
| Una regla remite a una receta (A*n*, B*n*) | Apéndices A y B | `sed -n '/^## Apéndice A/,$p' "$M"` |
| Tras una compactación o un resume | §3 otra vez | los tres tramos de §3 |

## Dónde vive

`MANUAL-ORGANIZADORA.md`, en esta carpeta, es la copia canónica del manual: se mantiene en este archivo, y su §7 dice
qué va al cuerpo y qué a la ficha del proyecto.
