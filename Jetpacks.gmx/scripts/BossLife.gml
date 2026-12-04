var blife = instance_create(Rdisp_W / 2, -sprite_get_height(boss_empty_bar), boss_life);
blife.parent = argument0;
blife.total = argument1;
if(GODMODE)
{
    argument0.life = 20;
    blife.total = 20;
}
