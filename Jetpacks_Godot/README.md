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

La versión de `Jetpacks.gmx` portada es la build de arcade: su room `Init` pone `ARGENTRON = true`. Con esa opción el juego no muestra el menú del título ni la pantalla de opciones, y usa estos controles de teclado (los del gabinete):

| Acción | Jugador 1 | Jugador 2 |
|---|---|---|
| Moverse | W A S D | Flechas |
| Disparar | F | I |
| Time distort | G | O |
| Confirmar | 1, F, G, H, C, V o B | 2, I, O, P, J, K o L |

Si se quiere la versión hogareña (menú, opciones, teclado con flechas/Z/X y gamepads), hay que poner `ARGENTRON = false;` en el código de creación de la room `Init` del proyecto GML y regenerar (ver más abajo).

**Parámetros.** Los parámetros originales siguen funcionando: `-god_mode_jupitronic` (modo dios), `-kiddy_mode` y `-ABACABB` (variantes del personaje 25). Por ejemplo:

```
godot --path Jetpacks_Godot -- -god_mode_jupitronic
```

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
- **Contenido sin portar.** No se portó lo que el juego no alcanza nunca: la selección multijugador `PlayerSelectMP` y los objetos de prueba `obj_controller`, `brush`, `object28`, `object30`, `init_obj` y `signature`.
- **Joysticks (sólo con `ARGENTRON = false`).** Los joysticks DirectInput de GM no existen en Godot. Cualquier mando se trata como gamepad XInput, que es la otra rama que ya tenía el código original.
- **Archivos guardados.** Las opciones y estadísticas se guardan en `user://options.dat` y las capturas del final en `user://Screens/`.

## Modo de prueba automática

El modo de prueba simula input, recorre los menús y juega los niveles:

```
godot --headless --path Jetpacks_Godot --fixed-fps 60 --quit-after 60000 -- -god_mode_jupitronic --autotest
```

Agregá `--shots=/ruta` para guardar capturas periódicas, lo que requiere ventana (sin `--headless`).
