
alarm[0] = 120;
spd = 2;

dir = 0;

target = obj_player;
var ene_dir = point_direction(x,y,target.x,target.y);

if ene_dir >= 45 && ene_dir < 135
{
	//cima
	dir = "up";
}
else
if ene_dir >= 135 && ene_dir < 225
{
	//lado direito
	dir = "left";
}
else
if ene_dir >= 225 && ene_dir < 315
{

	//baixo
	dir = "down";
}
else	
{
	//lado esquerdo
	dir = "right";
}
