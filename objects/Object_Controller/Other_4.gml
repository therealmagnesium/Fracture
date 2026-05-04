switch (room)
{
	case Room_Win:
	case Room_Title:
	case Room_Help:
		break;
	
	default:
		self.alarm[0] = 180;
		self.hide_restart_text = false;
		self.restart_text_alpha = 1;
		break;
}