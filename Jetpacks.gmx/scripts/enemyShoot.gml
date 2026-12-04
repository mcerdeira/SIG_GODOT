switch(self.style)
{
    case "boss5":
        if(self.special_attack or self.bombcount < 3)
        {
            if(self.special2)
            {
                var b = instance_create(x, y - (sprite_height / 2), enemybullet);
                b.sprite_index = boss5_cannon2_spr;
                b.style = "bullet2boss5";
                b.image_speed = 0.2;
                b.dir = "up";
                
                b = instance_create(x, y + (sprite_height / 2), enemybullet);
                b.sprite_index = boss5_cannon2_spr;
                b.style = "bullet2boss5";
                b.image_speed = 0.2;
                b.dir = "down";
                                                               
                if(self.timer <= 5 and self.timer > 3)
                {                
                    b = instance_create(self.rad_x1, disp_H, enemybullet);
                    b.sprite_index = boss5_cannon2_spr;
                    b.style = "bullet2boss5";
                    b.image_speed = 0.2;
                    b.dir = "up";
                    if(!self.audio1)
                    {
                        self.audio1 = true;
                        var snd = audio_play_sound(boss5_shoot_snd, 1, false);
                        if(time != timeT)
                        {
                            audio_sound_pitch(snd, 0.4);
                        }
                    }
                }                
                if(self.timer <= 3)
                {
                    b = instance_create(self.rad_x2, 0, enemybullet);
                    b.sprite_index = boss5_cannon2_spr;
                    b.style = "bullet2boss5";
                    b.image_speed = 0.2;
                    b.dir = "down";
                    if(!self.audio2)
                    {
                        self.audio2 = true;
                        var snd = audio_play_sound(boss5_shoot_snd, 1, false);
                        if(time != timeT)
                        {
                            audio_sound_pitch(snd, 0.4);
                        }
                    }
                }                
            }
            else
            {
                // Slow balls (airsuck or trap)
                if(!self.special_attack or self.boss5_timer <= 0)
                {
                    var b = instance_create(x - 134, y - (-83), enemy_obj);
                    b.style = "bulletboss5";
                    b.fakebullet = true;
                    b.life = 1;
                    b.sprite_index = boss5_bombullet_spr;
                    b.image_xscale = 3;
                    b.image_yscale = 3;
                    b.image_speed = 0.1;
                    b.depth = depth - 1;
                }
                
                if(self.special_attack)
                {
                    if(!audio_is_playing(boss5_wind_snd))
                    {
                        var snd = audio_play_sound(boss5_wind_snd, 1, false);
                        if(time != timeT)
                        {
                            audio_sound_pitch(snd, 0.4);
                        }     
                    }
                    createStars(10, -1);
                }
            }
        }
        else
        {
            // Rays from different points
            switch(self.point)
            {
                case 1: // Eyes
                    var b = instance_create(x - 195, y - 19, enemybullet);
                    b.sprite_index = boss5_cannon_spr;
                    b.style = "bulletboss5";
                    b.image_speed = 0.2;
                    b.image_xscale = 2;
                    b.image_yscale = 2;
                    b.y_amount = 4.5;
                    b.move_y = -1;
                    b.depth = depth - 1;
                    
                    b = instance_create(x - 44, y - 19, enemybullet);
                    b.sprite_index = boss5_cannon_spr;
                    b.style = "bulletboss5";
                    b.image_speed = 0.2;
                    b.image_xscale = 2;
                    b.image_yscale = 2;
                    b.y_amount = 4.5;
                    b.move_y = 1;
                    b.depth = depth - 1;
                    
                    break;
                case 2: // Nose
                    var b = instance_create(x - 153, y -  (-26), enemybullet);
                    b.sprite_index = boss5_cannon_spr;
                    b.style = "bulletboss5";
                    b.image_speed = 0.2;
                    b.y_amount = 3.5;
                    b.move_y = -1;
                    b.depth = depth - 1;
                    
                    b = instance_create(x - 107, y - (-26), enemybullet);
                    b.sprite_index = boss5_cannon_spr;
                    b.style = "bulletboss5";
                    b.image_speed = 0.2;
                    b.y_amount = 3.5;
                    b.move_y = 1;
                    b.depth = depth - 1;
                    break;
                case 3: // Ear
                    var b = instance_create(x - (-184), y - 113, enemybullet);
                    b.sprite_index = boss5_bullet_spr;
                    b.style = "bulletboss5";
                    b.image_speed = 0.2;
                    b.y_amount = 1.5;
                    b.move_y = -1;
                    b.depth = depth - 1;
                    
                    b = instance_create(x - (-213), y - 81, enemybullet);
                    b.sprite_index = boss5_bullet_spr;
                    b.style = "bulletboss5";
                    b.image_speed = 0.2;
                    b.y_amount = 0;
                    b.move_y = 0;
                    b.depth = depth - 1;
                    
                    b = instance_create(x - (-186), y - 40, enemybullet);
                    b.sprite_index = boss5_bullet_spr;
                    b.style = "bulletboss5";
                    b.image_speed = 0.2;
                    b.y_amount = 2.5;
                    b.move_y = 1;
                    b.depth = depth - 1;
                    break;
            }
        }
        break;
    case "miniboss5":
        if(self.special_attack)
        {
            var b = instance_create(x + 8, y + 32 + 16, enemybullet);
            b.style = "bulletminiboss5";
            b.go_str = true;
            b.sprite_index = bulletmini5_spr;
            b.image_speed = 0;
            b.image_angle = 90;
        }
        else
        {
            var b = instance_create(x - 32 - 16, y + 8, enemybullet);
            b.style = "bulletminiboss5";
            b.go_str = false;
            b.sprite_index = bulletmini5_spr;
            b.image_speed = 0;
        }
        var snd = audio_play_sound(monkeyshoot_snd, 1, false);
        if(time != timeT)
        {
            audio_sound_pitch(snd, 0.4);
        }
        self.shootspark = true;
        break;
    case "boss4":
        if(self.flag)
        {
            if(self.count == 5)
            {
                for (i=0; i<5; i+=1)
                {
                    var b = instance_create(irandom(disp_W / 2), 0, enemybullet);
                    b.style = "bulletminiboss2";
                    b.go_str = true;
                    b.sprite_index = big_bullet_2_spr;
                    b.image_speed = 0.1;
                    b.image_angle = 90;
                }
            }
            else
            {
                var a = -10 * pi / 180.0;
                var cosa = cos(a); 
                var sina = sin(a);
                var b_x = x - sprite_get_width(boss4sword_spr);
                var xx = b_x * cosa - y * sina
                var yy = b_x * sina + y * cosa;
            
                var b = instance_create(b_x, yy + (sprite_get_width(big_bullet_2_spr) / 2), enemybullet);
                b.sprite_index = big_bullet_2_spr;
                b.image_speed = 0.1;
                b.style = "boss4up";
                b.follow = false;
                var snd = audio_play_sound(birdshoot_snd, 1, false);
                if(time != timeT)
                {
                    audio_sound_pitch(snd, 0.4);
                }
            }
        }
        else
        {
            if(self.bombcount < 3)
            {
                self.bombcount += 1;
                var b = instance_create(x - sprite_get_width(boss4sword_spr), y, enemy_obj);
                b.style = "bulletminiboss1";
                b.fakebullet = true;
                b.life = 1;
                b.sprite_index = other_bullet2_spr;
                b.image_xscale = 2;
                b.image_yscale = 2;
                b.image_speed = 0.1;
            }
        }
        break;
    case "littleshield":
        var b = instance_create(x, y, enemybullet);
        b.sprite_index = dumb_bullet_spr;
        b.image_speed = 1;
        b.style = "dumb";
        b.follow = false;
        b.speed = 4;
        b.direction = irandom(360);
        break;
    case "boss3":
        var b = instance_create(x, y, enemybullet);
        b.style = "bulletboss3";
        b.go_str = true;
        b.sprite_index = enemybullet22_spr;
        b.image_xscale = 1.5;
        b.image_yscale = 1.5;
        b.image_speed = 0.4;
        if(self.delaysound <= 0)
        {
            var a = audio_play_sound(boss3_shoot2, 1, false);
            if(time != timeT)
            {
                audio_sound_pitch(a, 0.5);
            }
            self.delaysound = 0.2;
        }
        break;
    case "boss2":
        var b = instance_create(x, y, enemybullet);
        b.sprite_index = big_bullet_spr;
        b.image_speed = 1;
        b.style = "dumb";
        break;
    case "shield":
        var b = instance_create(x, y, enemybullet);
        b.sprite_index = dumb_bullet3_spr;
        b.image_speed = 1;
        b.style = "dumb";
        break;
    case "tentacle":
        var b = instance_create(x, y, enemybullet);
        b.sprite_index = other_bullet_spr;
        b.image_speed = 0.2;
        b.style = "dumb";
        break;        
    case "snaky":
        var b = instance_create(x, y, enemybullet);
        b.sprite_index = dumb_bullet4_spr;
        b.image_speed = 1;
        b.style = "dumb";
        break;
    case "turtle_cannon":
        var DX = sprite_get_width(turtle_cannon) - 96;
        var DY = 32;
        var Len = point_distance(96, 32, DX, DY);
        var Angle = point_direction(96, 32, DX, DY);
        
        var xx = x + lengthdir_x(Len, Angle + image_angle);
        var yy = (y + lengthdir_y(Len, Angle + image_angle)) - 30;
        
        var b = instance_create(xx, yy, enemybullet);  
        b.sprite_index = turtle_bullet_spr;
        b.image_speed = 1;
        b.direction = image_angle;
        b._speed = -4;
        b.speed = b._speed;
        b.style = self.style;
        
        var e = instance_create(xx - 10, yy, explosion_obj);
        e.sprite_index = shoot_ball_spr;
        e.depth = -9999;
        break;
    case "snakeboss":
        var b = instance_create(x, y, enemy_obj);
        b.style = "bulletminiboss1";
        b.fakebullet = true;
        b.life = 2;
        b.sprite_index = snake_bullet_spr;
        b.image_xscale = 3;
        b.image_yscale = 3;
        b.image_speed = 0.1;
        b.rotate = true;
        break;
    case "dumb":
    case "column":
        var b = instance_create(x, y, enemybullet);
        b.sprite_index = dumb_bullet_spr;
        b.image_speed = 1;
        b.style = self.style;
        break;
    case "seeker":
        var b = instance_create(x, y, enemybullet);
        b.sprite_index = dumb_bullet2_spr;
        b.image_speed = 1;
        b.style = self.style;
        break;
    case "miniboss3":
        if(self.bombcount < 6)
        {
            self.bombcount += 1;
            var b = instance_create(x - sprite_width, y, enemy_obj);
            b.style = "bulletminiboss3";
            b.fakebullet = true;
            b.life = 1;
            b.nodamage = true;
            b.sprite_index = bombullet_spr;
            b.image_speed = 0.1;
            b.image_xscale = 2;
            b.image_yscale = 2;
            b.image_speed = 0.1;
            if(self.bombcount == 6)
            {
                self.timer = 3;
            }
        }
        else
        {   
            var b = instance_create(x - sprite_width, y, enemybullet);
            b.sprite_index = cannon_spr;
            b.style = "bulletminiboss3";
            b.image_speed = 0.2;
        }
        break;
    case "miniboss2":
        var b = instance_create(irandom(disp_W / 2), 0, enemybullet);
        var sc = irandom(3);
        b.style = "bulletminiboss2";
        b.go_str = true;
        b.sprite_index = enemybullet2_spr;
        b.image_speed = 0.4;
        b.image_xscale = 2 + sc;
        b.image_yscale = 2 + sc;
        b.image_angle = 90;
        if(self.life <= 100 and irandom(10) == 0)
        {
            var b = instance_create(x, y, enemybullet);
            b.sprite_index = big_bullet_spr;
            b.image_speed = 1;
            b.style = "dumb";        
        }        
        break;
    case "metaenemy":
        if(self.shootdelay <=0)
        {
            if(self.shoot_kind == 0)
            {
                self.shootdelay = 0.15;
                var tmp = instance_create(x, y, enemy_obj);
                tmp.life = 1.5;
                tmp.style = "fly2";
                tmp.dir = choose(1, -1);
                tmp.sprite_index = fly2_spr;
                tmp.image_speed = 0.4;
            }
            else
            {
                var b = instance_create(x, y + 64, enemy_obj);
                b.style = "metabulet1";
                b.fakebullet = true;
                b.life = 1;
                b.sprite_index = metabullet_spr;
                b.image_speed = 0.1;   
            }
        }
        break;
    case "miniboss4":
        var b = instance_create(x, y, enemy_obj);
        b.style = "bulletminiboss1";
        b.fakebullet = true;
        b.life = 2;
        b.sprite_index = life_bullet_spr;
        b.image_xscale = 2;
        b.image_yscale = 2;
        b.image_speed = 0.1;
        
        b = instance_create(x, y, enemybullet);
        b.sprite_index = other_bullet2_spr;
        b.image_speed = 0.2;
        b.style = "dumb";
        b.rotate = false;
        break;
    case "miniboss1":
        var b = instance_create(x, y, enemy_obj);
        b.style = "bulletminiboss1";
        b.fakebullet = true;
        b.life = 2;
        b.sprite_index = enemybullet1_spr;
        b.image_xscale = 2;
        b.image_yscale = 2;
        b.image_speed = 0.1;
        break;
    case "boss1":
        var b = instance_create(x - 62, y - (-20), enemy_obj);
        b.style = "bulletminiboss1";
        b.fakebullet = true;
        b.life = 2;
        b.sprite_index = enemybullet1_spr;
        b.image_xscale = 2;
        b.image_yscale = 2;
        b.image_speed = 0.1;
        b.depth = depth - 1;
        break;
}
