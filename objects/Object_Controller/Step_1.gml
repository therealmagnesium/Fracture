self.total_seconds += delta_time / 1000000;
InputManager_Update();

if (keyboard_check_pressed(ord("R")))
	room_restart();
	
if (keyboard_check_pressed(ord("N")))
{
	if (room != room_last)
		room_goto_next();
	else
		room_goto(Room_Title);
}
	
if (keyboard_check_pressed(vk_anykey) && !keyboard_check_pressed(vk_f11) && room == Room_Title)
{
	room_goto(Room_Level1);
	audio_play_sound(Sound_LevelClear, 10, false);	
}
	
if (keyboard_check_pressed(vk_anykey) && !keyboard_check_pressed(vk_f11) && room == Room_Win)
{
	room_goto(Room_Title);
	self.total_score = 0;
}
	
Playlist_Update();