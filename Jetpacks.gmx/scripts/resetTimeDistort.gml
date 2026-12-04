// Reset time distort
game_obj.timer = 0;
time = timeT;
background_hspeed[1] = -10;
background_hspeed[2] = -3;
// If we are fighting the snake boss, this must reset the algorithm
if(instance_exists(obj_rtype_outslay_head1))
{
    with(obj_rtype_outslay_head1) event_user(0);
}
