enemy = random_range(1,global.limiter);

width = random_range(0,1000);
height = random_range(0,750);

viewport_x = camera_get_view_x(view_camera[0]);
viewport_y = camera_get_view_y(view_camera[0]);
viewport_width = camera_get_view_width(view_camera[0]);
viewport_height = camera_get_view_height(view_camera[0]);

if round(enemy) == 1{spawned = obj_enemy;}
else
if round(enemy) == 2{spawned = obj_ice_man;}
else
if round(enemy) == 3{spawned = obj_kuenguer;}
else
if round(enemy) == 4{spawned = obj_bomber;}

// Verifica se as coordenadas estão fora da viewport
if (!point_in_rectangle(width, height, 
    viewport_x, viewport_y, 
    viewport_x + viewport_width, 
    viewport_y + viewport_height))
{
    if global.enemy_screen < global.enemy_limite
    {
			enemy_id = instance_create_layer(width, height, 2, spawned);
			global.enemy_screen += 1;
    }
}