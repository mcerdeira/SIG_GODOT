if(delayEnemy > 0)
{
    return 0;
}
var nuke_chance = 200 - (10 * level)

if(!GAMEEND)
{
    var f;
    switch(level)
    {
        case 1:
            if(irandom(nuke_chance) == 0)
            {
                f = choose(12, 12, 13);
            }
            else
            {
                f = choose(0, 1, 2);
            }
            break;
        case 2:
            if(irandom(nuke_chance) == 0)
            {
                f = 12;
            }
            else
            {
                f = choose(0, 0, 1, 1, 2, 2, 3, 4, 4, 11, 13)
            }
            break;
        case 3:
            if(irandom(nuke_chance) == 0)
            {
                f = 12;
            }
            else
            {
                f = choose(0, 0, 1, 1, 2, 2, 3, 4, 5, 5, 6, 6, 11, 13);
            }
            break;
        case 4:
            if(irandom(nuke_chance) == 0)
            {
                f = 12;
            }
            else
            {
                if(irandom(1) == 0)
                {
                    f = choose(6, 6, 7, 8, 8, 11, 13);
                }
                else
                {
                    f = choose(0, 0, 1, 1, 2, 2, 3, 4, 5, 5, 13);
                }
            }
            break;
        case 5:
            if(irandom(nuke_chance) == 0)
            {
                f = 12;
            }
            else
            {
                if(irandom(1) == 0)
                {
                    f = choose(3, 4, 5, 5, 6, 6, 7, 8, 8, 11, 11);
                }
                else
                {
                    f = choose(0, 0, 1, 1, 2, 2, 9, 9, 10, 10, 11, 13);
                }
            }
            break;
        case 6:
            f = -1;
            break;
    }
       
    var xx, yy;
    var tmp;
    var limit_enemy = 15;
    var display_height = disp_H - 130;
    
    if(level == 2)
    {
        limit_enemy = 35;
    }
    if(level >= 3)
    {
        limit_enemy = 45;
    }
    
    if(uniqueCount != 0 or uniqueMeta != 0 or uniqueWall != 0 or uniqueLaser !=0 or uniqueTurtle != 0  or instance_number(enemy_obj) > limit_enemy)
    {
        // When semi-boss is here, or many enemies, less chances for enemy spawning...
        if(uniqueCount != 0 or uniqueMeta != 0 or uniqueWall != 0 or uniqueTurtle != 0 or uniqueLaser !=0)
        {
            if(level > 3)
            {
                if(irandom(1) != 0)
                {
                    f = -1;
                }
            }
        }
        else
        {
            if(irandom(3) != 0)
            {
                f = -1;
            }
        }
    }
    
    switch(f)
    {
        case 0: // Seekers formation
            var inc = 0;
            xx = disp_W;
            yy = irandom_range(sprite_get_height(seeker_spr), display_height);
            for (i=0; i<5; i+=1)
            {
                tmp = instance_create(xx + inc, yy, enemy_obj);
                tmp.life = 3;
                tmp.style = "seeker";
                tmp.sprite_index = seeker_spr;
                tmp.image_speed = 0.2;
                inc += (sprite_get_width(seeker_spr) * 1.5);
            }
            break;
        case 1: // Dumb shooter formation
            var inc = 0;
            xx = disp_W;
            yy = irandom_range(sprite_get_height(dumb_spr), display_height);
            for (i=0; i<3; i+=1)
            {
                tmp = instance_create(xx + inc, yy, enemy_obj);
                tmp.life = 4;
                tmp.style = "dumb";
                tmp.sprite_index = dumb_spr;
                tmp.image_speed = 0.5;
                inc += (sprite_get_width(dumb_spr) * 3);
            }
            break;
        case 2: // Mover formation
            var inc = 0;
            var sw = 1;
            var some = irandom(6);
            xx = disp_W;
            yy = irandom_range(sprite_get_height(mover_spr), display_height);
            for (i=0; i<6; i+=1)
            {
                sw = sw * -1;
                tmp = instance_create(xx + inc, yy, enemy_obj);
                tmp.life = 1;
                tmp.sprite_index = mover_spr;
                tmp.image_speed = 0;
                tmp.sw = sw;
                tmp.style = "mover";
                tmp.drawnImageIndex = 0;
                if(some == i)
                {
                    tmp.jump = true;
                    tmp.drawnImageIndex = 1;
                }
                inc += (sprite_get_width(mover_spr) * 1.5);
            }
            break;
        case 3: // Armor
            if(uniqueCount == 0)
            {
                // Main object
                var follow;
                var sc = choose(1, 1.5, 2, 2.5) * 0.25;
                uniqueCount = 1;
                xx = disp_W;
                yy = disp_H / 2;
                tmp = instance_create(xx, yy, enemy_obj);
                follow = tmp;
                tmp.life = 40;
                tmp.style = "armor";
                tmp.sprite_index = armor_spr;
                tmp.image_xscale = sc;
                tmp.image_yscale = sc;
                tmp.bigexplode = true;
                tmp.image_speed = 0.2;
                // Shield
                tmp = instance_create(x, y + ((sprite_get_height(armor_spr) * sc) / 2) + ((sprite_get_height(shield_spr) * sc) / 2), enemy_obj);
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
                tmp.radius = (((sprite_get_height(armor_spr) * sc) / 2));
                tmp.sprite_index = shield_spr;
                tmp.image_speed = 0.3;
                
                tmp.image_xscale = sc;
                tmp.image_yscale = sc;
                tmp.tentacleshoot = true;
            }
            break;
        case 4: // Fly        
            xx = disp_W;
            yy = irandom_range(sprite_get_height(fly_spr), display_height);
            inc = 0;
            var d = 1;
            var s = irandom(1);
            if(s == 0)
            {
                for (i=0; i<3; i+=1)
                {
                    tmp = instance_create(xx + inc, yy, enemy_obj);
                    tmp.life = 5;
                    tmp.style = "fly";
                    tmp.sprite_index = fly_spr;
                    tmp.image_speed = 0.4;
                    inc += (sprite_get_width(fly_spr) * 1.5);
                }
            }
            else
            {
                for (i=0; i<3; i+=1)
                {
                    tmp = instance_create(xx + inc, yy + inc, enemy_obj);
                    tmp.life = 5;
                    tmp.style = "fly2";
                    tmp.dir = d;
                    tmp.sprite_index = fly2_spr;
                    tmp.image_speed = 0.4;
                    d *= -1;
                    inc += (sprite_get_width(fly2_spr) * 1.5);
                }
            }
            break;
        case 5: // Train
            var t = irandom(1);
            xx = disp_W;
            yy = irandom_range(sprite_get_height(train_spr), display_height);
            tmp = instance_create(xx, yy, enemy_obj);
            tmp.life = 7;
            tmp.sprite_index = train_spr;
            tmp.image_speed = 0.2;
            if(t == 0)
            {
                tmp.style = "train";
            }
            else
            {
                tmp.style = "train2";
            }
            break;
        case 6: // Meteor
            xx = disp_W;
            var e = irandom(6) + 1;
            var sc;
            inc = 0;
            for (i=0; i < e; i+=1)
            {
                yy = irandom(disp_H);
                tmp = instance_create(xx + inc, yy, enemy_obj);
                tmp.life = 1;
                tmp.nodamage = true;
                tmp.style = "meteor";
                tmp.sprite_index = meteor_spr;
                sc = choose(1, 1, 1, 1, 2, 1.5, 1.5);
                tmp.image_xscale = sc;
                tmp.image_yscale = sc;
                tmp.rotspeed = choose(100, 10, 50, 20, 40, 80) * choose(1, -1);
                inc += (sprite_get_width(meteor_spr) * 1.2);
            }
            break;
        case 7: // Wall
            if(uniqueWall == 0)
            {
                uniqueWall = 1;
                yy = sprite_get_height(wall_body_spr) / 2;
                xx = disp_W;
                tmp = instance_create(xx, yy, enemy_obj);
                tmp.life = 150;
                tmp.style = "wall";
                tmp.bigexplode = true;
                tmp.sprite_index = wall_head_spr;
                tmp.image_speed = 0.2;
            }
            break;   
        case 8: // Snaky       
            var de = choose(1, 0.5, 0.2, 0.3, 0.7);
            xx = choose(disp_W / 2, disp_W / 3, disp_W / 4); 
            yy = disp_H + (sprite_get_width(snaky_spr));
            var e = 15;
            tmp = instance_create(xx, yy, enemy_obj);
            tmp.life = 7;
            tmp.style = "snaky";
            tmp.sprite_index = snaky_spr;
            tmp.image_speed = 0.2;
            tmp.activedelay = de;
            break;
        case 9: // Big FAT
            xx = disp_W;
            yy = irandom_range(sprite_get_height(bigfat_spr), display_height);
            tmp = instance_create(xx, yy, enemy_obj);
            tmp.life = 90;
            tmp.style = "bigfat";
            tmp.sprite_index = bigfat_spr;
            tmp.image_speed = 0.5;
            tmp.bigexplode = true;
            break;
        case 10: // Meta Enemy
            xx = choose(disp_W / 2, (disp_W / 2) + (disp_W / 3));
            yy = disp_H + (sprite_get_width(meta_spr));
            if(uniqueMeta == 0)
            {
                uniqueMeta = 1;
                tmp = instance_create(xx, yy, enemy_obj);
                tmp.life = 100;
                tmp.style = "metaenemy";
                tmp.ymove = choose(disp_H / 2, disp_H / 3, disp_H / 4);
                tmp.sprite_index = meta_spr;
                tmp.bigexplode = true;
                tmp.nodamage = true;
            }
            break;
        case 11: // Lasers
            if(uniqueLaser == 0)
            {
                var height = choose(80, 100, 150, 160, 180, 200, 300);
                uniqueLaser = 1;
                xx = disp_W;
                yy = (display_height / 2) - height;
                tmp = instance_create(xx, yy, enemy_obj);
                tmp.life = 1;
                tmp.scale = height;
                tmp.style = "lasers";
                tmp.sprite_index = lasers_spr;
                tmp.image_speed = 0.5;
                tmp.bigexplode = true;
                tmp.nodamage = true;
                
                yy = (display_height / 2) + height;
                var tmp1 = instance_create(xx, yy, enemy_obj);
                tmp.child = tmp1;
                tmp1.child = noone;
                tmp1.life = 1;
                tmp1.style = "lasers";
                tmp1.sprite_index = lasers_spr;
                tmp1.image_angle = 180;
                tmp1.image_speed = 0.5;                     
                tmp1.bigexplode = true;
                tmp1.nodamage = true;           
                break;
            }
        case 12: // Flying nuke
            self.timeout = (self.timeoutT + 0.3); // Have a little higher increment in the next enemy spawn
            var inc = 0;
            var c = choose(1, 1, 1, 2, 2, 2, 3);
            xx = disp_W;
            yy = irandom_range(sprite_get_height(flying_nuke_spr), display_height);
            for (i=0; i<c; i+=1)
            {
                tmp = instance_create(xx, yy + inc, enemy_obj);
                tmp.life = 30;
                tmp.style = "flying_nuke";
                tmp.sprite_index = flying_nuke_spr;
                tmp.image_speed = 0.1;
                inc += (sprite_get_width(flying_nuke_spr) * 3);
            }
            break;
        case 13: // Turtle
            if(uniqueTurtle == 0)
            {
                uniqueTurtle = 1;
                xx = disp_W;
                yy = display_height - (sprite_get_height(turtle_spr) / 2);
                var cannon = instance_create(xx, yy, enemy_obj);
                cannon.style = "turtle_cannon";
                cannon.life = 1;
                cannon.nodamage = true;
                cannon.sprite_index = turtle_cannon;
                
                tmp = instance_create(xx, yy, enemy_obj);
                cannon.parent = tmp;
                tmp.dir = 1;
                tmp.child = cannon;
                tmp.life = 100 + (10 * LEVELUP);
                tmp.style = "turtle";
                tmp.sprite_index = turtle_spr;
                tmp.image_speed = 0.1;
            }
            break;
    }
}
