var f = irandom(1);
var xx, yy;
var tmp;

var inc = 0;
var sc = choose(5, 7);
xx = disp_W;
yy = irandom(disp_H);

tmp = instance_create(xx, yy, fake_enemy);
if(level == 1)
{
    tmp.sprite_index = cloud_spr;
}
else
{
    if(f == 0)
    {
        tmp.sprite_index = planet_spr;
    }
    else if(f == 1)
    {
        tmp.sprite_index = hole_spr;
    }
}

tmp.xspeed = 1900;
tmp.dir = -1;
tmp.depth = -9989;
tmp.image_speed = 0.5;
tmp.image_xscale = sc;
tmp.image_yscale = sc;
