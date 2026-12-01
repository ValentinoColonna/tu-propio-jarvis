---
description: Te arma tu propio Jarvis con unas preguntas y lo publica en tu cuenta de Claude, listo para instalar como app
---

Seguí las reglas de `CLAUDE.md`. Son ocho pasos (del 0 al 7); antes de cada uno, decí en una línea qué hacés y más o menos cuánto tarda: las preguntas,
unos dos minutos; armar la copia y el oído, menos de un minuto; publicar, uno o dos minutos.

## 0 · Presentación (tres líneas)

Qué vas a hacer: unas preguntas (dos minutos), armar su asistente en esta carpeta, dejarle el oído en su lugar y
publicarlo en su cuenta de Claude. Que le vas a pedir permiso para cada cosa que hagas en su Mac, y que la clave de
ElevenLabs **no** te la tiene que dar: se pega después, en la app.

Si ya existe `mi-jarvis/jarvis.html`, ya tiene uno armado: ofrecé `/jarvis-cambiar` y no sigas.

## 1 · Comprobar sin instalar nada

- `sw_vers -productVersion`: hace falta macOS 13 o posterior. Si es anterior, decilo y pará.
- Que tengas la herramienta para publicar páginas (Artifact). Si no la tenés, explicá lo de `CLAUDE.md` › «Si algo no
  anda» y pará.

## 2 · Las preguntas

De a una o dos por vez. Usá la herramienta de preguntas si la tenés, con la opción recomendada primero; si no, una lista
corta. Si la persona contesta «lo que recomiendes», tomá la recomendada y seguí.

1. **¿Cómo se llama?** Lo escribe la persona. Sugerencias: Tino, Vera, Max, Nova. Corto y fácil de decir, porque es la
   palabra que lo despierta. Solo letras, números y espacios, hasta 24.
2. **¿Cómo te dice?** «jefe» (recomendado) · «jefa» · tu nombre · lo que escribas.
3. **¿Cómo habla?** Rioplatense, de vos (recomendado) · neutro, de tú.
4. **Cerebro.** Rápido (recomendado: contesta en uno o dos segundos) · Equilibrado · Profundo. Los dos últimos piensan
   mejor, tardan más y gastan más de tu plan. Siempre es Claude, con tu cuenta.
5. **Rutinas para arrancar** (puede elegir varias o ninguna). Son órdenes con nombre: decís «modo trabajo» y lo hace.
   - «modo trabajo» (recomendado): `abrí Calendario y Notas y poné el volumen en 30`
   - «modo descanso»: `abrí Música y poné el volumen en 50`
   - «a dormir»: `poné el modo oscuro y el volumen en 10`
   Preguntá si quiere que alguna se la proponga sola a una hora (por ejemplo «modo trabajo» a las 09:00).
6. **Atajo y cómo lo llamás.** Atajo: Opción + Mayúsculas + Espacio (recomendado, `Alt+Shift+Space`) · Control + Opción
   + Espacio (`Control+Alt+Space`) · Opción + Mayúsculas + J (`Alt+Shift+J`). Si ya tiene otro asistente con un atajo,
   que elija uno distinto. Escucha: solo si decís su nombre (recomendado, porque cada frase que escucha va a ElevenLabs y gasta
   créditos) · siempre a la escucha.
7. **Funciones.** Todas prendidas (recomendado), o apagar las que no quiera: agenda, archivos (buscar, leer, mover,
   ordenar), volumen y modo oscuro, recordatorios, avisos, clima, dólar, noticias, correo, WhatsApp, llamadas. El dólar
   solo sirve en Argentina: si el país no es AR, recomendá apagarlo.
8. **¿Querés que te hable primero?** Las cuatro tildadas (recomendado): aviso antes de cada compromiso (`aviso`; ¿cuántos
   minutos antes? 10 recomendado), parte del día (`parte`), vigía de una carpeta (`vigia`; ¿cuál? Descargas recomendada:
   `~/Downloads`; Escritorio es `~/Desktop` y Documentos `~/Documents`) y cierre del día (`cierre`; ¿a qué hora? 19:00
   recomendado). Contale que mira la Mac una vez por minuto sin usar Claude, propone con una tarjeta «Hacelo / Ahora no»
   y que «No me interrumpas» lo calla. `rutinas_con_hora` y `pendientes` no se preguntan aparte: van prendidas si dejó
   alguna de las cuatro, y apagadas si apagó todas.
9. **¿Cómo mandás correos y de qué país sos?** Gmail en el navegador (recomendado: anda sin configurar nada; te deja el
   borrador y Enviar lo tocás vos) · el programa Mail de la Mac (manda de verdad, siempre después de tu sí; necesita una
   cuenta cargada en Mail). País: el código de dos letras (AR, UY, CL, MX, ES…), para los números de WhatsApp.

Mostrá un resumen de cinco líneas con lo elegido y pedí el OK antes de armar.

## 3 · Armar su copia

1. Copiá la plantilla: `mkdir -p mi-jarvis && cp plantilla/jarvis.html mi-jarvis/jarvis.html`.
2. En `mi-jarvis/jarvis.html`, cambiá **solo** lo que está entre `ELECCIONES` y `FIN DE LAS ELECCIONES`: el JSON con lo
   elegido (campos en `CLAUDE.md`) y el nombre en `<title>…</title>`. Nada más del archivo. Si algún texto del JSON
   tiene el signo «menor que», escribilo como `\u003c`.
3. Comprobá que el JSON quedó bien formado con este comando, que viene en toda Mac (tiene que decir `JSON bien: NOMBRE`):
   ```
   osascript -l JavaScript -e 'ObjC.import("Foundation"); function run(a) { var t = ObjC.unwrap($.NSString.stringWithContentsOfFileEncodingError(a[0], 4, null)); var m = "id=\"jarvis-elecciones\">", i = t.indexOf(m) + m.length; var o = JSON.parse(t.slice(i, t.indexOf("</script>", i))); return "JSON bien: " + o.nombre; }' "$PWD/mi-jarvis/jarvis.html"
   ```

## 4 · El oído en su lugar

Va en `~/Library/Application Support/Tu Jarvis/Oido.app` y se llama como el asistente (es el nombre que va a decir el
cartel del micrófono). **No se copia de la carpeta del kit:** si el kit llegó en un ZIP bajado con el navegador, todo lo
que trae tiene la marca de «bajado de internet» y macOS frenaría el oído. Se baja aparte, del repositorio del kit.

Antes, decile en una línea: «el oído es una mini app armada por quien hizo el kit; no está firmada por un desarrollador
registrado en Apple. La bajo del repositorio del kit y compruebo que sea exactamente la publicada».

Dirección del oído: `https://raw.githubusercontent.com/ValentinoColonna/tu-propio-jarvis/v1/oido/jarvis-oido`
Suma SHA-256 que tiene que dar: `c7c8b1b142103ac4f81516f2b7159c2642a2b8722266da6bd3af902a04abb69b`

1. Bajarlo a un archivo nuevo (no pide permisos; reemplazá `DIRECCION` por la dirección de arriba):
   ```
   D="$HOME/Library/Application Support/Tu Jarvis/Oido.app"
   mkdir -p "$D/Contents/MacOS"
   curl -fsSL -o "$D/Contents/MacOS/jarvis-oido.nuevo" "DIRECCION"
   ```
   Si `curl` falla (sin internet, dirección caída): borrá el archivo a medio bajar y pasá al paso 5.
2. Comprobar la suma contra **la escrita arriba** (no contra un archivo de la carpeta):
   `shasum -a 256 "$D/Contents/MacOS/jarvis-oido.nuevo"` tiene que empezar con esa suma, entera. Si no coincide, borrá
   `jarvis-oido.nuevo`, decile en una línea que lo bajado no es el oído publicado y pasá al paso 5. No lo uses.
3. Ponerlo en su lugar y nombrarlo (reemplazá `NOMBRE` por el nombre elegido; estos comandos van desde la carpeta del kit):
   ```
   mv "$D/Contents/MacOS/jarvis-oido.nuevo" "$D/Contents/MacOS/jarvis-oido"
   chmod 755 "$D/Contents/MacOS/jarvis-oido"
   sed 's/__NOMBRE__/NOMBRE/g' oido/Info.plist > "$D/Contents/Info.plist"
   codesign --force -s - "$D"
   ```
   Si `codesign` dice «replacing existing signature», es normal: no es un error.
4. Que no tenga la marca: `xattr -r "$D"`. Si en lo que muestra aparece `com.apple.quarantine`, **no lo abras** y pasá al
   paso 5. (`com.apple.provenance` es normal y no frena nada.)
5. Que arranque: `open -n -g -W -a "$D" --args --prueba --salida "$TMPDIR/jarvis-prueba.json" && cat "$TMPDIR/jarvis-prueba.json"`
   tiene que mostrar `{"ok":true,…}`. Esto no pide ningún permiso.

## 5 · Si el oído no se pudo bajar, no coincide, quedó marcado o no arranca

Nunca le saques la marca a un archivo que la tiene (ni `xattr -d`, ni `xattr -c`, ni copiarlo de otra forma): si macOS
lo frena, el kit no lo destraba.

- Si `xcode-select -p` contesta una ruta (tiene las herramientas de Apple): armalo desde el código de la carpeta del kit,
  `swiftc -O oido/oido.swift -o "$D/Contents/MacOS/jarvis-oido"` (tarda de segundos a un par de minutos), firmalo con el
  mismo `codesign`, revisá la marca como en el 4.4 y repetí la prueba.
- Si no: **no instales nada.** Decíselo en llano: «el asistente anda igual: le escribís y te contesta hablando. Si querés
  que te escuche, macOS te deja habilitar el oído vos en Ajustes del Sistema › Privacidad y seguridad › "Abrir
  igualmente"». Eso lo hace la persona; vos no. Seguí con el paso 6.

## 6 · Publicar en su cuenta

1. Decí qué vas a publicar: «una página privada en tu cuenta de Claude, con acceso a tu compu si vos se lo das al
   instalarla. Nadie más la ve». Publicar lee la página entera, así que gasta un poco de tu plan.
2. Publicá `mi-jarvis/jarvis.html` con la herramienta Artifact (acción publish), tal cual: no la rediseñes, no le
   agregues nada y no uses plantillas de tipos. La herramienta pide leer el archivo entero antes (unos 145 KB): es
   normal. Capacidades: `{"desktop": {}, "sample": {}}`. Ícono: `robot`.
   Descripción: «Mi asistente personal en la Mac».
3. Guardá el enlace que te devuelve en `mi-jarvis/enlace.txt` (solo el enlace).

## 7 · Lo que le toca a la persona

Terminá con esta lista, numerada y sin nada más:

1. En la página que se abrió, tocá **Instalar como app** (el botón amarillo debajo del círculo). Queda el ícono en el
   Dock.
2. Abrí la app y tocá **Despertar a NOMBRE**. Te pide cinco permisos: flotar encima de todo, el atajo, el acceso a tu
   compu, avisos y el ícono en la barra de arriba. Los tres primeros son los que lo hacen andar; decidís vos cada uno.
3. Pegá tu clave de ElevenLabs en el casillero amarillo y tocá **Guardar**. Se saca en elevenlabs.io › Developers › API
   Keys; conviene crearla solo con «voz a texto», «texto a voz» y «ver voces», y con un tope de créditos.
4. Tocá **cambiar** en la voz hasta encontrar la que te guste.
5. Tocá el micrófono y decí «NOMBRE, ¿me escuchás?». La primera vez macOS te pregunta por el micrófono; la primera vez
   que le pidas la agenda o un contacto, por Calendario y Contactos.

Y una línea final: si algo no anda o querés cambiar algo, escribí `/jarvis-cambiar`.
