// Fall 
self.alive = false;
if(!self.boss)
{
    self.life = 2;
    self.count = 1.5;
    if(self.style == "mover")
    {
        audio_play_sound(fallout_snd, 1, false);
    }
    else
    {
       audio_play_sound(fall_snd, 1, false);
    }
}
