var yad = 0;
var scale;
StartMEGAShake(2.5);
for (e=0; e<disp_H / 20; e+=1)
{
    for (i=0; i<80; i+=1)
    {
        var dist, dir;
        dist = irandom(1000 / 2);
        dir = irandom(459 / 2);
        var xx = min(max(lengthdir_x(dist,dir) + x,0),disp_W);
        var yy = min(max(lengthdir_y(dist,dir) + y,0),disp_H);
        var e = instance_create(xx, yy, explosion);      
        e.expansive = true;
        e.playerhurt = true;
        e.DELAY = i / 10;        
        scale = choose(1, 1, 1, 1.5, 2);
        scale *= 1.2;
        e.image_xscale = scale;
        e.image_yscale = scale;
        
        if(irandom(2) == 0)
        {
            audio_play_sound(explosion2_snd, 1, false);
        }
    }
}
audio_play_sound(explodebig_snd, 1, false);
