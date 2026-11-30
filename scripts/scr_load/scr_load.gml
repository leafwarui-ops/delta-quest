function scr_load(){
if(file_exists("save_data.sav"))
{
	ini_open("save_data.sav");
	global.high_score = ini_read_real("high_score","highscore",global.high_score);
	global.conq.pfive = ini_read_real("achivements","50.000 points",0);
	ini_close();
}
}