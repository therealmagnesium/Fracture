global.playlist_data = 
{
	tracks: [
		Music_ILoveMy8BitConsole,
		Music_BestGameConsole,
		Music_FunWithMy8BitGame,
		Music_My8BitHero,
		Music_TheConsoleOfMyDreams,
		Music_TheReturnOfThe8BitEra,
		Music_TheReturnOf8BitGames,
		Music_ArcadeBeat
	],
	track_current: 0
}

function Playlist_Start()
{
	var index = global.playlist_data.track_current;
	var intro_audio = global.playlist_data.tracks[index]
	if (!audio_is_playing(intro_audio))
		audio_play_sound(intro_audio, 9, false);
}

function Playlist_Next() 
{
	audio_stop_sound(global.playlist_data.tracks[global.playlist_data.track_current]);
	global.playlist_data.track_current = (global.playlist_data.track_current + 1) % array_length(global.playlist_data.tracks); 
	audio_play_sound(global.playlist_data.tracks[global.playlist_data.track_current], 9, false);
}

function Playlist_Previous() 
{
	audio_stop_sound(global.playlist_data.tracks[global.playlist_data.track_current]);
	
	global.playlist_data.track_current--;
	if (global.playlist_data.track_current < 0)
		global.playlist_data.track_current = array_length(global.playlist_data.tracks) - 1;
	
	audio_play_sound(global.playlist_data.tracks[global.playlist_data.track_current], 9, false);
}

function Playlist_PlayWinTrack()
{
	var index = global.playlist_data.track_current;
	var current_track = global.playlist_data.tracks[index];
	var win_track_index = array_length(global.playlist_data.tracks) - 1;
	var win_track = global.playlist_data.tracks[win_track_index];
	if (audio_is_playing(win_track))
		return;
	
	audio_stop_sound(current_track);
	global.playlist_data.track_current = win_track_index;
	audio_play_sound(win_track, 9, false);
	
}

function Playlist_Update() 
{
	var current_index = global.playlist_data.track_current;
	var current_audio = global.playlist_data.tracks[current_index];
	
	if (!audio_is_playing(current_audio))
	{
		Playlist_Next();
		
		var next_index = global.playlist_data.track_current;
		var next_audio = global.playlist_data.tracks[next_index];
		audio_play_sound(next_audio, 9, false);
	}
	
	if (Input.key_playlist_next_pressed)
		Playlist_Next();
		
	if (Input.key_playlist_prev_pressed)
		Playlist_Previous();
		
	if (room == Room_Win)
		Playlist_PlayWinTrack();
}

function Playlist_CurrentTrackToString()
{
	var name = "";
	var current_track = global.playlist_data.tracks[global.playlist_data.track_current];
	
	switch (current_track)
	{
		case Music_ILoveMy8BitConsole:
			name = "djartmusic - I Love My 8-Bit Console";
			break;
		case Music_BestGameConsole:
			name = "djartmusic - Best Game Console";
			break;
		case Music_FunWithMy8BitGame:
			name = "djartmusic - Fun With My 8-Bit Game";
			break;
		case Music_My8BitHero:
			name = "djartmusic - My 8-Bit Hero";
			break;
		case Music_TheConsoleOfMyDreams:
			name = "djartmusic - The Console of My Dreams";
			break;
		case Music_TheReturnOfThe8BitEra:
			name = "djartmusic - The Return of the 8-Bit Era";
			break;
		case Music_TheReturnOf8BitGames:
			name = "djartmusic - The Return of 8-Bit Games";
			break;
		case Music_ArcadeBeat:
			name = "nocopyrightsound633 - Arcade Beat";
			break;
		default:
			break;
	}
	
	return name;
}

function Playlist_Draw()
{
	draw_set_font(Font_Arcade);
	draw_set_colour(c_white);
	
	var current_track_text = Playlist_CurrentTrackToString();
	var track_text = "(C) < " + current_track_text + " > (V)";
	var track_scale = 0.2;
	var track_width = string_width(track_text) * track_scale;
	var track_height = string_height(track_text) * track_scale;
	var track_x = (display_get_gui_width() - track_width) * 0.5;
	var track_y = display_get_gui_height() - track_height * 1.2;
	draw_text_transformed(track_x, track_y, track_text, track_scale, track_scale, 0);
}

#macro Playlist global.playlist_data