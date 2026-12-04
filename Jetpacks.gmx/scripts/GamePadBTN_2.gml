if(argument0 == 1)
{
    if(joy0xbox)
    {
        if(gamepad_button_check(0, gp_face2))
        {
            return true;
        }
    }
    else
    {
        if(joystick_check_button(argument0, 2))
        {
            return true;
        }
    }
}
else if (argument0 == 2)
{
    if(joy1xbox)
    {
        if(gamepad_button_check(1, gp_face2))
        {
            return true;
        }
    }
    else
    {
        if(joystick_check_button(argument0, 2))
        {
            return true;
        }
    }
}

return false;
