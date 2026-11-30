if keyboard_check(ord("X")) and global.run || keyboard_check(ord("L")) and global.run
{
	spd = 4;
}
else
{
	spd = 3;
}
if global.pause or global.status{if alarm[0] != 0{alarm[0]++}}
else{
if state = "down"{y += spd}
if state = "up"{y -= spd}
if state = "left"{x -= spd}
if state = "right"{x += spd}
if state = "leftdown"{x -= spd;y += spd}
if state = "rightup"{x += spd;y -= spd}
if state = "leftup"{x -= spd;y -= spd}
if state = "rightdown"{x += spd;y += spd}

image_angle += 1;
}