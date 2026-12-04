var yad = 0;

for (e=0; e<disp_H / 20; e+=1)
{
    for (i=0; i<10; i+=1)
    {
        var dist, dir;
        dist = irandom(200 / 2);
        dir = irandom(359 / 2);
        var xx = min(max(lengthdir_x(dist,dir) + x,0),disp_W);
        var yy = min(max(lengthdir_y(dist,dir) + y,0),disp_H);
        var e = instance_create(xx, yy + yad, explosion);      
        e.DELAY = i / 10;
        yad += 100;
        if(irandom(2) == 0)
        {
            audio_play_sound(explosion2_snd, 1, false);
        }
    }
}

audio_play_sound(explosion1_snd, 1, false);
