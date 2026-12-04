var tcount = 100;
if(self.tentacle_L < tcount)
{
    self.tentacle_L += 1;
    var tmp = instance_create(x, y + (162 / 2) + (sprite_get_height(miniball_spr) / 2), enemy_obj);
    tmp.image_speed = 0.1;
    tmp.life = choose(10, 5);
    tmp.shootdestroyer = true;
    tmp.sw = -1;
    tmp.nodamage = true;
    tmp.iniX = tmp.x;
    tmp.iniY = tmp.y;
    tmp.endX = tmp.x;
    tmp.endY = y - (162 / 2) - (sprite_get_height(miniball_spr) / 2);
    tmp.linkX = argument0;
    tmp.linkY = argument1;
    tmp.shootdestroyer = false;
    tmp.style = "megashield";
    tmp.tspeed = 200 / room_speed;
    tmp.radius = (162 - 16) + (2 * (self.tentacle_L -1));
    tmp.sprite_index = miniball_spr;
    tmp.tentacley = sprite_get_height(miniball_spr) * self.tentacle_L;
    if(self.tentacle_L == tcount)
    {
        tmp.tentacleshoot = true;
    }
    if(self.tentacle_L == tcount)
    {
        self.bossOK = true;
        timeLock(false);
        with(enemy_obj) event_user(14);
    }
}
