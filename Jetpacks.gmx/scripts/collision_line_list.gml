/// collision_line_list(x1, y1, x2, y2, object, prec);
var list = ds_list_create();
with (argument4)
{
    if(collision_rectangle(argument0, argument1, argument2, argument3, id, argument5, false))
    {
        ds_list_add(list, id);
    }
}
return list;
