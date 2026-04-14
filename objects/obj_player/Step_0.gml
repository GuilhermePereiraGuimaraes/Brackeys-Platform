y_speed += 0.1;
x_speed = 0;
var _run_speed = 1.3;
var _speed_image = 0.8;
var _no_chao = place_meeting(x, y+1, obj_parent_ground);

if (keyboard_check(ord("A")))
{
	x_speed = -1 * _run_speed;
}
else if (keyboard_check(ord("D")))
{
	x_speed = 1 * _run_speed;
}

if(_no_chao)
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


if(not _no_chao)
{
	sprite_index = spr_player_jump;
}
else{
	if(x_speed != 0)
	{
		sprite_index = spr_player_run;
	}
	else
	{
		sprite_index = spr_player_idle;
	}
}


image_speed = _speed_image;
move_and_collide(x_speed, y_speed, obj_parent_ground);