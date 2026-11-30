attack = false;
if (global.magic_screen <= global.magic_limit)
{
	if global.shot == 1
	{
	switch(global.direction)
	{
	case "left":
		instance_create_depth(x - 12,y,0,obj_magic);
		break;
	case "right":
		instance_create_depth(x + 12,y,0,obj_magic);
		break;
	case "down":
		instance_create_depth(x,y + 12,0,obj_magic);
		break;
	case "up":
		instance_create_depth(x,y - 12,0,obj_magic);
		break;
	case "leftup":
		instance_create_depth(x - 12,y - 12,0,obj_magic);
		break;
	case "rightup":
		instance_create_depth(x + 12,y - 12,0,obj_magic);
		break;
	case "leftdown":
		instance_create_depth(x - 12,y + 12,0,obj_magic);
		break;
	case "rightdown":
		instance_create_depth(x + 12,y + 12,0,obj_magic);
		break;
	}
	}
	if global.shot == 2
	{
		switch(global.direction)
	{
		case "left":
			instance_create_depth(x - 12,y,0,obj_magic);
			instance_create_depth(x - 12,y + 12,0,obj_magic);
			instance_create_depth(x - 12,y - 12,0,obj_magic);
			break;
		case "right":
			instance_create_depth(x + 12,y,0,obj_magic);
			instance_create_depth(x + 12,y + 12,0,obj_magic);
			instance_create_depth(x + 12,y - 12,0,obj_magic);
			break;
		case "down":
			instance_create_depth(x,y + 12,0,obj_magic);
			instance_create_depth(x + 12,y + 12,0,obj_magic);
			instance_create_depth(x - 12,y + 12,0,obj_magic);
			break;
		case "up":
			instance_create_depth(x,y - 12,0,obj_magic);
			instance_create_depth(x + 12,y - 12,0,obj_magic);
			instance_create_depth(x - 12,y - 12,0,obj_magic);
			break;
		case "leftup":
			instance_create_depth(x - 12, y - 12, 0, obj_magic);
			instance_create_depth(x - 24, y - 12, 0, obj_magic);
			instance_create_depth(x - 12, y - 24, 0, obj_magic);
			break;

		case "rightup":
			instance_create_depth(x + 12, y - 12, 0, obj_magic);
			instance_create_depth(x + 24, y - 12, 0, obj_magic);
			instance_create_depth(x + 12, y - 24, 0, obj_magic);
			break;

		case "leftdown":
			instance_create_depth(x - 12, y + 12, 0, obj_magic);
			instance_create_depth(x - 24, y + 12, 0, obj_magic);
			instance_create_depth(x - 12, y + 24, 0, obj_magic); 
			break;

		case "rightdown":
			instance_create_depth(x + 12, y + 12, 0, obj_magic);
			instance_create_depth(x + 24, y + 12, 0, obj_magic);
			instance_create_depth(x + 12, y + 24, 0, obj_magic);
			break;
	}
}
}