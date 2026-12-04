for (i = 0; i < instance_number(player); i += 1)
{
    p = instance_find(player, i);
    p.timelock = argument0;
}
