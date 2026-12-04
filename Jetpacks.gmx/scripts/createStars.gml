for (i=0; i<argument0; i+=1)
{
    var s = instance_create(irandom(disp_W / 2), irandom(disp_H), star);
    if(argument1 == -1)
    {
        s.mspeed = choose(30, 40, 50);
    }
    else
    {
        s.mspeed = argument1;
    }
    s.depth = depth - 1;
}
