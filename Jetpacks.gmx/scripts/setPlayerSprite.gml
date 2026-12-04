var maxpla = selectableplayers + 1;
switch(self.cur)
{
    case 0:
        sprite_index = sel_player_spr;
        self.real_sprite_index = player_spr;
        break;
    case 1:
        sprite_index = sel_player1_spr;
        self.real_sprite_index = player1_spr;
        break;
    case 2:
        sprite_index = sel_player2_spr;
        self.real_sprite_index = player2_spr;
        break;
    case 3:
        sprite_index = sel_player3_spr;
        self.real_sprite_index = player3_spr;
        break;
    case 4:
        sprite_index = sel_player4_spr;
        self.real_sprite_index = player4_spr;
        break;
    case 5:
        sprite_index = sel_player5_spr;
        self.real_sprite_index = player5_spr;
        break;
    case 6:
        sprite_index = sel_player6_spr;
        self.real_sprite_index = player6_spr;
        break;
    case 7:
        sprite_index = sel_player7_spr;
        self.real_sprite_index = player7_spr;
        break;
    case 8:
        sprite_index = sel_player8_spr;
        self.real_sprite_index = player8_spr;
        break;
    case 9:
        sprite_index = sel_player9_spr;
        self.real_sprite_index = player9_spr;
        break;
    case 10:
        sprite_index = sel_player10_spr;
        self.real_sprite_index = player10_spr;
        break;
    case 11:
        sprite_index = sel_player11_spr;
        self.real_sprite_index = player11_spr;
        break;
    case 12:
        sprite_index = sel_player12_spr;
        self.real_sprite_index = player12_spr;
        break;
    case 13:
        sprite_index = sel_player13_spr;
        self.real_sprite_index = player13_spr;
        break;
    case 14:
        sprite_index = sel_player14_spr;
        self.real_sprite_index = player14_spr;
        break;      
    case 15:
        sprite_index = sel_player15_spr;
        self.real_sprite_index = player15_spr;
        break;
    case 16:
        sprite_index = sel_player16_spr;
        self.real_sprite_index = player16_spr;
        break;
    case 17:
        sprite_index = sel_player17_spr;
        self.real_sprite_index = player17_spr;
        break;
    case 18:
        sprite_index = sel_player18_spr;
        self.real_sprite_index = player18_spr;
        break;
    case 19:
        sprite_index = sel_player19_spr;
        self.real_sprite_index = player19_spr;
        break;
    case 20:
        sprite_index = sel_player20_spr;
        self.real_sprite_index = player20_spr;
        break;
    case 21:
        sprite_index = sel_player21_spr;
        self.real_sprite_index = player21_spr;
        break;
    case 22:
        sprite_index = sel_player22_spr;
        self.real_sprite_index = player22_spr;
        break;
    case 23:
        sprite_index = sel_player23_spr;
        self.real_sprite_index = player23_spr;
        break;
    case 24:
        sprite_index = sel_player24_spr;
        self.real_sprite_index = player24_spr;
        break;
    case 25:
        if(KIDMODE)
        {
            sprite_index = sel_player_censored_spr;
            self.real_sprite_index = player25_censored_spr;
        }
        else if(ABACABB)
        {
            sprite_index = sel_player_naked_spr;
            self.real_sprite_index = player25_naked_spr;
        }
        else
        {
            sprite_index = sel_player25_spr;
            self.real_sprite_index = player25_spr;
        }
        break;
    case maxpla:
        sprite_index = sel_random_spr;
        self.real_sprite_index = random_spr;
        break;
}
image_xscale = 0.5;
image_yscale = 0.5;
characterName();
