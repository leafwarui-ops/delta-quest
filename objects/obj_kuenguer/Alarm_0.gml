if head_on == true{
sprite_index = spr_kuenguer_headoff;
instance_create_depth(x,y,0,obj_kuenguer_head, {dono:id});
head_on = false;
pode = false;
alarm_tiro_sei = false;
}