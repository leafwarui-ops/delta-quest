scr_enemy_drop();
audio_play_sound(S_enemy_death,2,false);
scr_enemy_IA(50);
global.enemy_screen -= 1;