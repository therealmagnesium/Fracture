audio_play_sound(Sound_ButtonClick, 10, false);

if (room == Room_Help)
	room_goto(Room_Title);
else
	game_end();
