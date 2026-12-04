var tmp, xx, yy;
with(enemy_obj) event_user(10);
switch(level)
{
    case 1: // Octopus
        map[1] = 2;
        map[2] = 1;
        xx = disp_W;
        yy = disp_H / 2;
        tmp = instance_create(xx, yy, enemy_obj);
        tmp.life = (200 * 2) * LEVELUP;
        tmp.sw = -1;
        tmp.style = "boss1";
        tmp.sprite_index = boss1_spr;
        tmp.image_speed = 0;
        tmp.nodamage = true;
        tmp.bigexplode = true;
        tmp.boss = true;
        BossLife(tmp, tmp.life);
        break;
    case 2: // Bear
        map[3] = 2;
        map[4] = 1;
        xx = disp_W;
        yy = disp_H / 2;
        tmp = instance_create(xx, yy, enemy_obj);
        tmp.life = (435 * 2) * LEVELUP;
        tmp.sw = -1;
        tmp.style = "boss3";
        tmp.image_speed = 0.4;
        tmp.sprite_index = boss3_spr;
        tmp.nodamage = true;
        tmp.bigexplode = true;
        tmp.boss = true;
        BossLife(tmp, tmp.life);
        break;
    case 3: // Snake
        map[5] = 2;
        map[6] = 1;
        xx = disp_W + sprite_get_width(snake_head_spr);
        yy = disp_H / 2;
        if(instance_number(obj_rtype_outslay_head1) == 0)
        {
            instance_create(xx, yy, obj_rtype_outslay_head1);     
        }
        // BossLife is called inside obj_rtype
        break;
    case 4: // Bird
        map[7] = 2;
        map[8] = 1;
        // Main obj
        xx = disp_W;
        yy = disp_H / 2;
        tmp = instance_create(xx, yy, enemy_obj);
        tmp.life = 1;
        tmp.sw = -1;
        tmp.style = "boss4";
        tmp.sprite_index = boss4_spr;
        tmp.image_speed = 0.1;
        tmp.nodamage = true;
        tmp.bigexplode = true;
        tmp.boss = true;
        tmp.arrow_fall = true;
        // Sword
        var s = instance_create(xx, yy, boss4_sword);
        s.link = tmp;
        // Hit zone
        var h = instance_create(xx, yy, enemy_obj);
        tmp.link = h; // Reference to child
        tmp.sword = s; // Reference to sword
        h.sprite_index = boss4hit_spr;
        h.image_speed = 0;
        h.depth = (tmp.depth * -1) - 1;
        h.link = tmp;
        h.life = (310 * 2) * LEVELUP;
        h.style = "bosshit4";
        h.nodamage = true;
        h.bigexplode = true;
        h.boss = true;     
        BossLife(h, h.life);
        break;
    case 5: // Giant face
        // The actual boss
        map[9] = 2;
        map[10] = 1;        
        xx = disp_W;
        yy = disp_H / 2;
        tmp = instance_create(xx, yy, enemy_obj);
        tmp.life = (2000 * 2) * LEVELUP;
        tmp.sw = -1;
        tmp.standby = true;
        tmp.style = "boss5";
        tmp.sprite_index = boss5_spr;
        tmp.image_speed = 0.2;
        tmp.nodamage = true;
        tmp.bigexplode = true;
        tmp.boss = true;
        BossLife(tmp, tmp.life);
        
        // Dialog object
        var di = instance_create(0, 0, dialog_cin);
        di.image_speed = 0.1;
        di.sprite_index = dialog_cin_2_spr;
        di.link = tmp;
        di.link_name = tmp.style;
        di.text[0] = "Ok...";
        di.text[1] = "You defeated me once, but...";
        di.text[2] = "This wont happen again!!!"
        di.text[3] = "Now is time for S.I.G. to...";
        di.text[4] = "DISAPPEAR!!!!!!!!!!!!";
        di.text[5] = "HA HA HA HA HA!!!";
        di.interval = 3.5;
        break;
}

timeLock(true);
resetTimeDistort();
createBallon();
