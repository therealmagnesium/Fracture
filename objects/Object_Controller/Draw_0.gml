function DrawScreenWin()
{
	var win_text = "Congratulations!\nYou beat the game\nwith a score of " + string(self.total_score) + "!";
	var win_x = 100;
	var win_y = (50 + string_height(win_text) * 0.5) + sin(self.total_seconds * 2) * 20;
	draw_set_colour(c_yellow);
	draw_set_font(Font_Karmatic);
	draw_text(win_x, win_y, win_text);
		
	var subtext_x = win_x + 100;
	var subtext_y = win_y + string_height(win_text) + 50;
	var subtext = "Press any key to go back to the title screen";
	draw_set_colour(c_orange);
	draw_text_transformed(subtext_x, subtext_y, subtext, 0.5, 0.5, 0);
}

function DrawScreenTitle()
{
	var title_text = "Fracture";
	var title_x = (room_width - string_width(title_text)) * 0.5;
	var title_y = (50 + string_height(title_text) * 0.5) + sin(self.total_seconds * 2) * 20;
	draw_set_colour(c_purple);
	draw_set_font(Font_Karmatic);
	draw_text(title_x, title_y, title_text);
		
	var subtext = "Press any key to start!";
	var subtext_x = (room_width - string_width(subtext) * 0.5) * 0.5;
	var subtext_y = title_y + 75;
	draw_set_colour(c_teal);
	draw_text_transformed(subtext_x, subtext_y, subtext, 0.5, 0.5, 0);
}

function DrawScreenHelp()
{
	var help_text = "Help";
	var help_x = (room_width - string_width(help_text)) * 0.5;
	var help_y = 50;
	draw_set_colour(c_purple);
	draw_set_font(Font_Karmatic);
	draw_text(help_x, help_y, help_text);
	
	var turret_text = "Shoot these turrets with the 'Space' key,\nbut be careful 'cause they'll\ntry and shoot you back";
	var turret_x = 75;
	var turret_y = 125;
	var turret_scale = 3;
	draw_set_colour(c_white);
	draw_text_transformed(turret_x + 75, turret_y, turret_text, 0.4, 0.4, 0);
	draw_sprite_ext(Sprite_Turret, 0, turret_x, turret_y + sprite_get_height(Sprite_Turret) * turret_scale,
					turret_scale, turret_scale, 0, c_white, 1);
					
	var jump_text = "When you jump with the up arrow key,\n hit this and it'll give you an extra\njump in the air!";
	var jump_x = 75;
	var jump_y = turret_y + 75;
	var jump_scale = 3;
	draw_set_colour(c_white);
	draw_text_transformed(jump_x + 75, jump_y + sprite_get_height(Sprite_PowerUpDoubleJump) * 0.5, jump_text, 0.4, 0.4, 0);
	draw_sprite_ext(Sprite_PowerUpDoubleJump, 0, jump_x, jump_y + sprite_get_height(Sprite_PowerUpDoubleJump) * jump_scale * 0.5,
					jump_scale, jump_scale, 0, c_white, 1);
					
	var portal_text = "Move around with the arrow keys\nsprint with the 'shift' key\nonce you hit this you'll move onto the next level";
	var portal_x = 75;
	var portal_y = jump_y + 75;
	var portal_scale = 3;
	draw_set_colour(c_white);
	draw_text_transformed(portal_x + 75, portal_y + sprite_get_height(Sprite_Portal) * portal_scale * 0.5, portal_text, 0.4, 0.4, 0);
	draw_sprite_ext(Sprite_Portal, 0, portal_x, portal_y + sprite_get_height(Sprite_Portal) * portal_scale,
					portal_scale, portal_scale, 0, c_white, 1);
					
	var crate_text = "This is a crate\nyou can push or pull it by\nholding the 'F' key while next to it";
	var crate_x = 75;
	var crate_y = portal_y + 75;
	var crate_scale = 2;
	draw_set_colour(c_white);
	draw_text_transformed(crate_x + 75, crate_y + sprite_get_height(Sprite_Crate) * 0.5 * crate_scale, crate_text, 0.4, 0.4, 0);
	draw_sprite_ext(Sprite_Crate, 0, crate_x - sprite_get_width(Sprite_Crate) * crate_scale * 0.5,
					crate_y + sprite_get_height(Sprite_Crate) * crate_scale * 0.5,
					crate_scale, crate_scale, 0, c_white, 1);
}

function DrawScreenGame()
{
	var health_x = Object_Camera.view_x + 10;
	var health_y = Object_Camera.view_y + 10;
	var health_scale = 0.25;
	var health_text = "Health";
	draw_set_font(Font_Arcade);
	draw_set_colour(c_yellow);
	draw_text_transformed(health_x, health_y, health_text, health_scale, health_scale, 0);
	
	var healthbar_x = health_x + string_width(health_text) * health_scale * 1.1;
	var healthbar_y = health_y + string_height(health_text) * health_scale * 0.25;
	var healthbar_width = 50;
	var healthbar_height = string_height(health_text) * health_scale * 0.5;
	draw_healthbar(healthbar_x, healthbar_y, healthbar_x + healthbar_width, healthbar_y + healthbar_height, 
					Object_Player.total_health, c_black, c_red, c_green, -1, true, true);
					
					
	var score_text = string_replace_all(string_format(self.total_score, self.total_score < 999999 ? 6 : 7, 0), " ", "0");
	var score_scale = 0.25;
	var score_x = (Object_Camera.view_x + Object_Camera.view_width) - (string_width(score_text) * score_scale + 10);
	var score_y = Object_Camera.view_y + 10;
	draw_set_font(Font_Arcade);
	draw_set_colour(c_yellow);
	draw_text_transformed(score_x, score_y, score_text, score_scale, score_scale, 0);
}

switch (room)
{
	case Room_Win:
		DrawScreenWin();
		break;
	
	case Room_Title:
		DrawScreenTitle();
		break;
		
	case Room_Help:
		DrawScreenHelp();
		break;
	
	default:
		DrawScreenGame();
		break;
}