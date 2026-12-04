if(!GAMEEND)
{
    var f;
    f_level = argument0;
    
    if(f_level == -1)
    {
        f_level = irandom(4) + 1;
    }
    switch(f_level)
    {
        case 1:
            f = 1;
            break;
        case 2:
            f = (choose(1, 2));
            break;
        case 3:
            f = choose(0, 0, 1, 1, 2, 2, 3, 4, 5, 5, 6, 6);
            break;
        case 4:
            if(irandom(1) == 0)
            {
                f = choose(0, 0, 1, 1, 2, 2, 3, 4, 5, 5);
            }
            else
            {
                f = choose(6, 6, 7, 8, 8, 11, 11);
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
    var yinc = 0;
    var sc;
    var kant = 0;
    xx = disp_W;
    kant = choose(4, 5, 6, 7) * level;
    
    for (i=0; i<kant; i+=1)
    {
        sc = choose(0.5, 0.6, 0.7, 0.8, 0.3);
        yy = random_range(disp_H - 100, 100);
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
                tmp.sprite_index = choose(dumb_spr, fly_spr, fly2_spr, seeker_spr, armor_spr);
                break;
        }
        tmp.background = true;
        tmp.xspeed = choose(3, 2, 2, 1);
        tmp.dir = -1;
        tmp.depth = 9999;
        tmp.image_speed = 0.2;
        tmp.image_xscale = sc;
        tmp.image_yscale = sc;
        tmp.image_alpha = 0.7;
        tmp.c_color = c_black;
        inc += ((sprite_get_width(dumb_spr) * sc) + 50);
    }
}
