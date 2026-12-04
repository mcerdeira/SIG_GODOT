var i;

while(true)
{
    // Make sure you dont get the same, twice in a row
    i = irandom(10);
    // Make less possible to get a basic
    if(i == 0)
    {
        lastWeapon = choose(0, lastWeapon);
    }
    if(i != lastWeapon)
    {
        lastWeapon = i;
        break;
    } 
}

switch(i)
{
    case 0:
        return "basic";
    case 1:
        return "missile";
    case 2:
        return "home";
    case 3:
        return "multi";
    case 4:
        return "deathray";
    case 5:
        return "jedi";
    case 6:
        return "granade";
    case 7:
        return "machinegun";
    case 8:
        return "bow";
    case 9:
        return "fist";
    case 10:
        return "disc";
}      
