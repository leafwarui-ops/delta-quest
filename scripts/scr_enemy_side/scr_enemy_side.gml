function scr_enemy_side(up,side,down,target){
var ene_dir = point_direction(x,y,target.x,target.y);

if ene_dir >= 45 && ene_dir < 135
{
	//cima
	sprite_index = up;
}
else
if ene_dir >= 135 && ene_dir < 225
{
	//lado direito
	sprite_index = side;
	image_xscale = -1;
}
else
if ene_dir >= 225 && ene_dir < 315
{

	//baixo
	sprite_index = down;
}
else	
{
	//lado esquerdo
	sprite_index = side;
	image_xscale = 1;
}
}