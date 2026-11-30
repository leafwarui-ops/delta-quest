viewport_x = camera_get_view_x(view_camera[0]);
viewport_y = camera_get_view_y(view_camera[0]);
viewport_width = camera_get_view_width(view_camera[0]);
viewport_height = camera_get_view_height(view_camera[0]);

global.obt = array_shuffle(global.obt,0,array_length(global.obt));
global.item1 = global.obt[0];

instance_create_depth(viewport_x,viewport_y,0,obj_upg1);
instance_destroy();