if(self.firsthit and self.hit)
{
    self.damage = 0.3;
    if(argument0.style == "shield")
    {
        self.life -= 2;
        self.damage = 0;
    }
    self.firsthit = false;
    var e = instance_create(argument0.x, argument0.y, explosion_obj);
    e.sprite_index = explode5_spr;
    if(time == timeT)
    {
        e.image_speed = 0.5;
    }
    else
    {
        e.image_speed = 0.2;
    }
}
