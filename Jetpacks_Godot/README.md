# Super Intergalactic Gang: port a Godot 4.7

Este es el port del proyecto de GameMaker: Studio `Jetpacks.gmx` a Godot 4.7.2.

Usa sólo los recursos originales: 240 sprites, 6 fondos, 89 sonidos y 7 fuentes. No se agregó ni se inventó ningún asset.

## Cómo ejecutarlo

Abrí la carpeta `Jetpacks_Godot` con Godot 4.7 y ejecutá el proyecto con F5.

Desde la terminal:

```
godot --path Jetpacks_Godot
```

El original arranca a pantalla completa y este port también. Si querés usar ventana, agregá `--windowed`.

**Controles**

El GML trae `ARGENTRON = true` (build de gabinete), pero el port se genera con `ARGENTRON_BUILD = False` (en `tools/transpile.py`), que desactiva esa línea: así hay menú del título, opciones y la opción **Multiplayer**. Con `ARGENTRON_BUILD = True` el juego no muestra el menú ni las opciones, y usa estos controles de teclado (los del gabinete):

| Acción | Jugador 1 | Jugador 2 |
|---|---|---|
| Moverse | W A S D | Flechas |
| Disparar | F | I |
| Time distort | G | O |
| Confirmar | 1, F, G, H, C, V o B | 2, I, O, P, J, K o L |

La versión hogareña (la que se genera por defecto) usa flechas para moverse, Z para disparar, X para el time distort y Enter para confirmar, y además acepta gamepads.

**Parámetros.** Los parámetros originales siguen funcionando: `-god_mode_jupitronic` (modo dios), `-kiddy_mode` y `-ABACABB` (variantes del personaje 25). Por ejemplo:

```
godot --path Jetpacks_Godot -- -god_mode_jupitronic
```

## Multijugador online (extensión del port)

No existe en el original. En el menú principal, **Multiplayer** abre el lobby:

- **Name** y **Character**: tu nombre y tu personaje. Con **Random**, el personaje se sortea al empezar.
- **Host**: abre una partida en el puerto que elijas (7777 por defecto). El puerto se abre en el router con UPnP, sin configurar nada:
  - primero se le consulta al router si ese puerto ya está mapeado. Si apunta a esta PC, se reutiliza. Si apunta a otra, se avisa que hay que usar otro puerto;
  - si está libre, se agrega el mapeo, que queda abierto entre partidas y se borra al cerrar el juego;
  - si el router no tiene UPnP, el lobby lo avisa y se puede jugar en la red local o abriendo el puerto a mano (UDP).

  El lobby muestra la IP pública y la de la red local para pasársela a los demás.
- **Join**: te conecta a la IP (o nombre de host) y puerto del host.
- **Lobby**: muestra la lista de jugadores (hasta 4) con su personaje y su ping. Sólo el host puede iniciar la partida, y sólo cuando hay al menos 2 jugadores.

**En la partida**, cada jugador usa su teclado (flechas o WASD, Z o F para disparar, X o G para el time distort, Enter para confirmar, Esc para pausar) o su primer gamepad. Sobre cada nave aparece el nombre de su jugador. La pausa y los menús de pausa y game over los maneja cualquier jugador. Al salir al menú principal todos vuelven al lobby. Si se desconecta un cliente, su nave queda quieta y la partida sigue. Si se desconecta el host, la partida termina.

**Cómo funciona.** Es lockstep determinista (`scripts/net/net.gd`):
- cada equipo simula el juego completo y por la red sólo viajan los inputs, un byte por jugador y por frame;
- el host junta los inputs de todos y reenvía cada frame completo a los clientes;
- el retardo de input se calcula con el ping al empezar (3 frames en LAN);
- al empezar, el host manda la semilla del azar y los globales del juego, así que todos parten del mismo estado;
- cada 120 frames se comparan checksums del estado. Si no coinciden, aparece **OUT OF SYNC** (no debería pasar entre equipos con el mismo build).

| Archivo | Contenido |
|---|---|
| `scripts/net/net.gd` | Autoload `Net`: conexión ENet, protocolo del lobby, lockstep, input virtual y checksums. |
| `scripts/net/upnp_helper.gd` | UPnP en un hilo: consulta del mapeo (SOAP `GetSpecificPortMappingEntry`), apertura y borrado. |
| `scripts/net/lobby.gd` | Interfaz del lobby. |
| `scripts/net/overlay.gd` | Nombres sobre las naves y avisos (esperando jugadores, desconexiones, desync). |
| `scripts/ext/splash_obj.gd` | Menú principal con la opción Multiplayer. Hereda del `splash_obj` generado (el runner usa `scripts/ext/<objeto>.gd` si existe). |

Cambios para soportar 3 y 4 jugadores (`PATCHES` y `S_PATCHES` en `tools/transpile.py`). Con 1 o 2 jugadores el juego es idéntico al original:
- las condiciones `players == 2` pasan a ser `players >= 2`;
- la fusión sigue siendo sólo entre p1 y p2;
- el rayo de p3 y p4 libera a su jugador al terminar.

Además, `getCtrl` toma el input de la red cuando hay una partida online. Mientras dura la partida, `Snd` responde `audio_is_playing` y las ganancias según los frames de la simulación y no según el reloj, y las opciones no se guardan.

**Prueba automática en red** (sin tocar el router):

```
godot --headless --path Jetpacks_Godot --fixed-fps 60 -- --net-host=7777 --net-start=2 --net-bot --net-no-upnp
godot --headless --path Jetpacks_Godot --fixed-fps 60 -- --net-join=127.0.0.1:7777 --net-bot
```

`--net-start=N` hace que el host empiece cuando haya N jugadores. `--net-bot` juega con input aleatorio. Cada segundo se imprime una línea `[net]` con el frame y el estado de sincronización.

## Cómo está hecho

La lógica del juego no se reescribió a mano. Un transpilador GML a GDScript (`tools/transpile.py`) la generó a partir del código GML original, así que cada evento y cada script conserva la estructura y los valores del original.

| Archivo | Contenido |
|---|---|
| `scripts/objects/*.gd` | Un archivo por objeto GML. Cada evento es una función: Create, Step, Begin Step, Destroy, Draw, Draw GUI, User Events, Outside View, Intersect Boundary y Animation End. |
| `scripts/s.gd` | Autoload `S` con los scripts GML y el código de creación de cada room. |
| `scripts/g.gd` | Autoload `G` con las variables `globalvar` y la emulación de la API de GameMaker que usa el juego: draw, random, instancias, ini, gamepad, archivos, etc. |
| `scripts/snd.gd` | Autoload `Snd`, que emula `audio_*`: ids de reproducción, loop, pitch, fades de ganancia, pausa y volumen por sonido. |
| `scripts/gm_inst.gd` | Clase base `GMInst`, equivalente a una instancia de GM: variables built-in, speed/direction, hspeed/vspeed y colisiones por máscara. |
| `scripts/runner.gd` | Bucle de 60 pasos por segundo con el orden de eventos de GM:S. Maneja rooms, fondos con scroll y tiling, la vista con temblor y el dibujo ordenado por `depth`. Implementa el flash blanco (`d3d_set_fog`) y el blend aditivo (`bm_max`). |
| `data/*.json` | Metadatos de sprites (origen, bbox, frames), fondos, sonidos (volumen), fuentes (tabla de glifos de GM) y rooms. |

Para regenerar los assets y el código desde `Jetpacks.gmx`, ejecutá los scripts de `tools/` en este orden:

1. `convert.py`
2. `fonts.py`
3. `transpile.py`

## Diferencias con el original

- **Colisiones.** Se usa la caja (bbox) de cada sprite, con escala y rotación. GM tenía máscaras precisas o elípticas en algunos sprites; acá se aproximan por la caja.
- **Blend.** `bm_max` se aproxima con blend aditivo.
- **Contenido sin portar.** No se portó lo que el juego no alcanza nunca: la selección multijugador local `PlayerSelectMP` (el multijugador online es una extensión aparte, ver arriba) y los objetos de prueba `obj_controller`, `brush`, `object28`, `object30`, `init_obj` y `signature`.
- **Joysticks (sólo con `ARGENTRON = false`).** Los joysticks DirectInput de GM no existen en Godot. Cualquier mando se trata como gamepad XInput, que es la otra rama que ya tenía el código original.
- **Archivos guardados.** Las opciones y estadísticas se guardan en `user://options.dat` y las capturas del final en `user://Screens/`.

## Modo de prueba automática

El modo de prueba simula input, recorre los menús y juega los niveles:

```
godot --headless --path Jetpacks_Godot --fixed-fps 60 --quit-after 60000 -- -god_mode_jupitronic --autotest
```

Agregá `--shots=/ruta` para guardar capturas periódicas, lo que requiere ventana (sin `--headless`).
