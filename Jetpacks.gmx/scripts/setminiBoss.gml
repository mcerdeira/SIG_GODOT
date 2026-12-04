var tmp;
var xx;
var yy;
var li = LEVELUP;
with(enemy_obj) event_user(10);
switch(level)
{
    case 1: // Lil face
        map[1] = 1;
        xx = disp_W;
        yy = disp_H / 2;
        tmp = instance_create(xx, yy, enemy_obj);
        tmp.life = (130 * 2) * LEVELUP;
        tmp.sw = -1;
        tmp.style = "miniboss1";
        tmp.sprite_index = miniboss1_spr;
        tmp.image_speed = 0.1;
        tmp.nodamage = true;
        tmp.bigexplode = true;
        tmp.boss = true;       
        BossLife(tmp, tmp.life);
        break;        
    case 2: // Pool face    
        map[3] = 1;
        xx = disp_W;
        yy = disp_H / 2;
        tmp = instance_create(xx, yy, enemy_obj);
        tmp.life = (100 * 2) * LEVELUP;
        tmp.sw = -1;
        tmp.style = "miniboss2";
        tmp.sprite_index = miniboss2_spr;
        tmp.image_speed = 0;
        tmp.nodamage = true;
        tmp.bigexplode = true;
        tmp.boss = true;
        BossLife(tmp, tmp.life);
        
        // Dialog object
        var di = instance_create(0, 0, dialog_cin);
        di.image_speed = 0.1;
        di.sprite_index = dialog_ball_spr;
        di.link = tmp;
        di.link_name = tmp.style;
        di.text[0] = "Hmmm...";
        di.text[1] = "Seems like you're doing pretty well, S.I.G.";
        di.text[2] = "But now...";
        di.text[3] = "I'm going to stop you...";
        di.text[4] = "With my awesome Uber-Shields!!!!!";
        di.text[5] = "HA HA HA!!!";
        if(players == 1)
        {
            di.text[6] = "DIE SUCKER!!!";
        }
        else
        {
            di.text[6] = "DIE SUCKERS!!!";
        }
        di.interval = 3.5;
        break;
    case 3: // Tit
        map[5] = 1;
        xx = disp_W;
        yy = disp_H / 2;
        tmp = instance_create(xx, yy, enemy_obj);
        tmp.life = 100;
        tmp.sw = -1;
        tmp.style = "miniboss3";
        tmp.sprite_index = miniboss3_spr;
        tmp.image_speed = 0.1;
        tmp.nodamage = true;
        tmp.forcedamage = false;
        tmp.bigexplode = true;
        tmp.boss = true;
        BossLife(tmp, tmp.life);
        
        break;
    case 4: // Heart
        map[7] = 1;
        xx = disp_W;
        yy = disp_H / 2;
        tmp = instance_create(xx, yy, faker_obj);
        tmp.sprite_index = miniboss4_spr;
        tmp.image_speed = 0;
        tmp.replace = "heart";
        tmp.anim_speed = 0.1;
        // BossLife is called inside faker_obj
        break;
    case 5: // Gang member
        map[9] = 1;
        xx = disp_W;
        yy = disp_H / 2;
        tmp = instance_create(xx, yy, enemy_obj);
        tmp.life = (800 * 2) * LEVELUP;
        tmp.sw = -1;
        tmp.style = "miniboss5";
        tmp.standby = true;
        tmp.sprite_index = miniboss5_spr;
        tmp.image_speed = 0.1;
        tmp.nodamage = true;
        tmp.bigexplode = true;
        tmp.boss = true;
        BossLife(tmp, tmp.life);
        
        // Dialog object
        var di = instance_create(0, 0, dialog_cin);
        di.image_speed = 0.1;
        di.sprite_index = dialog_cin_spr;
        di.link = tmp;
        di.link_name = tmp.style;
        di.text[0] = "Well...";
        di.text[1] = "It's been a long time since we were together in the gang.";
        di.text[2] = "I'm impressed, I must say."
        di.text[3] = "I didn't think you could get this far.";
        di.text[4] = "But everything has an end.";
        if(players == 1)
        {
            di.text[5] = "and now, my friend...";
        }
        else
        {
            di.text[5] = "and now, my friends...";
        }
        di.text[6] = "YOU MUST DIE!!!";
        di.interval = 3.5;
        break;
}
timeLock(true);
resetTimeDistort();
createBallon();
