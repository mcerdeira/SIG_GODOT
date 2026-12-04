var itm = -1;
var text = "";
var gun = "";
if(self.pos == 0)
{
    itm = self.item1;
}
else
{
    itm = self.item2;
}

switch(itm)
{
    case 0:  // +1 contenedor de vida
        maxLifes += 1;
        if(maxLifes > TOTAL_maxLifes)
        {
            maxLifes = TOTAL_maxLifes;
        }
        break;
    case 1:  // +1 segundo de cámara lenta (UNIQUE)
        TIME_DISTORT_MAX += 1;
        PU_TIME = true;
        break;
    case 2:  // refill de vidas
        life = maxLifes;
        break;
    case 3:  // daño x 2 (UNIQUE)
        DAMAGE_MULT += 0.7;
        PU_DAMAGE = true;
        break;
    case 4:  // +1 velocidad refill de cámara lenta (UNIQUE)
        SLOW_SPEED += 0.7;
        PU_REF_SPEED = true;
        break;
    case 5:  // shield robot duración x 2 (UNIQUE)
        shielded_TIME += 6;
        PU_SHI_LAST = true;
        break;
    case 11: // Autoheal (UNIQUE)
        PU_AUTOHEAL = true;
        break;
    case 12: // Desperate (UNIQUE)
        PU_DESPERATE = true;
        break;
    case 13: // Focus (UNIQUE)
        PU_FOCUS = true;
        break;
    case 14: // Clover
        PU_CLOVER = true;
        break;
    case 15: // Berserk (UNIQUE)
        PU_BERSERK = true;
        break;
    case 16: // Revege (UNIQUE) *
        PU_REVENGE = true;
        break;
}
