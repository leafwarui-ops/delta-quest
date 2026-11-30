function scr_enemy_IA(point_increase){
	global.points += point_increase;
	if global.points == 300
	{global.enemy_ia = 2; global.limiter = 1;}
	else
	if global.points == 1500
	{global.enemy_ia = 3;global.limiter = 2;}
	else
	if global.points == 2500
	{global.enemy_ia = 4;global.limiter = 3;}
	else
	if global.points >= 3000 and global.points <= 3150
	{global.enemy_limite = 5; global.enemy_ia = 5;global.limiter = 4;
		}
	else
	if global.points >= 4000 and global.points < 5000
	{global.enemy_limite = 10; global.enemy_ia = 6;global.limiter = 4;
	if (global.i) { global.status = true; global.i = false;}
		}
	else
	if global.points >= 5000 and global.points < 6000
	{global.enemy_limite = 10; global.enemy_ia = 6;global.limiter = 4; global.i = true}
	else
	if global.points >= 6000 and global.points < 7000
	{global.enemy_limite = 12; global.enemy_ia = 6;global.limiter = 4;}
	else
	if global.points > 8000 and global.points < 10000
	{
	{global.enemy_limite = 12; global.enemy_ia = 6;global.limiter = 4;
	if (global.i) { global.status = true; global.i = false;}
		}
	}
	else
	if global.points >= 10000 and global.points < 15000
	{global.enemy_limite = 15; global.enemy_ia = 6;global.limiter = 4; global.i = true}
	else
	if global.points >= 15000
		{global.enemy_limite = 15; global.enemy_ia = 6;global.limiter = 4;
	if (global.i) { global.status = true; global.i = false;}
		}
	}