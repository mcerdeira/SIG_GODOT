//if((gamepad_axis_value(argument0, gp_axislv) < -0.5))
if(argument0 == 1)
{
    if(joy0xbox)
    {
        if(gamepad_button_check(0, gp_padu))
        {
            return true;
        }
    }
    else
    {
        if(joystick_direction(argument0) == vk_numpad8 or joystick_direction(argument0) == vk_numpad9 or joystick_direction(argument0) == vk_numpad7)
        {
            return true;
        }
    }
}
else if (argument0 == 2)
{
    if(joy1xbox)
    {
        if(gamepad_button_check(1, gp_padu))
        {
            return true;
        }
    }
    else
    {
        if(joystick_direction(argument0) == vk_numpad8 or joystick_direction(argument0) == vk_numpad9 or joystick_direction(argument0) == vk_numpad7)
        {
            return true;
        }
    }
}

return false;
