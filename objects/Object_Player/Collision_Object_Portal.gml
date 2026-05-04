if (room != Room_Level3)
{
	audio_play_sound(Sound_LevelClear, 10, false);
	room_goto_next();	
}
else
{
	room_goto(Room_Win);
	audio_play_sound(Sound_LevelClear, 10, false);
	Playlist_PlayWinTrack();
}