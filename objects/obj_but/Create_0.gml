title_x = 250;
title_y = 30;
global.high_score = 0;
if os_type == os_windows
{
opcoes = ["Start","achievements","controls","exit"];
esc = 3;
}
else if os_type == os_android
{
	opcoes = ["Start","achievements"];
	esc = 8;
}

global.conq = {"pfive":0};
scr_load();

draw_self();
