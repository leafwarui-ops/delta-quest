function Scr_dano(){
	if place_meeting(x,y,obj_enemy) or 
	place_meeting(x,y,obj_fogo) or 
	place_meeting(x,y,obj_ice_man) or
	place_meeting(x,y,obj_bomber) or
	place_meeting(x,y,obj_kuenguer) or
	place_meeting(x,y,obj_kuenguer_head)
	{
		global.damage = 1;
		global.dano = true
	}
	else if place_meeting(x,y,obj_explosion)
	{
		global.damage = 2;
		global.dano = true
	}
	else
	{
		global.dano = false;
		global.Iframe = false;
	}

	
	if place_meeting(x,y,obj_ice) and global.Iframe == false
	{
		global.move = 0;
	}
}