function scr_save(){

		ini_open("save_data.sav");
		if global.points > global.high_score
		{
			
			ini_write_real("high_score","highscore",global.points);
		}
		if global.high_score >= 50000
			{
				ini_write_real("achivements","50.000 points",1);
			}
			else
			{
				ini_write_real("achivements","50.000 points",0);
			}
		ini_close();
}