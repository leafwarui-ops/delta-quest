viewport_x = camera_get_view_x(view_camera[0]);
viewport_y = camera_get_view_y(view_camera[0]);
viewport_width = camera_get_view_width(view_camera[0]);
viewport_height = camera_get_view_height(view_camera[0]);

head_on = true;
target = obj_player;
spd = 1;
life = 2;
tiro = random_range(180,240);
pode = false;
alarm_tiro_sei = true;

scr_ice_move(tiro);