scr_magic_hit()
if life == 1{
instance_destroy();
scr_enemy_IA(200);
audio_play_sound(S_enemy_death,2,false);
global.enemy_screen -=1;
scr_magic_hit()
}
else
{
	life -= 1;
	image_alpha = make_color_rgb(255,0,0);
	audio_play_sound(S_hit,2,false);
}