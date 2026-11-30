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
#region tudo
image_speed = 1;
move_towards_point(target.x,target.y,spd);
scr_enemy_side(spr_bomber_down,spr_bomber_side,spr_bomber_up,target);
if point_distance(x,y,target.x,target.y) <= 150 and time_start == false
{
		alarm[0] = timer;
		time_start = true;
}
#endregion 
}