function scr_magic_hit(){
	global.magic_screen -= 1;
	instance_destroy(other);
}