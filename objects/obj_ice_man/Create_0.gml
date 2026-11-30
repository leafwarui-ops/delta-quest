viewport_x = camera_get_view_x(view_camera[0]);
viewport_y = camera_get_view_y(view_camera[0]);
viewport_width = camera_get_view_width(view_camera[0]);
viewport_height = camera_get_view_height(view_camera[0]);

target = obj_player;
spd = 1;
tiro = random_range(60,180);
scr_ice_move(tiro);
move_in = 1;