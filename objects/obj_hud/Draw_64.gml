draw_set_font(deltarune);
draw_set_valign(-1);
draw_set_halign(-1);

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();


draw_text_transformed_color(25, 50, "Points: " + string(global.points), 4, 4, 0, c_yellow, c_yellow, c_white, c_white, 1);

draw_rectangle_colour(20, 15, global.life * 100 + 5, 50 + 5, c_black, c_black, c_black, c_black, c_black);
draw_rectangle_colour(25, 20, global.life * 100, 50, c_red, c_red, c_red, c_red, c_black);
draw_text_transformed_color(40, 15, string(global.life) + "/" + string(global.life_max), 3, 3, 0, c_black, c_black, c_white, c_white, 1);


//Controles Virtuais
if (os_type == os_android)
{
    // Botão Z 
    draw_sprite_ext(spr_z, 0, _gw - 250, _gh - 150, 2, 2, 0, c_white, 1);
    // Botão X 
    draw_sprite_ext(spr_x, 0, _gw - 100, _gh - 250, 2, 2, 0, c_white, 1);
    
    // Botão de Pause
    draw_sprite_ext(spr_pause, 0, _gw - 100, 80, 2, 2, 0, c_white, 1);
}


// 3. Tela de Pause
if (global.pause)
{
    // Alinha o texto perfeitamente no centro da tela
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    // Corrigido: Usando o centro real da GUI (_gw / 2 e _gh / 2) em vez de room_width
    draw_text_transformed_color(_gw / 2, _gh / 2, "Game paused", 4, 4, 0, c_black, c_black, c_white, c_white, 1);
    
    // Reseta o alinhamento padrão para não quebrar os outros textos
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
} 


// 4. Animação de Upgrade
if (global.upg_ani)
{
    draw_sprite_ext(global.upg_spr, 0, 40, 140, 4, 4, 0, c_white, 1);
    draw_text_transformed_color(80, 120, global.upg_get, 4, 4, 0, c_black, c_black, c_white, c_white, 1);
    alarm[0] = 200;
}