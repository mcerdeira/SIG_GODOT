//if((gamepad_axis_value(argument0, gp_axislv) > 0.5))

if(argument0 == 1)
{
    if(joy0xbox)
    {
        if(gamepad_button_check(0, gp_padd))
        {
            return true;
        }
    }
    else
    {
        if(joystick_direction(argument0) == vk_numpad2 or joystick_direction(argument0) == vk_numpad3 or joystick_direction(argument0) == vk_numpad1)
        {
            return true;
        }
    }
}
else if (argument0 == 2)
{
    if(joy1xbox)
    {
        if(gamepad_button_check(1, gp_padd))
        {
            return true;
        }
    }
    else
    {
        if(joystick_direction(argument0) == vk_numpad2 or joystick_direction(argument0) == vk_numpad3 or joystick_direction(argument0) == vk_numpad1)
        {
            return true;
        }
    }
}

return false;
