var e_count = argument0;

for (i=0; i<e_count; i+=1)
{
    var dist, dir;
    if(self.style == "bulletminiboss1" or self.style == "megashield" or self.style == "ship")
    {
        dist = irandom(200 / 2);
        dir = irandom(359 / 2);
    }
    else
    {
        dist = irandom(200 / 2) / 2;
        dir = irandom(359 / 2) / 2;
    }
    var xx = min(max(lengthdir_x(dist,dir) + x,0), disp_W);
    var yy = min(max(lengthdir_y(dist,dir) + y,0), disp_H);
    var e = instance_create(xx, yy, explosion);      
    e.DELAY = i / 10;
    if(self.style == "boss5")
    {
        e.depth = (depth - 10);
    }
    if(self.style == "bulletminiboss1" or self.style == "megashield" or self.style = "ship")
    {
        e.image_xscale = e.image_xscale / 2;
        e.image_yscale = e.image_yscale / 2;
    }
    e.expansive = self.expansive;
    e.playerhurt = self.playerhurt;
    
    if(self.style == "ship" or self.style == "die_ship")
    {
        e.depth = self.depth - 10;
    }
    var b = instance_create(xx, yy, enemybullet);
    b.style = "turtle_missile";
    b._speed = choose(120 * 3, 100 * 3, 150 * 3, 200 * 3);
    b.sprite_index = turtlemissile_spr;
}

if(self.style == "bulletminiboss1" or self.style == "megashield" or self.style = "ship")
{
    audio_play_sound(explosion2_snd, 1, false);
}
else
{
    audio_play_sound(explosion1_snd, 1, false);
}

if(self.style == "train" or self.style == "train2" or self.style == "snaky")
{
    var i;
    var p;
    for (i = 0; i < instance_number(trail_obj); i += 1)
    {
        p = instance_find(trail_obj, i);
        if(p.parent == self.id)
        {
            with(p) event_user(0);
        }
    }
}
