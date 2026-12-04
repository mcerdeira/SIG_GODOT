/*
    Handles controls
    argument0: Player Number
    argument1: Control Command
    argument2: Control type 
    Usage: getCtrl(1, "up", "joy")
*/

if(fakepause)
{
    return false;
}

if(self.movementlock)
{
    return false;
}

if(ARGENTRON)
{
    if(argument0 == 1)
    {
        switch(argument1)
        {
            case "enter":
                if(keyboard_check(vk_numpad1) or keyboard_check(ord('1'))
                   or keyboard_check(ord('F')) or keyboard_check(ord('G')) or keyboard_check(ord('H'))
                   or keyboard_check(ord('C')) or keyboard_check(ord('V')) or keyboard_check(ord('B'))
                )
                {
                    return true;
                }
                else
                {
                    return false;
                }
                break;
            case "fire":
                if(keyboard_check(ord('F')))
                {
                    return true;
                }
                else
                {
                    return false;
                }      
                break;      
            case "time":
                if(keyboard_check(ord('G')))
                {
                    return true;
                }
                else
                {
                    return false;
                }
                break;
            case "left":
                if(keyboard_check(ord('A')))
                {
                    return true;
                }
                else
                {
                    return false;
                }
                break;
            case "right":
                if(keyboard_check(ord('D')))
                {            
                    return true;
                }
                else
                {
                    return false;
                }
                break;
            case "up":
                if(keyboard_check(ord('W')))          
                {
                    return true;
                }
                else
                {
                    return false;
                }
                break;            
            case "down":
                if(keyboard_check(ord('S')))
                {
                    return true;
                }
                else
                {
                    return false;
                }
                break;            
            }
        }
        else
        {
            switch(argument1)
            {
                case "enter":
                    if(keyboard_check(vk_numpad2) or keyboard_check(ord('2'))
                       or keyboard_check(ord('I')) or keyboard_check(ord('O')) or keyboard_check(ord('P'))
                       or keyboard_check(ord('J')) or keyboard_check(ord('K')) or keyboard_check(ord('L'))
                    )
                    {
                        return true;
                    }
                    else
                    {
                        return false;
                    }
                    break;
                case "fire":
                    if(keyboard_check(ord('I')))
                    {
                        return true;
                    }
                    else
                    {
                        return false;
                    }      
                    break;      
                case "time":
                    if(keyboard_check(ord('O')))
                    {
                        return true;
                    }
                    else
                    {
                        return false;
                    }
                    break;
                case "left":
                    if(keyboard_check(vk_left))
                    {
                        return true;
                    }
                    else
                    {
                        return false;
                    }
                    break;
                case "right":
                    if(keyboard_check(vk_right))
                    {            
                        return true;
                    }
                    else
                    {
                        return false;
                    }
                    break;
                case "up":
                    if(keyboard_check(vk_up))           
                    {
                        return true;
                    }
                    else
                    {
                        return false;
                    }
                    break;            
                case "down":
                    if(keyboard_check(vk_down))
                    {
                        return true;
                    }
                    else
                    {
                        return false;
                    }
                    break;      
                }
        }
}
else
{
    if(argument2 == "joy")
    {
        if(argument0 == 1 and !joy0exists)
        {
            return false;
        }
        
        if(argument0 == 2 and !joy1exists)
        {
            return false;
        }
    }
    
    if(argument2 == "joy")
    {
        switch(argument1)
        { 
            case "enter":
                if(GamePadBTN_1(argument0) or GamePadBTN_2(argument0))
                {
                    return true;
                }
                else
                {
                    return false;
                }      
                break;
            case "fire":
                if(GamePadBTN_1(argument0))
                {
                    return true;
                }
                else
                {
                    return false;
                }      
                break;      
            case "time":
                if(GamePadBTN_2(argument0))
                {
                    return true;
                }
                else
                {
                    return false;
                }
                break;
            case "left":
                if(GamePadLeft(argument0))
                {
                    return true;
                }
                else
                {
                    return false;
                }
                break;
            case "right":
                if(GamePadRight(argument0))
                {            
                    return true;
                }
                else
                {
                    return false;
                }
                break;
            case "up":
                if(GamePadUp(argument0))
                {
                    return true;
                }
                else
                {
                    return false;
                }
                break;            
            case "down":
                if(GamePadDown(argument0))
                {
                    return true;
                }
                else
                {
                    return false;
                }
                break;            
        }
    }
    else if(argument2 == "key")
    {
        switch(argument1)
        {
            case "enter":
                if(keyboard_check(ord('Z')) or keyboard_check(ord('X')) or keyboard_check(vk_enter) or keyboard_check(vk_space))
                {
                    return true;
                }
                else
                {
                    return false;
                }
                break;
            case "fire":
                if(keyboard_check(ord('Z')))
                {
                    return true;
                }
                else
                {
                    return false;
                }      
                break;      
            case "time":
                if(keyboard_check(ord('X')))
                {
                    return true;
                }
                else
                {
                    return false;
                }
                break;
            case "left":
                if(keyboard_check(vk_left))
                {
                    return true;
                }
                else
                {
                    return false;
                }
                break;
            case "right":
                if(keyboard_check(vk_right))
                {            
                    return true;
                }
                else
                {
                    return false;
                }
                break;
            case "up":
                if(keyboard_check(vk_up))           
                {
                    return true;
                }
                else
                {
                    return false;
                }
                break;            
            case "down":
                if(keyboard_check(vk_down))
                {
                    return true;
                }
                else
                {
                    return false;
                }
                break;            
            }
    }
}
