scribble_font_set_default("deltarune");

draw_set_font(deltarune);

var gameover = scribble("[c_red]Game over[/c_red]");

gameover.draw((1000 / 2) - 250,100)
gameover.scale(6);
gameover.outline(c_black);

scr_load();
if global.points > global.high_score
{scr_save(); scr_load();}

//draw_text_transformed_color(240 / 2,100,"Game over",6,6,0,red,red,c_white,c_white,1);
draw_text_transformed_color((1000 / 2) - 250,200,"Points:" + string(global.points),6,6,0,c_yellow,c_yellow,c_white,c_white,1);
draw_text_transformed_color((1000 / 2) - 250,300,"High Score:\n" + string(global.high_score),6,6,0,c_yellow,c_yellow,c_white,c_white,1);
if global.conq.pfive == 1 and global.conq_get.pfive
{
	draw_text_transformed_color((1000 / 2) - 400,200,"Conquista obtida: \n get 50.000 points",2,2,0,c_white,c_white,c_black,c_black,1);
}
#region
if os_type == os_windows
{
draw_set_font(deltarune);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var menu_size = array_length(opcoes);
for(var i = 0; i < menu_size; i ++)
{
	var _vgui = display_get_gui_width();
	var _hgui = display_get_gui_height();
	
	var _hstr = string_height("I");
	var _wstr = string_width(opcoes[i]);
	
	var x1 = _vgui / 2 - _wstr / 2;
	var y1 = (_hgui / 2 + 200) - _hstr / 2 + (_hstr * i) * 5;
	
	var x2 = _vgui / 2 + _wstr / 2;
	var y2 = (_hgui / 2 + 200) + _hstr / 2 + (_hstr * i) * 5;
	if(point_in_rectangle(_mx,_my,x1,y1,x2,y2))
	{
		esc = lerp(5, 5.5, 0.5);
		if(mouse_check_button(mb_left))
		{
			switch opcoes[i]
			{
				case opcoes[0]:
					room_goto(game_room);
					audio_play_sound(global.music,1,true);
					global.points = 0;
					break;
			}
		}
	}
	else
	{
		esc = lerp(5, 5, 0.5);
	}
	draw_text_transformed_color(_vgui / 2, (_hgui / 2 + 200) + (_hstr * i) * 5,opcoes[i],esc,esc,0,c_yellow,c_yellow,c_red,c_red,1);
}
draw_set_font(-1);
draw_set_halign(-1);
draw_set_valign(-1);
}
else
{
	draw_sprite_ext(Spr_restart,0,300,500,2,2,0,c_white,1);
	virtual_key_add(300,500,300,500,mb_left);
	if mouse_check_button_pressed(mb_left)
	{
		room_goto(game_room);
		audio_play_sound(global.music,1,true);
		global.points = 0;
	}
	
}
#endregion



draw_set_valign(-1);
draw_set_halign(-1);