if !instance_exists(dono) or dono.life <= 0
//verifica a vida do inimigo que criou a cabeca
{
	instance_destroy();
}

if global.pause or global.status // se o jogo estiver pausado
{if alarm[0] != 0{alarm[0]++}move_towards_point(obj_kuenguer.x,obj_kuenguer.y,0);}
//se o jogo não estiver pausado
else{
#region tudo
if attack == 1 //codigo que persegue o jogador
{
	image_angle += 5;
	move_towards_point(target.x,target.y,spd);
	if place_meeting(x,y,target){attack = 0}
}
else{
if attack == 0 and instance_exists(dono)//codigo que volta para o inimigo
{
	 move_towards_point(dono.x,dono.y,spd);
	 image_angle -= 5;
	 
	 if place_meeting(x,y,dono)
	 //verifica se a cabeça voltou pro inimigo
	 {
		 scr_magic_hit();
		 instance_destroy();
		
		 obj_kuenguer.head_on = true;
		 obj_kuenguer.pode = true
		 }
}
else
{instance_destroy();}
}
#endregion
}