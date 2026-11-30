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
scr_enemy_side(spr_ene_up,spr_ene_side,spr_ene_down,target);
scr_enemy_move(tiro);
scr_explosion();
}



