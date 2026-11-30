function scr_enemy_move(tiro){
if move_in == 1
{
	move_towards_point(target.x,target.y,spd);
}

if global.enemy_ia == 1
{
	if point_distance(x,y,target.x,target.y) <= 200
	{
		move_in = 1;
	}
}
else
if global.enemy_ia == 2 
{
	move_in = 1;
}
else
if global.enemy_ia == 3 or global.enemy_ia == 4
{
	move_in = 1;
	if alarm[0] == -1
	{alarm[0] = tiro;}
}
else
if  global.enemy_ia >= 5
{
	move_in = 1;
	tiro = random_range(30,60);
	if alarm[0] == -1
	{alarm[0] = tiro;}
}

}