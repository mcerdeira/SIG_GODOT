// 45min gameplay

var b_color;

background_visible[2] = true;
background_alpha[1] = 1;
background_foreground[1] = false;

switch(level)
{
    case 1: // level 1
        b_color = make_color_rgb(8, 1, 14);
        background_alpha[1] = 0.3;
        background_foreground[1] = true;        
        background_index[1] = background4;       
        break;
    case 2: // level 2, level 3
        b_color = make_color_rgb(3, 11, 30);
        background_index[1] = background0;
        background_visible[2] = false;
        break;
    case 3:
        b_color = make_color_rgb(3, 11, 30);
        background_index[1] = background0;
        break;        
    case 4: // level 4
        b_color = make_color_rgb(1, 5, 9);
        background_index[1] = background0;
        break;
    case 5: // level 5
    case 6: // Game Ending
        b_color = make_color_rgb(24, 0, 9);
        background_index[1] = background0;
        break;
}

background_color[0] = b_color;

switch(level)
{
    case 1:
        if(BOSSCHALLENGE)
        {
            return 1;
        }
        else if(GODMODE)
        {
            return 30;
        }
        else
        {
            return 1.5 * 60;
        }
    case 2:
        map[2] = 2;
        if(BOSSCHALLENGE)
        {
            return 1;
        }
        else if(GODMODE)
        {
            return 30;
        }
        else
        {
            return (2.5 * 60) + delayEnemyTOTAL; 
        }
    case 3:
        map[4] = 2;
        if(BOSSCHALLENGE)
        {
            return 1;
        }
        else if(GODMODE)
        {
            return 30;
        }        
        else
        {
            return (2.5 * 60) + delayEnemyTOTAL; 
        }
    case 4:
        map[6] = 2;
        if(BOSSCHALLENGE)
        {
            return 1;
        }
        else if(GODMODE)
        {
            return 30;
        }        
        else
        {
            return (3.5 * 60) + delayEnemyTOTAL; 
        }
    case 5:
        map[8] = 2;
        if(BOSSCHALLENGE)
        {
            return 1;
        }
        else if(GODMODE)
        {
            return 30;
        }        
        else
        {
            return (3.5 * 60) + delayEnemyTOTAL;
        }
    case 6:
        map[8] = 2;
        if(BOSSCHALLENGE)
        {
            return 1;
        }
        else if(GODMODE)
        {
            return 30;
        }        
        else
        {
            return 80 * 60;
        }
}
