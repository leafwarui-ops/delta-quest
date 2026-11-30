viewport_x = camera_get_view_x(view_camera[0]);
viewport_y = camera_get_view_y(view_camera[0]);
viewport_width = camera_get_view_width(view_camera[0]);
viewport_height = camera_get_view_height(view_camera[0]);

spd = 1;
target = obj_player;
morto = 0;
move_in = 0;
tiro = random_range(60,120);