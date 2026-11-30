viewport_x = camera_get_view_x(view_camera[0]);
viewport_y = camera_get_view_y(view_camera[0]);
viewport_width = camera_get_view_width(view_camera[0]);
viewport_height = camera_get_view_height(view_camera[0]);


if (point_in_rectangle(x, y, 
    viewport_x, viewport_y, 
    viewport_x + viewport_width, 
    viewport_y + viewport_height))
	and global.freze_t == false
	and !place_meeting(x,y,obj_player)
{
instance_create_depth(x,y,1,obj_ice);
}
alarm[0] = tiro;