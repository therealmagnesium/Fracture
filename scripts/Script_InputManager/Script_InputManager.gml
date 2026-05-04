global.input_data = 
{
	key_shoot: false,
	key_right: false,
	key_left: false,
	key_jump: false,
	key_sprint: false,
	key_crouch: false,
	key_interact: false,
	key_jump_pressed: false,
	key_playlist_next_pressed: false,
	key_playlist_prev_pressed: false
}

function InputManager_Update()
{
	global.input_data.key_shoot = keyboard_check(vk_space);
	global.input_data.key_right = keyboard_check(vk_right);
	global.input_data.key_left = keyboard_check(vk_left);
	global.input_data.key_jump = keyboard_check(vk_up);
	global.input_data.key_sprint = keyboard_check(vk_shift);
	global.input_data.key_crouch = keyboard_check(vk_down);
	global.input_data.key_interact = keyboard_check(ord("F"));
	global.input_data.key_jump_pressed = keyboard_check_pressed(vk_up);
	global.input_data.key_playlist_next_pressed = keyboard_check_pressed(ord("V"));
	global.input_data.key_playlist_prev_pressed = keyboard_check_pressed(ord("C"));
}

#macro Input global.input_data