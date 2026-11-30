if keyboard_check_released(vk_escape)
{
	global.pause = !global.pause;
}
if global.status
{
	instance_create_depth(room_height / 2, room_width / 2,0,obj_upgrade);
}
if (display_get_gui_width() != 1000 || display_get_gui_height() != 750)
{
    display_set_gui_size(1000, 750);
}
