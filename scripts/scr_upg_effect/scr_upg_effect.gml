function scr_upg_effect(item1){
switch(item1)
	{
	case 1:
		if mouse_check_button_pressed(mb_any)
		{
		global.life = 5; 
		global.life_max = 5;
		global.upg_ani = true;
		global.upg_spr = spr_life_up;
		global.upg_get = "Life up";
		global.status = false;
		if global.location.fi{
			array_delete(global.obt,0,1);
			global.location.fi = false;
			}
		break;
		}
		case 2:
		if mouse_check_button_pressed(mb_any)
		{
			global.run = true;
			global.upg_get = "Calta Shoes";
			global.upg_spr = spr_calta_shoes;
			global.upg_ani = true;
			global.status = false;
			if global.location.se{
			array_delete(global.obt,0,1);
			global.location.se = false;
			}
			break;
		}
		case 3:
		if mouse_check_button_pressed(mb_any)
		{
			global.shot = 2;
			global.upg_get = "Triple Shot";
			global.magic_limit = 3;
			global.upg_ani = true;
			global.status = false;
			global.upg_spr = spr_triple_shot;
			if global.location.th{
			array_delete(global.obt,0,1);
			global.location.th = false;
			}
			break;
		}
		case 4:
		if mouse_check_button_pressed(mb_any)
		{
			global.magic_tam = 2;
			global.upg_get = "Big Shot";
			global.upg_ani = true;
			global.upg_spr = spr_big_shot;
			global.status = false;
			if global.location.fh{
			array_delete(global.obt,0,1);
			global.location.fh = false;
			}
			break;
		}
		case 5:
		if mouse_check_button_pressed(mb_any)
		{
			obj_player.magic_cooldown = 10;
			global.magic_limit = 7;
			global.upg_get = "Max Shot";
			global.upg_ani = true;
			global.upg_spr = spr_max_shot;
			global.status = false;
			if global.location.fh{
			array_delete(global.obt,0,1);
			global.location.ffh = false;
			}
			break;
		}
	instance_destroy();
}
}