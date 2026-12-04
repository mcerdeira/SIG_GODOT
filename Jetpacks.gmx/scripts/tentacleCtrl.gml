var tcount = 14
var R;
var S = 20;
if(self.tentacle_L < tcount)
{
    self.tentacle_L += 1;
    var tmp = instance_create(x, y + (sprite_get_height(boss1_spr) / 2) + (sprite_get_height(tentacle_spr) / 2), enemy_obj);
    tmp.visible = false;
    tmp.nodamage = true;
    tmp.shootdestroyer = true;
    tmp.life = 1;
    tmp.iniY = -1;
    tmp.dir = -1;
    tmp.endY = -1;
    tmp.linkX = argument0;
    tmp.linkY = argument1;
    tmp.shootdestroyer = true;
    tmp.tentstyle = "L";
    tmp.style = "tentacle";
    tmp.tspeed = S;
    R = ((sprite_get_height(boss1_spr) / 2)) + (10 * (self.tentacle_L -1));
    tmp.radius = R;
    tmp.sprite_index = tentacle_spr;
    if(self.tentacle_L == tcount)
    {
        tmp.tentacleshoot = true;
    }
}
if(self.tentacle_R < tcount)
{
    self.tentacle_R += 1;
    var tmp = instance_create(x, y - (sprite_get_height(boss1_spr) / 2) - (sprite_get_height(tentacle_spr) / 2), enemy_obj);
    tmp.visible = false;
    tmp.nodamage = true;
    tmp.shootdestroyer = true;
    tmp.life = 1;
    tmp.iniY = -1;
    tmp.dir = 1;
    tmp.endY = -1;
    tmp.linkX = argument0;
    tmp.linkY = argument1;
    tmp.shootdestroyer = true;
    tmp.tentstyle = "R";
    tmp.style = "tentacle";
    tmp.tspeed = S;
    tmp.radius = R;
    tmp.sprite_index = tentacle_spr;
    if(self.tentacle_R == tcount)
    {
        tmp.tentacleshoot = true;
    }
}

if(self.tentacle_L == tcount and self.tentacle_R == tcount)
{
    self.bossOK = true;
}
