// argument0: Player
// argument1: Gun

if(self.shielded > 0)
{
    if(!self.shootblock)
    {        
        if(!self.fusion)
        {
            self.shootspark = true; 
            var d = instance_create(argument0.x + ((32 + 16) * (self.scale)), argument0.y + (8 * self.scale), bullet_roboto);
        }
        else
        {
            self.shootspark = true;
            var d = instance_create(argument0.x, argument0.y, bullet_roboto);
            d.x += 100;
            d.sprite_index = fusion_disc_spr;
            d.image_speed = 0.1;
            var sc = choose(2, 3, 2.5);
            d.image_xscale = sc
            d.image_yscale = sc;
            d.depth = depth - 10;

            var d = instance_create(argument0.x + 100, argument0.y + 10, bullet_roboto);
            d.x += 10;
            d.sprite_index = fusion_disc_red_spr;
            d.image_speed = 0.1;
            var sc = choose(2, 3, 2.5);
            d.image_xscale = sc
            d.image_yscale = sc;
            d.depth = depth - 10;
        }
        d.dw = irandom(2);        
        if(!audio_is_playing(shoot1_roboto) or self.shootsoundcount <= 0)
        {
            self.shootsoundcount = 0.09;
            self.shoot_snd_ID = audio_play_sound(shoot1_roboto, 1, false);
            if(time != timeT)
            {
                audio_sound_pitch(self.shoot_snd_ID, 0.1);
            }
            else
            {
                audio_sound_pitch(self.shoot_snd_ID, 0.3);
            }   
        }
    }
}
else if(self.supership > 0)
{
    if(self.shootdelay <= 0)
    {
        self.shootdelay = 0.3;
        var d = instance_create(argument0.x + (sprite_get_width(ship_spr) / 2), argument0.y + 12, bullet_robotnik);
        d.dw = irandom(2);
        d.image_speed = 0.4;
        d.image_xscale = 2;
        d.image_yscale = 2;
        d.image_angle = 90;
        d.depth = depth - 250;
        
        d = instance_create(argument0.x + (sprite_get_width(ship_spr) / 2), argument0.y + 54, bullet_robotnik);
        d.dw = irandom(2);
        d.image_speed = 0.4;
        d.image_xscale = 2;
        d.image_yscale = 2;
        d.image_angle = 90;
        d.depth = depth - 250;
        
        self.shootspark = true; 
        if(!audio_is_playing(shoot1_roboto) or self.shootsoundcount <= 0)
        {
            self.shootsoundcount = 0.2;
            self.shoot_snd_ID = audio_play_sound(shoot1_roboto, 1, false);
            if(time != timeT)
            {
                audio_sound_pitch(self.shoot_snd_ID, 0.1);
            }
            else
            {
                audio_sound_pitch(self.shoot_snd_ID, 0.3);
            }   
        }
    }
}
else
{
    switch(argument1)
    {
        case "basic":
            var d = instance_create(argument0.x + 32 + 16, argument0.y + 8, bullet);
            d.dw = irandom(2);
            self.shootspark = true; 
            if(!audio_is_playing(shoo1) or self.shootsoundcount <= 0)
            {
                self.shootsoundcount = 0.09;
                self.shoot_snd_ID = audio_play_sound(shoo1, 1, false);
                if(time != timeT)
                {
                    audio_sound_pitch(self.shoot_snd_ID, 0.3);
                }   
            }
            break;
        case "fist":
            if(self.shootdelay <= 0)
            {
                self.shootspark = true; 
                self.shootdelay = 0.3;
                if(PU_BERSERK)
                {
                    self.shootdelay = 0.2;
                }
                var d = instance_create(argument0.x + 32 + 16, argument0.y + 8, fist);
                if(!audio_is_playing(shoo9) or self.shootsoundcount <= 0)
                {
                    self.shootsoundcount = 0.09;
                    self.shoot_snd_ID = audio_play_sound(shoo9, 1, false);
                    if(time != timeT)
                    {
                        audio_sound_pitch(self.shoot_snd_ID, 0.3);
                    }   
                }
            }
            break;
        case "jedi":
            if(!self.jedishoot)
            {
                if(self.sword == noone)
                {
                    var d = instance_create(argument0.x + 32 + 8, argument0.y + 8, jedi);
                    d.parent = self.name;
                    self.sword = d;
                    self.jedishoot = true;
                    self.shoot_snd_ID = audio_play_sound(shoo7, 1, false);
                    if(time != timeT)
                    {
                        audio_sound_pitch(self.shoot_snd_ID, 0.3);
                    }
                }
            }
            else
            {
                if(self.jedirelease)
                {
                    self.shoot_snd_ID = audio_play_sound(shoo7, 1, false);
                    self.jedirelease = false;
                    with(self.sword) event_user(15);   
                    self.sword.anim = 3;
                }        
            }
            break;
        case "granade":
            if(self.shootdelay <= 0)
            {
                self.shootspark = true; 
                self.shootdelay = 0.3;
                if(PU_BERSERK)
                {
                    self.shootdelay = 0.1;
                }
                instance_create(argument0.x + 32 + 8, argument0.y + 8, granade);
                if(!audio_is_playing(shoo3) or self.shootsoundcount <= 0)
                {
                    self.shootsoundcount = 0.09;
                    self.shoot_snd_ID = audio_play_sound(shoo3, 1, false);
                    if(time != timeT)
                    {
                        audio_sound_pitch(self.shoot_snd_ID, 0.3);
                    }   
                }
            }
            break;
        case "bow":
            if(self.shootdelay <= 0)
            {
                self.shootdelay = 0.2;
                if(PU_BERSERK)
                {
                    self.shootdelay = 0.1;
                }
                var d = instance_create(argument0.x + 32 + 16  + (sprite_get_width(bow_spr) / 2), argument0.y + 8, bow);
                if(!audio_is_playing(shoo8) or self.shootsoundcount <= 0)
                {
                    self.shootsoundcount = 0.09;
                    self.shoot_snd_ID = audio_play_sound(shoo8, 1, false);
                    if(time != timeT)
                    {
                        audio_sound_pitch(self.shoot_snd_ID, 0.3);
                    }   
                }
            }
            break;
        case "machinegun":
            var b;
            b = instance_create(argument0.x + 32 + 8, argument0.y + 8, machine);
            b.dir = "";
            b = instance_create(argument0.x + 32 + 8, argument0.y + 8, machine);
            b.dir = "u";
            b.image_angle = 20;
            b = instance_create(argument0.x + 32 + 8, argument0.y + 8, machine);
            b.image_angle = 340;
            b.dir = "d";        
            self.shootspark = true; 
            if(!audio_is_playing(shoo2) or self.shootsoundcount <= 0)
            {
                self.shootsoundcount = 0.09;
                self.shoot_snd_ID = audio_play_sound(shoo2, 1, false);
            }
            break;
        case "missile":
            if(self.shootdelay <= 0)
            {
                self.shootspark = true; 
                self.shootdelay = 0.3;
                if(PU_BERSERK)
                {
                    self.shootdelay = 0.2;
                }
                var d = instance_create(argument0.x + 32 + 8, argument0.y + 8, missile);
                d.dw = irandom(2);
                if(!audio_is_playing(shoo4) or self.shootsoundcount <= 0)
                {
                    self.shootsoundcount = 0.09;
                    self.shoot_snd_ID = audio_play_sound(shoo4, 1, false);
                    if(time != timeT)
                    {
                        audio_sound_pitch(self.shoot_snd_ID, 0.3);
                    }   
                }
            }
            break;
        case "home":
            if(self.shootdelay <= 0)
            {
                self.shootspark = true; 
                
                if(bossTime or minibossTime)
                {
                    self.shootdelay = 0.3;
                }
                else
                {
                    self.shootdelay = 0.4;
                }
                if(PU_BERSERK)
                {
                    self.shootdelay = 0.2;
                }
                instance_create(argument0.x + 32 + 8, argument0.y + 8, home);
                if(!audio_is_playing(shoo4) or self.shootsoundcount <= 0)
                {
                    self.shootsoundcount = 0.09;
                    self.shoot_snd_ID = audio_play_sound(shoo4, 1, false);
                    if(time != timeT)
                    {
                        audio_sound_pitch(self.shoot_snd_ID, 0.3);
                    }   
                }
            }
            break;
        case "multi":
            if(self.shootdelay <= 0)
            {
                self.shootdelay = 0.1;
                if(PU_BERSERK)
                {
                    self.shootdelay = 0;
                }
                var b;
                b = instance_create(argument0.x + 32 + 8, argument0.y + 8, multibullet);
                b.dir = "";
                b = instance_create(argument0.x + 32 + 8, argument0.y + 8, multibullet);
                b.dir = "u";
                b = instance_create(argument0.x + 32 + 8, argument0.y + 8, multibullet);
                b.dir = "d";
                if(!audio_is_playing(shoo5) or self.shootsoundcount <= 0)
                {
                    self.shootsoundcount = 0.09;
                    self.shoot_snd_ID = audio_play_sound(shoo5, 1, false);
                    if(time != timeT)
                    {
                        audio_sound_pitch(self.shoot_snd_ID, 0.3);
                    }   
                }
            }
            break;
        case "deathray":
            if(self.shooted == false and self.shootdelay <= 0)
            {
                self.shootdelay = 0.3;
                if(PU_BERSERK)
                {
                    self.shootdelay = 0.1;
                }
                
                self.shooted = true;
                var d = instance_create(argument0.x + 32 + 8, argument0.y + 8, deathray);
                d.parent = self.name;
                if(!audio_is_playing(shoo6) or self.shootsoundcount <= 0)
                {
                    self.shootsoundcount = 0.09;
                    self.shoot_snd_ID = audio_play_sound(shoo6, 1, false);
                    if(time != timeT)
                    {
                        audio_sound_pitch(self.shoot_snd_ID, 0.3);
                    }   
                }                
            }
            break;
        case "disc":
            if(self.shootdelay <= 0)
            {
                self.shootspark = true; 
                self.shootdelay = 0.4;
                if(PU_BERSERK)
                {
                    self.shootdelay = 0.2;
                }
                var b = instance_create(argument0.x + 32 + 8, argument0.y + 8, disc);
                b.image_xscale = 2;
                b.image_yscale = 2;
                if(!audio_is_playing(shoo10) or self.shootsoundcount <= 0)
                {
                    self.shootsoundcount = 0.09;
                    self.shoot_snd_ID = audio_play_sound(shoo10, 1, false);
                    if(time != timeT)
                    {
                        audio_sound_pitch(self.shoot_snd_ID, 0.6);
                    }   
                }
            }
            break;
    }
}
