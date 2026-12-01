---
description: Cambia lo que elegiste para tu Jarvis (nombre, trato, cerebro, rutinas, funciones…) y lo vuelve a publicar
---

Seguí las reglas de `CLAUDE.md`.

1. Si no existe `mi-jarvis/jarvis.html`, todavía no hay asistente armado: ofrecé `/jarvis` y pará.
2. Leé el bloque de elecciones de `mi-jarvis/jarvis.html` y mostrale lo que tiene hoy en palabras, en una lista corta
   (nombre, trato, tono, cerebro, atajo, rutinas, funciones apagadas, lo que hace solo, correo, país). Si escribió algo
   después del comando («/jarvis-cambiar que me diga jefa»), usalo directo.
3. Preguntá qué quiere cambiar, con las mismas opciones de `/jarvis` (paso 2). Mostrá el cambio en una línea y pedí el OK.
4. Cambiá **solo** el bloque de elecciones (y el `<title>` si cambió el nombre).
5. **Si cambió el nombre**, rehacé el `Info.plist` del oído para que el cartel del micrófono diga el nombre nuevo:
   ```
   D="$HOME/Library/Application Support/Tu Jarvis/Oido.app"
   sed 's/__NOMBRE__/NOMBRE/g' oido/Info.plist > "$D/Contents/Info.plist"
   codesign --force -s - "$D"
   ```
   Si ese oído no existe (por ejemplo, el aviso «No encuentro mi oído»), hacé el paso 4 de `/jarvis` entero.
6. Antes de publicar decile: «cerrá la app antes de que la publique. Si está abierta mientras se actualiza, Claude muestra
   un cartel rojo de "autor desconocido"; si aparece, cerrala sin contestarlo. Al abrirla de nuevo te va a pedir los
   permisos otra vez». Esperá su OK.
7. Publicá sobre el mismo enlace: el que está en `mi-jarvis/enlace.txt`. La herramienta Artifact pide leer primero lo
   publicado (acción read con ese enlace); después publicá `mi-jarvis/jarvis.html` con ese `url`, sin pasar capacidades
   (quedan las que tiene). Si no hay `enlace.txt`, publicá como en `/jarvis` (paso 6) y guardá el enlace nuevo; en ese
   caso es otra app: que instale la nueva y borre la vieja de `~/Applications/Claude Apps/`.
8. Terminá con lo que le toca: abrir la app, **Despertar**, aceptar los permisos. La clave de ElevenLabs y la voz quedan
   guardadas en su Mac: no las tiene que poner de nuevo. Lo que le enseñó (rutinas, datos, pendientes) también queda,
   salvo las rutinas que sacaste del kit.
