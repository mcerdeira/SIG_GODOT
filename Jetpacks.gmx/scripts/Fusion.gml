self.fx = false;
self.framecounter = 0;
FUSION_TIME = true;
SOMESHIELD = false;
audio_pause_sound(Main_Theme_ID);
var be = instance_create(x, y, big_explode_obj);
be.fusion = true;
be.grow_speed = 600;
be.f_color = c_white;
be.unpause = true;

be = instance_create(x, y, big_explode_obj);
be.fusion = true;
be.grow_speed = 700;
be.f_color = c_black;

be = instance_create(x, y, big_explode_obj);
be.fusion = true;
be.grow_speed = 800;
be.f_color = c_yellow;

be = instance_create(x, y, big_explode_obj);
be.fusion = true;
be.grow_speed = 1000;
be.f_color = c_red;

fakepause = true;

self.scale = 0.75;
with(player) visible = false;
self.fusionTime = shielded_TIME + 5;
var t = audio_play_sound(maxpower_snd, 1, false);
audio_sound_pitch(t, 0.5);
t = audio_play_sound(maxpower_snd, 1, false);
audio_sound_pitch(t, 0.2);
t = audio_play_sound(maxpower_snd, 1, false);
audio_sound_pitch(t, 0.1);

// Find the other player 
var i, p, c;
var p1, p2;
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
}
/*
// **** QUITAR
p1.player_o = p1;
*/
p1.player_o = p2;
p2.player_o = p1;
p2.scale = self.scale;
