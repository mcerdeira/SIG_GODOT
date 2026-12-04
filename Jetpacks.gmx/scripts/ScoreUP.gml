var s = argument0;
if(s > 0)
{

    /*
    var dist = 50;
    var dir = irandom(359 / 2);
    for(var i = 0; i < s; i++)
    {
        var xx = min(max(lengthdir_x(dist,dir) + x,0),disp_W);
        var yy = min(max(lengthdir_y(dist,dir) + y,0),disp_H);
    

    }
    */
    if(instance_number(scoreup_obj) == 0)
    {
        var so = instance_create(0, 0, scoreup_obj);
        so.value = s;
    }
    else
    {
        scoreup_obj.revalue = s;
    }
    SCORE += s;
}
