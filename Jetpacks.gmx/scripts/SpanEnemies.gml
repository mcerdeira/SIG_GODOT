var f = choose(0, 0, 1, 1, 2, 2, 3, 4);
var xx, yy;
var tmp;

switch(f)
{
    case 0: // Seekers formation
        var inc = 0;
        xx = disp_W;
        yy = irandom(disp_H);
        for (i=0; i<5; i+=1)
        {
            tmp = instance_create(xx + inc, yy, enemy_obj);
            tmp.life = 3;
            tmp.style = "seeker";
            inc += (sprite_get_width(lolo) * 1.5);
        }
        break;
    case 1: // Dumb shooter formation
        var inc = 0;
        xx = disp_W;
        yy = irandom(disp_H);
        for (i=0; i<3; i+=1)
        {
            tmp = instance_create(xx + inc, yy, enemy_obj);
            tmp.life = 4;
            tmp.style = "dumb";
            inc += (sprite_get_width(lolo) * 3);
        }
        break;
    case 2: // Mover formation
        var inc = 0;
        var sw = 1;
        xx = disp_W;
        yy = irandom(disp_H);
        for (i=0; i<6; i+=1)
        {
            sw = sw * -1;
            tmp = instance_create(xx + inc, yy, enemy_obj);
            tmp.life = 1;
            tmp.sw = sw;
            tmp.style = "mover";
            inc += (sprite_get_width(lolo) * 1.5);
        }
        break;
    case 3: // Armor
        if(uniqueCount == 0)
        {
            // Main object
            var follow;
            uniqueCount = 1;
            xx = disp_W;
            yy = disp_H / 2;
            tmp = instance_create(xx, yy, enemy_obj);
            follow = tmp;
            tmp.life = 40;
            tmp.style = "armor";
            tmp.sprite_index = armor_spr;
            tmp.bigexplode = true;
            // Shield
            tmp = instance_create(x, y + (sprite_get_height(armor_spr) / 2) + (sprite_get_height(shield_spr) / 2), enemy_obj);
            tmp.visible = false;
            tmp.nodamage = true;
            tmp.shootdestroyer = true;
            tmp.life = 1;
            tmp.iniY = -1;
            tmp.dir = -1;
            tmp.endY = -1;
            tmp.follow = follow;
            tmp.shootdestroyer = true;
            tmp.tentstyle = "R";
            tmp.style = "shield";
            tmp.tspeed = 40;
            tmp.radius = ((sprite_get_height(armor_spr) / 2));
            tmp.sprite_index = shield_spr;
            tmp.tentacleshoot = true;
        }
        break;
    case 4: // Column
        if(irandom(1) == 0)
        {
            var inc = 0;
            xx = disp_W;
            yy = 0;
            for (i=0; i<10; i+=1)
            {
                tmp = instance_create(xx, yy + inc, enemy_obj);
                tmp.life = 4;
                tmp.style = "column";
                inc += (sprite_get_height(lolo) * 3);
            }
        }
        break;
}
