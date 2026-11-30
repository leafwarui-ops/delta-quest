if global.pause or global.status{image_speed = 0; exit}
else{
#region controls
if os_type == os_android
{
	if !instance_exists(obj_joystick)
	{
		instance_create_depth(0,0,0,obj_joystick);
	}
	scr_move_mobile();
}
else if os_type == os_windows || os_type == os_linux
{
	scr_move();
}


#endregion

Scr_dano();
//morte
if (global.life <= 0)
{sprite_index = spr_player_die; time_source_start(died);}
else
{

#region move

image_speed = 1;

var h_move = k_right - k_left;
hspd = 2 * h_move;	

var v_move = k_down - k_up;
vspd = 2 * v_move;


if global.run
{
	if k_run {hspd = 3 * h_move; vspd = 3 * v_move}
}

if global.move == 1{
if (!place_meeting(x + sign(hspd),y,obj_barrier))
{
	
}
if (!place_meeting(x,y + sign(vspd),obj_barrier))
{
	
}

//movimento horizontal

if (place_meeting(x + hspd,y,obj_barrier))
{
	hspd = 0;
}



//movimento vertical


if (place_meeting(x,y + vspd,obj_barrier))
{
	vspd = 0;
}


y += vspd;
x += hspd;

}
#region attack

if (k_z) and (attack == false)
{
	show_debug_message("pode atirar")
	alarm[0] = magic_cooldown;
	attack = true;
}
#endregion

if h_move != 0 and v_move != 0
{
	if h_move == -1 and v_move == -1
	{
		global.direction = "leftup";
		sprite_index = spr_player_up_idle;
	}
	else
	if h_move == 1 and v_move == -1
	{
		global.direction = "rightup";
		sprite_index = spr_player_up_idle;
	}
	else
	if h_move == -1 and v_move == 1
	{
		global.direction = "leftdown";
		sprite_index = spr_player_down_idle;
	}
	else
	{
		global.direction = "rightdown";
		sprite_index = spr_player_down_idle;
	}
	
}
else
if h_move != 0{
	sprite_index  = spr_player_side_idle;
	image_xscale = h_move;
	if sign(h_move) == -1 {global.direction = "left"; }
	else{global.direction = "right";}
}
else 
if v_move != 0
{
	if sign(v_move) == 1 {
		sprite_index = spr_player_down_idle; 
		global.direction = "down";
		}
	else{
		sprite_index = spr_player_up_idle;
		 global.direction = "up"
		}
}

if global.move == 0 and global.freze_t == false 
{alarm[1] = freze; image_blend = make_color_rgb(0,0,255); global.freze_t = true}

//dano

if global.dano == true and global.Iframe == false
{
	global.life -= global.damage;
	global.Iframe = true;
	audio_play_sound(S_hit,1,false);
	if global.life >= 1 
	{image_blend = make_color_rgb(255,0,0);}
	instance_create_depth(x,y,0,obj_screen_shake);
	alarm[1] = Iframe_time;
}

	
#endregion
}
}