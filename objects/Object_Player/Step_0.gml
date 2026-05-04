function HandleCollisions(is_horizontal)
{
	var subpixel = 0.5;
	if (is_horizontal)
	{
		if (place_meeting(self.x + self.velocity_x, self.y, [Object_Wall, Object_Crate]))
		{
			var pixel_check = subpixel * sign(self.velocity_x);
			while (!place_meeting(self.x + pixel_check, self.y, [Object_Wall, Object_Crate]))
				self.x += pixel_check;	
	
			self.velocity_x = 0;
		}
		return;
	}
	
	var ground_check = place_meeting(self.x, self.y + 1, [Object_Wall, Object_Crate]);
	if (self.velocity_y >= 0 && ground_check)
		self.is_grounded = true;
	else
		self.is_grounded = false;
	
	if (place_meeting(self.x, self.y + self.velocity_y, [Object_Wall, Object_Crate]))
	{
		var pixel_check = subpixel * sign(self.velocity_y);
		while (!place_meeting(self.x, self.y + pixel_check, [Object_Wall, Object_Crate]))
			self.y += pixel_check;
		
		if (self.velocity_y < 0)
			self.jump_hold_timer = 0;
			
		if (self.velocity_y > 0)
			self.max_jumps = 1;
		
		self.velocity_y = 0;
	}
}

function HandleCrateInteraction()
{
	if (!Input.key_interact)
	{
		self.grabbed_crate = noone;
		self.crate_grab_direction = 0;
		self.can_sprint = true;
		return;
	}
		
	var crate = instance_place(self.x + self.face, self.y, Object_Crate);
	if (crate != noone)
	{
		self.grabbed_crate = crate;
		self.crate_grab_direction = self.face;
	}
	
	if (self.grabbed_crate == noone || !instance_exists(Object_Crate))
	{
		self.can_sprint = true;
		return;	
	}
		
	var subpixel = 0.5;
	var pixel_check = subpixel * sign(self.velocity_x);
	var is_pushing = self.velocity_x != 0 && sign(self.velocity_x) == self.crate_grab_direction;
	self.can_sprint = false;
	
	if (is_pushing)
	{
		with (self.grabbed_crate)
		{
			if (place_meeting(self.x + other.velocity_x, self.y, [Object_Wall, Object_Crate]))
	            while (!place_meeting(self.x + pixel_check, self.y, [Object_Wall, Object_Crate]))
	                self.x += pixel_check;
	        else
	            self.x += other.velocity_x;
		}		
	}
}

function MoveAndCollide()
{
	// Handle horizontal movement and collisions
	var face_direction = Input.key_right - Input.key_left;
	self.move_direction = (self.is_grounded && (Input.key_shoot || Input.key_crouch)) ? 0 : face_direction;
	if (face_direction != 0)
	    self.face = face_direction;

	self.move_speed = Input.key_sprint && self.can_sprint ? self.run_speed : self.walk_speed;
	self.velocity_x = self.move_direction * self.move_speed;

	HandleCrateInteraction();
	var is_pulling_crate = self.grabbed_crate != noone && instance_exists(self.grabbed_crate)
	                        && self.velocity_x != 0 && sign(self.velocity_x) == -self.crate_grab_direction;

	HandleCollisions(true);
	var old_x = self.x;
	self.x += self.velocity_x;

	if (is_pulling_crate)
		self.grabbed_crate.x += self.x - old_x;

	// Handle vertical movement and collisions
	self.velocity_y += self.custom_gravity;
	if (self.velocity_y > self.terminal_velocity)
		self.velocity_y = self.terminal_velocity;

	// Handle jump buffering
	if (Input.key_jump_pressed)
		self.jump_buffer_timer = self.jump_buffer_frames;

	if (self.jump_buffer_timer > 0)
	{
		self.is_jump_buffered = true;
		self.jump_buffer_timer--;
		self.jump_buffer_timer = clamp(self.jump_buffer_timer, 0, self.jump_buffer_frames);
	}
	else
		self.is_jump_buffered = false;
	
	if (self.is_grounded)
	{
		self.jump_count = 0;
		self.jump_hold_timer = 0;	
	}
	else if (self.jump_count == 0)
		self.jump_count = 1;
	
	if (self.is_jump_buffered && self.jump_count < self.max_jumps)
	{
		self.is_jump_buffered = false;
		self.jump_buffer_timer = 0;
		self.jump_count++;
		self.jump_hold_timer = self.jump_hold_frames;
	}

	if (!Input.key_jump)
		self.jump_hold_timer = 0;

	// Handle the actual jump
	if (self.jump_hold_timer > 0 && self.grabbed_crate == noone && !Input.key_shoot && !Input.key_crouch)
	{
		self.velocity_y = self.jump_force;
		self.jump_hold_timer--;	
		
		if (self.is_grounded)
			audio_play_sound(Sound_Jump, 10, false);
	}

	HandleCollisions(false);
	self.y += self.velocity_y;
}

function HandleShooting()
{	
	if (Input.key_shoot && self.can_shoot && self.is_grounded)
	{
		var bullet_speed = 6;
		var bullet_x = self.x + self.sprite_width * 0.5 * self.face;
		var bullet_y = !Input.key_crouch ? self.y - self.sprite_height * 0.8 : self.y - self.sprite_height * 0.7;
		var bullet = instance_create_layer(bullet_x, bullet_y, "Instances", Object_BulletPlayer);
		bullet.hspeed = self.face * bullet_speed;
		bullet.image_xscale *= self.face;
		
		self.can_shoot = false;
		self.alarm[0] = self.fire_rate;
		audio_play_sound(Sound_PlayerShoot, 5, false);
	}
}

function Animate()
{
	// Handle sprite switching and animating
	self.mask_index = !Input.key_crouch ? Sprite_PlayerIdle : Sprite_PlayerCrouch;
	
	if (!self.is_grounded)
		self.sprite_index = Sprite_PlayerJump;
	else if (abs(self.velocity_x) > 0 && !Input.key_shoot && !Input.key_crouch)
	{
		self.sprite_index = Input.key_sprint && self.can_sprint ? Sprite_PlayerRun : Sprite_PlayerWalk;
		self.image_speed = 1;	
	}
	else if (Input.key_shoot && !Input.key_crouch)
		self.sprite_index = Sprite_PlayerShoot;
	else if (Input.key_crouch)
		self.sprite_index = Sprite_PlayerCrouch;
	else
	{
		self.sprite_index = Sprite_PlayerIdle;
		self.image_speed = 1;	
	}
}

if (self.total_health <= 0)
{
	Object_Controller.total_score = 0;
	room_restart();	
}

MoveAndCollide();
HandleShooting();
Animate();