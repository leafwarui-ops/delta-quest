width = random_range(0,720);
height = random_range(0,480);
enemy = random_range(1,2);
spawned = obj_enemy;
global.limiter = 1;

viewport_x = camera_get_view_x(view_camera[0]);
viewport_y = camera_get_view_y(view_camera[0]);
viewport_width = camera_get_view_width(view_camera[0]);
viewport_height = camera_get_view_height(view_camera[0]);

global.enemy_limite = 3;
global.enemy_screen = 0;
global.enemy_ia = 1;