joy0exists = joystick_exists(1);
joy1exists = joystick_exists(2);

if(!joy0exists)
{
    joy0exists = gamepad_is_connected(0);
    if(joy0exists)
    {
        joy0xbox = true;
    }
}
else
{
    if(gamepad_is_connected(0))
    {
        joy0xbox = true;
    }
}

if(!joy1exists)
{
    joy1exists = gamepad_is_connected(1);
    if(joy1exists)
    {
        joy1xbox = true;
    }
}
else
{
    if(gamepad_is_connected(1))
    {
        joy1xbox = true;
    }
}
