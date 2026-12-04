if(SCORE >= NEXT_LEVELUP)
{
    audio_pause_sound(Main_Theme_ID);
    audio_play_sound(super_snd, 1, false);
    LEVELUP += 1;
    weapon_sign = "LEVEL UP " + string(LEVELUP) + "!!";
    weapon_sign_time = 2.4;
    SCORE = 0;
    NEXT_LEVELUP += (250 * LEVELUP) + 500;
    LEVELUPTIME = 2;
    fakepause = true;
    pause = true;
}
