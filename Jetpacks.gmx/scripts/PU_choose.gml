/*
1:  // PU_TIME
3:  // PU_DAMAGE
4:  // PU_REF_SPEED
5:  // PU_SHI_LAST
11 PU_AUTOHEAL;
12 PU_DESPERATE;
13 PU_FOCUS;
14 PU_CLOVER;
15 PU_BERSERK;
16 PU_REVENGE;
*/

var temp = ds_list_create()
for(var i=0;i<17;i++)
{
       //    0 
    if((i == 1 and !PU_TIME and !PU_REF_SPEED) or // Make 1 and 4 not combinable
       //    2
       (i == 3 and !PU_DAMAGE) or 
       (i == 4 and !PU_REF_SPEED and !PU_TIME) or // Make 1 and 4 not combinable
       (i == 5 and !PU_SHI_LAST) or
       //    6
       //    7
       //    8
       //    9
       //   10
       (i == 11 and !PU_AUTOHEAL) or
       (i == 12 and !PU_DESPERATE) or
       (i == 13 and !PU_FOCUS) or
       (i == 14 and !PU_CLOVER) or
       (i == 15 and !PU_BERSERK) or
       (i == 16 and !PU_REVENGE) or
       (i == 0 or i == 2) // 6, 7, 8, 9, 10 DELETED
       )
    {
        ds_list_add(temp,i);
    }
}

ds_list_shuffle(temp);

var choice = ds_list_find_value(temp, 0);
ds_list_destroy(temp);

return choice;
