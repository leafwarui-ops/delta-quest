instance_destroy();
audio_play_sound(S_heart_pickup,2,false);
if global.life < global.life_max
{
	global.life += 1;
}
