hspd = 2;
vspd = 2;
dig = 1;
global.run = false;

global.obt = [1,2,3,4,5];
global.location = {"fi":true,"se":true,"th":true,"fh":true,"ffh":true};

global.move = 1;
freze = 30;
global.freze_t = false;

r_width = view_get_xport(0);

global.magic_screen = 0;
global.magic_limit = 5;
magic_cooldown = 15;
attack = false;
global.shot = 1;
global.magic_tam = 1;

Iframe_time = 60;
global.Iframe = false;

global.direction = "down";

global.life = 3;
global.life_max = 3;
global.vivo = true;

function room_change()
{
	room_goto_next();
	audio_pause_sound(global.music)
}

died = time_source_create(time_source_units_frames,30,time_source_units_frames,room_change);

global.explosion_hit = false;