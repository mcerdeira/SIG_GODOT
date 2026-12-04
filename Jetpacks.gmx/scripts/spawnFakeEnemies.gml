if(!GAMEEND)
{
    var f;
    switch(level)
    {
        case 1:
            f = 1;
            break;
        case 2:
            f = (choose(1, 2));
            break;
        case 3:
            f = choose(0, 0, 1, 1, 2, 2, 3, 4, 5, 5, 11, 6, 6);
            break;
        case 4:
            if(irandom(1) == 0)
            {
                f = choose(0, 0, 1, 1, 2, 2, 3, 4);
            }
            else
            {
                f = choose(4, 5, 5, 6, 6, 7, 8, 8, 11, 11);
            }
            break;
        case 5:
            if(irandom(1) == 0)
            {
                f = choose(3, 4, 5, 5, 6, 6, 7, 8, 8, 11, 11);
            }
            else
            {
                f = choose(0, 0, 1, 1, 2, 2, 9, 9, 10, 10);
            }
            break;
        case 6:
            f = -1;
            break;
    }
    var xx, yy;
    var tmp;
    
    var inc = 0;
    var sc = choose(5, 7);
    var kant = 0;
    xx = 0;
    yy = irandom(disp_H);
    if(f == 1)
    {
        kant = choose(4, 5, 6, 7);
    }
    else
    {
        kant = choose(2, 3, 4);
    }
    
    for (i=0; i<kant; i+=1)
    {
        tmp = instance_create(xx + inc, yy, fake_enemy);
        
        switch(f)
        {
            case 1:
                tmp.sprite_index = dumb_spr;
                break;
            case 2:
                tmp.sprite_index = fly_spr;
                break;
            case 3:
                tmp.sprite_index = fly2_spr;
                break;
            case 4:
                tmp.sprite_index = seeker_spr;
                break;
            case 5:
                tmp.sprite_index = armor_spr;
                break;
            case 11:
                tmp.sprite_index = meteor_spr;
                break;
            default:
                tmp.sprite_index = choose(dumb_spr, fly_spr, fly2_spr, seeker_spr);
                break;
        }
        
        tmp.xspeed = 1900;
        tmp.dir = 1;
        tmp.depth = -9989;
        tmp.dark = true;
        tmp.image_speed = 0.5;
        if(tmp.sprite_index == armor_spr)
        {
            sc = 0.25;
        }
        tmp.image_xscale = -sc;
        tmp.image_yscale = sc;
        inc -= (sprite_get_width(dumb_spr) * 25);
    }
}
