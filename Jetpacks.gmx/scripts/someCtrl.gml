// argument0: Command
// argument1: alreadydown

if(argument1)
{
    return false;
}

if(fakepause and !POWERUP_PAUSE)
{
    return false;
}

if(ARGENTRON)
{
    switch(argument0)
    {
        case "enter":
            if(keyboard_check(vk_numpad1) or keyboard_check(vk_numpad2) or keyboard_check(ord('1')) or keyboard_check(ord('2'))
                or keyboard_check(ord('C')) or keyboard_check(ord('V')) or keyboard_check(ord('B'))
                or keyboard_check(ord('F')) or keyboard_check(ord('G')) or keyboard_check(ord('H'))
        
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
        case "up":
            if(keyboard_check(vk_up) or keyboard_check(ord('W')))
            {
                return true;
            }
            else
            {
                return false;
            }
            break;            
        case "down":
            if(keyboard_check(vk_down) or keyboard_check(ord('S')))
            {
                return true;
            }
            else
            {   
                return false;
            }
            break;         
        case "left":
            if(keyboard_check(vk_left) or keyboard_check(ord('A')))
            {
                return true;
            }
            else
            {
                return false;
            }
            break;            
        case "right":
            if(keyboard_check(vk_right) or keyboard_check(ord('D')))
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
    switch(argument0)
    {
        case "enter":
            if(joy0exists)
            {
                if(GamePadBTN_1(1) or GamePadBTN_2(1)
                    )
                {
                    return true;
                }
            }
            if(joy1exists)
            {
                if(GamePadBTN_1(2) or GamePadBTN_2(2)
                )
                {
                    return true;
                }
            }
            if(keyboard_check(vk_enter) or keyboard_check(vk_space))
            {
                return true;
            }
            else
            {
                return false;
            }
            break;
        case "up":
            if(joy0exists)
            {
                if(GamePadUp(1))
                {
                    return true;
                }
            }
            if(joy1exists)
            {
                if(GamePadUp(2))
                {
                    return true;
                }
            }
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
            if(joy0exists)
            {
                if(GamePadDown(1))
                {
                    return true;
                }
            }
            if(joy1exists)
            {
                if(GamePadDown(2))
                {
                    return true;
                }
            }
            if(keyboard_check(vk_down))
            {
                return true;
            }
            else
            {   
                return false;
            }
            break;         
        case "left":
            if(joy0exists)
            {
                if(GamePadLeft(1))
                {
                    return true;
                }
            }
            if(joy1exists)
            {
                if(GamePadLeft(2))
                {
                    return true;
                }
            }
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
            if(joy0exists)
            {
                if(GamePadRight(1))
                {
                    return true;
                }
            }
            if(joy1exists)
            {
                if(GamePadRight(2))
                {
                    return true;
                }
            }
            if(keyboard_check(vk_right))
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
