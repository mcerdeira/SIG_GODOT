if(players == 2)
{
    var i, p, c;
    var p1, p2;
    c = 0;
    for (i = 0; i < instance_number(player); i += 1)
    {
        p = instance_find(player, i);
        if(p.name == "p1")
        {
            p1 = p;
        }
        else
        {
            p2 = p;
        }
        if(p.shielded > 0)
        {
            c += 1;
        }
    }
    if(c == 2)
    {
        // Both players got shields!!!
        with(p1) move_towards_point(p2.x, p2.y, 2);
        with(p2) move_towards_point(p1.x, p1.y, 2);
    }  
}
