if (keyboard_check_pressed(vk_f11))
	window_set_fullscreen(!window_get_fullscreen());

if (!instance_exists(Object_Player))
	exit;
	
self.view_width = camera_get_view_width(view_camera[0]);
self.view_height = camera_get_view_height(view_camera[0]);

self.view_x = Object_Player.x - self.view_width * 0.5;
self.view_y = Object_Player.y - self.view_height * 0.5;

self.view_x = clamp(self.view_x, 0, room_width - self.view_width);
self.view_y = clamp(self.view_y, 0, room_height - self.view_height);
self.lerped_y += (self.view_y - self.lerped_y) * self.lerp_speed;
self.view_y = self.lerped_y;

camera_set_view_pos(view_camera[0], self.view_x, self.view_y);