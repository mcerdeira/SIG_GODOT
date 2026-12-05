# Bugs pendientes

## 1. Flying nuke: demasiadas explosiones, caída fuerte de frames — CORREGIDO (falta probar)

**Corrección aplicada.**
- `tools/transpile.py`: `var` ahora vale para todo el script o evento. Sólo cambió el código de `doMExplosion`, `doMExplosion_MEGA`, `doAExplosion`, `doAExplosionN` y `doAExplosionN_MISSILE`.
- En `doMExplosion` y `doMExplosion_MEGA`, `e += 1` ahora usa el id numérico de la instancia (`G.inst_num`, en `scripts/g.gd`), como GM. El for externo termina después de la primera vuelta: 80 explosiones en el nuke y 10 en `doMExplosion`.
- Para probar: matar un flying nuke y ver que aparezcan unas 80 explosiones y que no caigan los FPS.

**Síntoma.** Cuando explota un enemigo `flying_nuke` aparecen muchísimas más explosiones de las esperables y los FPS caen mucho.

**Dónde está.** `enemy_obj` → `explodeAndDie()` → `doMExplosion_MEGA()` (`Jetpacks.gmx/scripts/doMExplosion_MEGA.gml`, transpilado en `scripts/s.gd`).

```gml
for (e=0; e<disp_H / 20; e+=1)          // bucle externo con "e"
{
    for (i=0; i<80; i+=1)
    {
        ...
        var e = instance_create(xx, yy, explosion);   // "e" se redeclara como local y recibe el id de la instancia
        ...
    }
}
```

**Causa probable.** Es un problema de cómo el transpilador decide el alcance de `var`.
- En el port, una variable cuenta como local sólo desde su declaración `var` en adelante, en el orden del texto. Por eso la `e` del `for` externo queda como variable de instancia (`me.e`), separada de la `l_e` local. El bucle externo corre completo: 768 / 20 = 38,4, o sea 39 vueltas × 80 = **3120 explosiones**.
- En GM:S 1.4, `var` probablemente vale para todo el script. Si es así, hay una sola `e`: después de la primera vuelta interna vale el id de la última instancia (≥ 100000), `e < 38.4` da falso y el bucle externo corre **una sola vez**. Eso da **80 explosiones**: "muchas", pero no exagerado. Coincide con lo que se ve en el original.
- `doMExplosion.gml` tiene el mismo patrón y lo confirma: suma `yad += 100` por explosión. Con 39 × 10 vueltas las explosiones llegarían a y ≈ 39000, fuera de pantalla. Con una sola vuelta llegan a y ≈ 1000, que es lo que tiene sentido.

**Por qué cuesta tanto.** Cada una de las 3120 explosiones:
- tiene `expansive = true` y `playerhurt = true`, así que en cada step hace `instance_place` contra `enemy_obj` y contra `player` (colisión OBB en GDScript);
- vive varios frames (`DELAY` va de 0 a 7,9, y después la animación de 13 frames);
- en 1 de cada 3, lanza `explosion2_snd`. Son unos 1000 sonidos el mismo frame, que el emulador de audio limita a 48 voces.

**Qué había que arreglar** (puntos 1 y 2 aplicados; 3 y 4 pendientes).
1. Confirmar la regla de alcance de `var` en GM:S 1.4: si una variable usada antes de su `var` dentro del mismo script es la misma local. Si es así, en `tools/transpile.py` (alrededor del comentario "en GML una variable es local sólo a partir de su declaración var (orden textual)") cambiar a alcance de script completo: cualquier `var x` en el script hace que **todo** uso de `x` en ese script sea local. Después regenerar.
2. Scripts afectados por esa regla (detectados en el código generado): `doMExplosion`, `doMExplosion_MEGA` (variable `e`), y `doAExplosion`, `doAExplosionN`, `doAExplosionN_MISSILE` (variable `i`). Revisarlos después del cambio.
3. Volver a probar: matar un flying nuke y contar las instancias de `explosion` (el autotest imprime `[cnt]` cada 1800 frames). Debería dar unas 80, y los FPS no deberían caer.
4. Aparte: `instance_place` por explosión es caro aunque sean 80. Si sigue pesando, optimizar la colisión en `gm_inst.gd`, por ejemplo con un rechazo previo por AABB antes del SAT.

## 2. Para verificar del 03/12/2026

- **Láser rojo y amarillo (`deathray`, `superdeathray`, `superdeathray2`).** `bm_max` ahora se emula con blend premultiplicado: `dst' = src·a + dst·(1 − max(src.rgb))`, en `scripts/g.gd`. Antes era aditivo. Falta verlo en pantalla para confirmar que ya no se nota la suma entre el círculo y el rectángulo.
- **Performance general.** Las instancias destruidas no se sacaban de `runner.instances` y se acumulaban por miles. Ya está corregido: se compacta la lista una vez por frame. Falta confirmarlo en una partida larga con ventana.
- **Cursor del mouse.** Se oculta como en el original (`option_showcursor = False`).
- **`ARGENTRON`.** El proyecto lo trae en `true` (build de arcade). Si se cambia a mano en `scripts/s.gd`, se pierde al regenerar: hay que cambiarlo en la room `Init` del GML.

## 3. Machinegun: big frame drop when firing (super shot) — FIXED (04/12/2026)

**Symptom.** With the machinegun (yellow pellets in a fan), the frame rate dropped a lot.

**Cause.** When you release the charged shot, the machinegun fires 3 `machine` bullets per frame for 1.5 s (`permashoot`), about 140 alive at once. Each one runs 9 `instance_place` calls per frame. In the runtime, each `instance_place`:
- copied the candidate list;
- recomputed the bullet's box (dictionary lookups plus trig) once per enemy it compared against;
- recomputed the box of every enemy, once for every bullet.

The GML is the same as the original. The problem was the port's collision cost.

**Fix** (`gm_inst.gd`, `g.gd`, `runner.gd`). The collision result is identical, so the online lockstep is unaffected:
- `instance_place` computes its own box once and doesn't copy the list;
- per-instance cache of the box and the sprite data;
- `bbox` without trig when the angle is 0;
- `insts_of` without creating empty arrays.

Drawing:
- texture cache per sprite;
- material, draw order and visibility are only sent to the `RenderingServer` when they change.

Measured with a fixed seed: the machinegun bullets went from 3.7 to 1.2 ms per frame (tapping) and from 1.9 to 1.0 ms (super shot).
