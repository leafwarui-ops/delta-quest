if global.pause or global.status
{
	self.image_speed = 0;
	move_towards_point(target.x,target.y,0);
}
else
{
	scr_explosion();
	if alarm_tiro_sei == false{
		if pode {
		scr_ice_move(tiro)
		alarm_tiro_sei = true;
		}
	}
	if life <= 0 {instance_destroy(self);}
	if head_on = true
	{
		self.image_speed = 1;
		self.sprite_index = spr_kuenguer;
		move_towards_point(target.x,target.y,spd);
	}
	else
	{
		self.image_speed = 0;
		move_towards_point(target.x,target.y,0);
	}
}