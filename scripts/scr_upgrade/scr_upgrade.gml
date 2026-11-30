function scr_upgrade(item1){
draw_set_halign(fa_center); 

var _centro_x = display_get_gui_width() / 2;
var _centro_y = display_get_gui_height() / 2;
var _escala = 4;

switch(item1)
{
    case 1:
        draw_sprite_ext(spr_life_up, 0, _centro_x, _centro_y, _escala, _escala, 0, c_white, 1);
        draw_text_transformed_color(_centro_x, _centro_y + 50, "Life Upgrade", _escala, _escala, 0, c_black, c_black, c_white, c_white, 1);
        break;

    case 2:
        draw_sprite_ext(spr_calta_shoes, 0, _centro_x, _centro_y, _escala, _escala, 0, c_white, 1);
        draw_text_transformed_color(_centro_x, _centro_y + 50, "Calta Shoes", _escala, _escala, 0, c_black, c_black, c_white, c_white, 1);
        break;

    case 3:
        draw_sprite_ext(spr_triple_shot, 0, _centro_x, _centro_y, _escala, _escala, 0, c_white, 1);
        draw_text_transformed_color(_centro_x, _centro_y + 50, "New Shot", _escala, _escala, 0, c_black, c_black, c_white, c_white, 1);
        break;
	
	case 4:
        draw_sprite_ext(spr_big_shot, 0, _centro_x, _centro_y, _escala, _escala, 0, c_white, 1);
        draw_text_transformed_color(_centro_x, _centro_y + 50, "Big Shot", _escala, _escala, 0, c_black, c_black, c_white, c_white, 1);
        break;
	
	case 5:
        draw_sprite_ext(spr_max_shot, 0, _centro_x, _centro_y, _escala, _escala, 0, c_white, 1);
        draw_text_transformed_color(_centro_x, _centro_y + 50, "Max Shot", _escala, _escala, 0, c_black, c_black, c_white, c_white, 1);
        break;
}

draw_set_halign(fa_left);
}