function scr_enemy_drop(){
rng = floor(random_range(1,5));

if  (rng == 1)
{
	instance_create_depth(x,y,0,obj_Life);
}
}