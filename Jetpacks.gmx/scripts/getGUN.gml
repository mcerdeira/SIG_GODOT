/* 
argument0: player instance
argument1: gun string
*/

var inst = argument0;
var item = argument1;

if(inst.shielded > 0)
{   
    // If the player is shielded, we save the gun for later
    inst.prev_gun = item;
    self.active = false;
    return 0;
}

if(inst.gun == "jedi")
{
    var p;
    for (i = 0; i < instance_number(jedi); i += 1)
    {
        p = instance_find(jedi, i);
        if(inst.name == p.parent)
        {
            inst.sword = noone;
            with(p) instance_destroy();
        }
    }
}
if(item == "jedi")
{
    // Force the release before changing the gun
    inst.shootspark = false;
    inst.shootspark_C = 0
    with(inst) event_user(12);
}
inst.permashoot = 0;
inst.gun = item;
inst.jedishoot = false;
inst.jedirelease = false;
inst.shootdelay = 0;
