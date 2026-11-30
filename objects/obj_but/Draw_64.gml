draw_set_font(deltarune);

scribble_anim_wave(10,500,0.08);
scribble_anim_rainbow(0.5,0.01);

scribble_font_set_default("deltarune");
var title = scribble("[wave][c_yellow]Delta Quest[/c_yellow][/wave]");

title.draw(title_x,title_y);
title.scale(6)

#region

draw_set_font(deltarune);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
if os_type == os_windows
{
var menu_size = array_length(opcoes);
for(var i = 0; i < menu_size; i ++)
{
	var _vgui = display_get_gui_width();
	var _hgui = display_get_gui_height();
	
	var _hstr = string_height("I");
	var _wstr = string_width(opcoes[i]);
	
	var x1 = _vgui / 2 - _wstr / 2;
	var y1 = (_hgui / 2 - 100) - _hstr / 2 + (_hstr * i) * 3;
	
	var x2 = _vgui / 2 + _wstr / 2;
	var y2 = (_hgui / 2 - 100) + _hstr / 2 + (_hstr * i) * 3;
	if(point_in_rectangle(_mx,_my,x1,y1,x2,y2))
	{
		esc = lerp(3, 3.5, 0.5);
		if(mouse_check_button(mb_left))
		{
			switch opcoes[i]
			{
				case opcoes[0]:
					room_goto(game_room);
					audio_stop_all();
					break;
				case opcoes[1]:
					show_message("not suported");
					break;
				case opcoes[2]:
					show_message("esc = pause \n z or k = shot \n arrow keys/wasd = move \n x or j = use calta shoes");
					break;
				case opcoes[3]:
					game_end();
					break;
			}
		}
	}
	else
	{
		esc = lerp(3, 3, 0.5);
	}
	draw_text_transformed_colour(_vgui / 2, (_hgui / 2 - 100) + (_hstr * i) * 3,opcoes[i],esc + 0.1,esc + 0.1,0,c_black,c_black,c_black,c_black,1);
	draw_text_transformed_colour(_vgui / 2, (_hgui / 2 - 100) + (_hstr * i) * 3,opcoes[i],esc,esc,0,c_teal,c_teal,c_silver,c_silver,1);
	
}

}
else if os_type == os_android
{
	draw_sprite_ext(Spr_start,0,300,300,2,2,0,c_white,1);
	virtual_key_add(200,500,300,500,mb_left);
	if mouse_check_button_pressed(mb_left)
	{
		room_goto(game_room);
		audio_stop_all();
	}
}
#endregion


draw_text_transformed(200,700,"Version 0.6.0 -- Feat LIP",2,2,0);