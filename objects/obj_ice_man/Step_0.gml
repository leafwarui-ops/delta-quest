if global.pause or global.status
{
	image_speed = 0;
	move_towards_point(target.x,target.y,0);
	if alarm[0] != -1
	{
		alarm[0]++;
	}
	exit;
	}
else{
image_speed = 1;
scr_enemy_side(spr_ice_man_down,spr_ice_man_side,spr_ice_man_up,target);
move_towards_point(target.x,target.y,spd);
scr_explosion();
}