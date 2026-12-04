var char;
char = irandom(selectableplayers);

switch(char)
{
    case 0:
        return player_spr;
    case 1:
        return player1_spr;
    case 2:
        return player2_spr;
    case 3:
        return player3_spr;
    case 4:
        return player4_spr;
    case 5:
        return player5_spr;
    case 6:
        return player6_spr;
    case 7:
        return player7_spr;
    case 8:
        return player8_spr;
    case 9:
        return player9_spr;
    case 10:
        return player10_spr;
    case 11:
        return player11_spr;
    case 12:
        return player12_spr;
    case 13:
        return player13_spr;
    case 14:
        return player14_spr;
    case 15:
        return player15_spr;
    case 16:
        return player16_spr;
    case 17:
        return player17_spr;
    case 18:
        return player18_spr;
    case 19:
        return player19_spr;
    case 20:
        return player20_spr;
    case 21:
        return player21_spr;
    case 22:
        return player22_spr;
    case 23:
        return player23_spr;
    case 24:
        return player24_spr;
    case 25:
        if(KIDMODE)
        {
            return player25_censored_spr;
        }
        else if(ABACABBB)
        {
            return player25_naked_spr;
        }
        else
        {
            return player25_spr;
        }
}
