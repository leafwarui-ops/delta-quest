if global.pause or global.status{
	if alarm[0] != 0{alarm[0]++}
	}
else{
#region tudo
if dir == "up"
{
	y -= spd;
}

if dir == "down"
{
	y += spd;
}

if dir == "left"
{
	x -= spd;
}

if dir == "right"
{
	x += spd;
}
#endregion
}