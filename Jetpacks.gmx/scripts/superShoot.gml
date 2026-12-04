// argument0: Player
// argument1: Gun

if(self.shielded > 0)
{
    self.shoot_snd_ID = audio_play_sound(laser2_snd, 1, false);
    if(time != timeT)
    {
        audio_sound_pitch(self.shoot_snd_ID, 0.5);
    }
    self.shootblock = true;

    if(self.fusion)
    {
        var d = instance_create(argument0.x, argument0.y, superdeathray2);
        d.parent = self.name;
        d.scale = self.scale;
        d.depth = depth - 1;
        d.fusion = true;
        d.diff_x = 0;
        d.diff_y = 0;
        
        var d = instance_create(argument0.x + 100, argument0.y + 10, superdeathray2);
        d.parent = self.name;
        d.scale = self.scale;
        d.depth = depth - 1;
        d.fusion = true;
        d.diff_x = 100;
        d.diff_y = 10;
    }
    else
    {
        var d = instance_create(argument0.x + ((32 + 8) * self.scale), argument0.y + (8 * self.scale), superdeathray2);
        d.parent = self.name;
        d.scale = self.scale;
    }
}
else if(self.supership > 0)
{
    self.shoot_snd_ID = audio_play_sound(missile_snd, 1, false);
    if(time != timeT)
    {
        audio_sound_pitch(self.shoot_snd_ID, 0.3);
    }
    self.ship_object.turn_into_gun = true;
}
else
{
    switch(argument1)
    {
        case "basic":
            var b = instance_create(argument0.x + 64, argument0.y, super_bullet);
            self.shoot_snd_ID = audio_play_sound(shoo1, 1, false);
            if(time != timeT)
            {
                audio_sound_pitch(self.shoot_snd_ID, 0.1);
            }
            else
            {
                audio_sound_pitch(self.shoot_snd_ID, 0.5);
            }
            break;
        case "fist":
            var d = instance_create(argument0.x + 32 + 16, argument0.y + 8, fist);
            d.sprite_index = fist_big_spr;
            d.super = true;
            d.maxlife = 4;
            if(!audio_is_playing(shoo9) or self.shootsoundcount <= 0)
            {
                self.shootsoundcount = 0.09;
                self.shoot_snd_ID = audio_play_sound(shoo9, 1, false);
                if(time != timeT)
                {
                    audio_sound_pitch(self.shoot_snd_ID, 0.2);
                }
                else
                {
                    audio_sound_pitch(self.shoot_snd_ID, 0.8);
                }   
            }
            break;
        case "jedi":
            break;
        case "machinegun":
            var b;
            b = instance_create(argument0.x + 32 + 8, argument0.y + 8, machine);
            b.dir = "";
            b.damage = 0.2;
            b = instance_create(argument0.x + 32 + 8, argument0.y + 8, machine);
            b.dir = "u";
            b.damage = 0.2;
            b.image_angle = 20;
            b = instance_create(argument0.x + 32 + 8, argument0.y + 8, machine);
            b.image_angle = 340;
            b.dir = "d";     
            b.damage = 0.2;
            if(!audio_is_playing(machine_snd) or self.shootsoundcount <= 0)
            {
                self.shootsoundcount = 0.09;
                audio_play_sound(machine_snd, 1, false);
                if(time != timeT)
                {
                    audio_sound_pitch(self.shoot_snd_ID, 0.3);
                }   
                if(irandom(3) == 0)
                {   
                    self.shootspark = true; 
                }
            }
            break;
        case "bow":
            var d = instance_create(argument0.x + 32 + 16 + (sprite_get_width(bow_spr) / 2), argument0.y + 8, bow);
            d.super = true;
            d.image_xscale = 1.5;
            d.image_yscale = 1.5;
            d.damage *= 7;
            self.shoot_snd_ID = audio_play_sound(shoo8, 1, false);
            if(time != timeT)
            {
                audio_sound_pitch(self.shoot_snd_ID, 0.3);
            }   
            break;
        case "granade":
            self.shoot_snd_ID = audio_play_sound(granade_snd, 1, false);
            if(time != timeT)
            {
                audio_sound_pitch(self.shoot_snd_ID, 0.3);
            }   
            instance_create(argument0.x + 32 + 8, argument0.y + 8, granade); // Base
            // Block 1
            instance_create(argument0.x + 32 + 8 + 8, argument0.y + 8 + 8, granade);
            instance_create(argument0.x + 32 + 8 - 8, argument0.y + 8 - 8, granade);
            instance_create(argument0.x + 32 + 8 + 8, argument0.y + 8 - 8, granade);
            instance_create(argument0.x + 32 + 8 - 8, argument0.y + 8 + 8, granade);
            // Block 2
            instance_create(argument0.x + 32 + 8 + 16, argument0.y + 8 + 16, granade);
            instance_create(argument0.x + 32 + 8 - 16, argument0.y + 8 - 16, granade);
            instance_create(argument0.x + 32 + 8 + 16, argument0.y + 8 - 16, granade);
            instance_create(argument0.x + 32 + 8 - 16, argument0.y + 8 + 16, granade);            
            break;
        case "home":
            self.shoot_snd_ID = audio_play_sound(missile_snd, 1, false);
            if(time != timeT)
            {
                audio_sound_pitch(self.shoot_snd_ID, 0.3);
            }
            // Lots of normal bullets
            var c;
            if(!bossTime and !minibossTime)
            {
                c = 12;
            }
            else
            {
                c = choose(9, 12);
            }
            for (i=0; i<c; i+=1)
            {                
                var b = instance_create(argument0.x + 32 + 8, argument0.y + 8, home);
                b.b_speed = irandom(11) + 9;
                b.damage = choose(1, 2);
                if(irandom(3) == 0)
                {
                    b.ignoreBoss = true;
                }
                else
                {
                    b.ignoreBoss = false;
                }
            }                             
            break;
        case "missile":
            self.shoot_snd_ID = audio_play_sound(missile_snd, 1, false);
            if(time != timeT)
            {
                audio_sound_pitch(self.shoot_snd_ID, 0.3);
            }   
            instance_create(argument0.x + 32 + 8, argument0.y + 8, supermissile);
            break;
        case "multi":
            self.shoot_snd_ID = audio_play_sound(multi_snd, 1, false);
            if(time != timeT)
            {
                audio_sound_pitch(self.shoot_snd_ID, 0.3);
            }   
            var b;
            b = instance_create(argument0.x + 32 + 8, argument0.y + 8, supermultibullet);
            b.dir = "";
            b = instance_create(argument0.x + 32 + 8, argument0.y + 8, supermultibullet);
            b.dir = "u";
            b = instance_create(argument0.x + 32 + 8, argument0.y + 8, supermultibullet);
            b.dir = "d";    
            break;
        case "deathray":
            self.shoot_snd_ID = audio_play_sound(laser_snd, 1, false);
            if(time != timeT)
            {
                audio_sound_pitch(self.shoot_snd_ID, 0.3);
            }
            self.movementlock = true;
            var d = instance_create(argument0.x + 32 + 8, argument0.y + 8, superdeathray);
            d.parent = self.name;
            break;
        case "disc":
            self.shoot_snd_ID = audio_play_sound(shoo10, 1, false);
            if(time != timeT)
            {
                audio_sound_pitch(self.shoot_snd_ID, 0.2);
            }
            else
            {
                audio_sound_pitch(self.shoot_snd_ID, 0.3);
            }   
            var b = instance_create(argument0.x + 32 + 8, argument0.y + 8, disc);
            b.image_xscale = 4;
            b.image_yscale = 4;
            b.super = true;
            b.x_mult = 0.4;
            b.y_mult = 0.4;
            break;
    }
}
