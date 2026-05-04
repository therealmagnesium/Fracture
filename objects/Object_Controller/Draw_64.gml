function DrawRestartText()
{
	if (self.restart_text_alpha <= 0)
		return;
	
	if (self.hide_restart_text)
		self.restart_text_alpha -= 0.005;
		
	draw_set_font(Font_Karmatic);
	draw_set_colour(c_white);
	
	var text = "Press the 'R' key\nto restart at any time";
	var text_scale = 0.75;
	var text_width = string_width(text) * text_scale;
	var text_height = string_height(text) * text_scale;
	var text_x = (display_get_gui_width() - text_width) * 0.5;
	var text_y = (display_get_gui_height() - text_height) * 0.5;

	draw_text_transformed_colour(text_x, text_y, text, text_scale, text_scale, 0,
								c_white, c_white, c_white, c_white, self.restart_text_alpha);
}

switch (room)
{
	case Room_Win:
	case Room_Title:
	case Room_Help:
		break;
		
	default:
		DrawRestartText();
		Playlist_Draw();
}