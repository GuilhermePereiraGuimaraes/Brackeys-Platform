y_speed += 0.1;
x_speed = 0;
var _speed_image = 0.8;

if (keyboard_check(ord("A")))
{
	x_speed = -1;
}
else if (keyboard_check(ord("D")))
{
	x_speed = 1;
}

if(place_meeting(x, y+1, obj_parent_ground))
{
	y_speed = 0;
	if(keyboard_check(vk_space))
	{
		y_speed = -2;
		
	}
}


if(x_speed != 0)
{
		image_xscale = sign(x_speed);
}


if(y_speed < 0 && not place_meeting(x, y+1, obj_parent_ground))
{
	sprite_index = spr_player_roll;
	_speed_image = 0.5;
}
else if(x_speed != 0 && place_meeting(x, y+1, obj_parent_ground))
{
	sprite_index = spr_player_run;
}
else
{
	sprite_index = spr_player_idle;
}


image_speed = _speed_image;
move_and_collide(x_speed, y_speed, obj_parent_ground);