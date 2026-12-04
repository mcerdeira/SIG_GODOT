var drop_counts = instance_number(shield_itm);
drop_counts += instance_number(ship_itm);
drop_counts += instance_number(life_itm);
drop_counts += instance_number(weapon_itm);
drop_counts += instance_number(cthulu_itm);
if(drop_counts > 10 or FUSION_TIME)
{
    return true;
}
else
{
    return false;
}
