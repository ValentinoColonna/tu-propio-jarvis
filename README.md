# Tu propio Jarvis

Un asistente que vive en tu Mac: le hablás, te contesta con voz, piensa con tu Claude y hace cosas en tu compu.
Te avisa antes de cada compromiso, te arma el parte del día, mira tus descargas y te cierra el día. Agenda, busca y lee
tus archivos, los ordena, te deja escrito un WhatsApp, te prepara un correo y llama por vos. Siempre te pregunta antes
de hacer algo que importa.

Esta carpeta no es el asistente: es el **kit que lo arma**. Lo abrís en Claude, escribís `/jarvis`, contestás unas
preguntas y tu propio Claude te lo arma a tu gusto y lo publica en tu cuenta.

## Qué necesitás

- **Una Mac** con macOS 13 o posterior. En Windows no anda: las manos y el oído están hechos con cosas de Mac.
- **Claude para computadora con un plan pago** (Pro o superior). El plan gratuito no incluye Claude Code ni publicar
  páginas. Cada cosa que le pedís al asistente gasta de tu plan, igual que un mensaje en el chat.
- **Una cuenta de ElevenLabs para hablarle.** Es lo que pasa tu voz a texto y le pone voz a las respuestas. Sin clave,
  le escribís y contesta con la voz de la Mac.
- Internet.

## Cómo se arma

| Paso | Qué hacés | Qué pasa |
|---|---|---|
| 1 | Bajás esta carpeta (en la página del repositorio: **Code › Download ZIP**) y la descomprimís | Queda la carpeta del kit |
| 2 | Abrís Claude para computadora, pestaña **Code**, y elegís esa carpeta | Claude te pregunta si confiás en la carpeta |
| 3 | Escribís `/jarvis` | Claude se presenta y te cuenta qué va a hacer |
| 4 | Contestás las preguntas: nombre, cómo te dice, cómo habla, cerebro, rutinas, atajo, funciones, si querés que te hable primero, y cómo mandás correos | Cada una trae una opción recomendada |
| 5 | Aprobás los carteles de Claude | Arma tu asistente, deja su oído en tu Mac, lo publica en tu cuenta y lo abre |
| 6 | Tocás **Instalar como app** | Queda el ícono en el Dock |
| 7 | Abrís la app, tocás **Despertar** y aceptás los permisos | Flotar encima de todo, el atajo, el acceso a tu compu, avisos y el ícono en la barra de arriba |
| 8 | Pegás tu clave de ElevenLabs en el casillero amarillo y elegís la voz | La clave queda en un archivo de tu Mac: no pasa por el chat ni por la página |
| 9 | Decís «¿me escuchás?» con su nombre adelante | Te contesta con su nombre y su voz |

Nada viene aprobado de antemano: cada cosa que Claude hace en tu Mac la ves y la aprobás vos.

**La clave de ElevenLabs:** se saca en elevenlabs.io, en Developers › API Keys. Conviene crearla solo con permiso de
«voz a texto», «texto a voz» y «ver voces», y con un tope de créditos. No se la des a Claude en el chat: se pega en la app.

**Para cambiarle algo después** (el nombre, el trato, las funciones…): abrí la carpeta en Claude y escribí
`/jarvis-cambiar`. Cerrá la app antes de que se publique la versión nueva; al abrirla te pide los permisos otra vez.

## Qué hace solo, y cómo lo callás

Una vez por minuto mira la hora, tu agenda y una carpeta de tu Mac. Eso no usa Claude: no gasta tu plan.

- **Antes de cada compromiso** (diez minutos, o lo que elijas): «en diez tenés la firma del contrato, ¿te busco lo que
  tengas para eso?».
- **El parte del día**, la primera vez que lo llamás: qué tenés hoy, qué quedó pendiente y una propuesta.
- **El vigía de Descargas**: cuando baja un archivo nuevo, te ofrece guardarlo o contarte qué es.
- **El cierre del día**, a la hora que elijas o cuando decís «terminé»: qué hiciste, qué quedó y qué tenés mañana.
- **Rutinas con horario** («todos los días a las nueve, modo trabajo») y **pendientes** («tengo que llamar al contador»).

Cuando encuentra algo, lo dice en una frase y muestra una tarjeta con **Hacelo** y **Ahora no**; también se contesta por
voz. Claude entra recién cuando decís que sí. Nunca te interrumpe en medio de un pedido. **No me interrumpas** (en
ajustes o en el ícono de arriba) lo calla, y en «modo grabación» se calla solo hasta que decís «terminé de grabar».

## Comunicación

Antes de que algo salga de tu compu te dice a quién y qué, y espera tu sí. El destinatario sale solo de tus Contactos,
de lo que le enseñaste o de lo que le dictás en ese momento; nunca de un archivo o una página que leyó.

- **Correo:** te deja el borrador en Gmail y Enviar lo tocás vos; o, si elegiste el programa Mail y tenés una cuenta
  cargada ahí, lo manda después de tu sí.
- **WhatsApp:** abre el chat con el mensaje escrito; **Enviar lo tocás vos**. Los números necesitan el código de país.
- **Llamar:** busca el número en tus Contactos, pregunta «¿llamo?» y se lo pasa a la Mac, que llama a través de tu iPhone
  (misma cuenta de Apple, «Llamadas en otros dispositivos» prendido). Marca y nada más.

## Lo que no puede, y por qué

| No puede | Por qué |
|---|---|
| Andar con el plan gratuito de Claude | Claude Code y publicar páginas piden plan pago |
| Avisarte con la app cerrada o la Mac dormida | Solo actúa abierta. Con el ícono arriba, cerrar la ventana la esconde y sigue mirando |
| Ver tu pantalla | macOS no lo deja |
| Usar la voz o el dictado de Claude | Claude no se los da a una app instalada |
| Pensar con ChatGPT o Gemini | Es «con tu Claude» |
| Leer tus correos o tus chats | No los lee: además, sería la puerta para que alguien de afuera le cuele una orden |
| Mandar un WhatsApp solo | WhatsApp no deja que otro programa envíe |
| Más de 16 acciones en un pedido | Es el tope de Claude |
| Cambiarle algo sin que pida los permisos otra vez | Cada versión nueva los vuelve a pedir |
| Andar desde el celular | Vive en la computadora |

## La letra chica

- **Lo que sale de tu compu:** lo que le pedís y lo que tiene que leer para contestarte va a Claude, con tu cuenta. Lo
  que le decís en voz alta va a ElevenLabs para pasarlo a texto, y sus respuestas van a ElevenLabs para ponerles voz: eso
  gasta créditos de tu cuenta de ElevenLabs. El clima se pide con la ubicación aproximada de tu conexión.
- **Armar el kit también gasta de tu plan:** Claude lee la página entera antes de publicarla.
- **El oído** es una mini app que escucha el micrófono y lee tu agenda y tus Contactos para el asistente. Viene armada
  (Apple Silicon e Intel) y su código está a la vista en `oido/oido.swift`. **No está firmada por un desarrollador
  registrado en Apple:** Claude la baja del repositorio del kit y comprueba que sea exactamente la publicada. Si macOS
  igual la frena, el asistente anda escrito y hablado; si querés que te escuche, la habilitás vos en Ajustes del
  Sistema › Privacidad y seguridad › «Abrir igualmente».
- **Cuentas de empresa** (Team o Enterprise): el acceso a la computadora puede venir apagado; lo prende un administrador.
- **«Instalar como app» está en prueba** y llegando de a poco: si no te aparece el botón, todavía no te llegó.
- Habla castellano. Otros idiomas no están en esta versión.

## Dónde queda cada cosa

- La app: en el Dock y en `~/Applications/Claude Apps/`.
- Lo suyo (el oído, tu clave de ElevenLabs, su memoria, tus pendientes y lo que pasó cada día, que borra a las dos
  semanas): `~/Library/Application Support/Tu Jarvis/`.
- Tu copia y el enlace de lo publicado: `mi-jarvis/` en esta carpeta.

**Para sacarlo:** borrá la app de `~/Applications/Claude Apps/`, la carpeta `~/Library/Application Support/Tu Jarvis/`
y, si querés, la página publicada desde tu lista de artefactos en Claude.
