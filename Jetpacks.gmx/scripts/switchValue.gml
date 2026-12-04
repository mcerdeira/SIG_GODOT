if(argument0 == "ON")
{
    return "OFF";
}
if(argument0 == "OFF")
{
    return "ON";
}
if(argument0 == "KEYBOARD")
{
    if(joy0exists or joy1exists)
    {
        return "GAMEPAD";
    }
    else
    {
        return argument0;
    }
}
if(argument0 == "GAMEPAD")
{
    return "KEYBOARD";
}
