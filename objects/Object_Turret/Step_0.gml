if (self.total_health <= 0)
	instance_destroy();

var distance_to_player = distance_to_point(Object_Player.x, Object_Player.y);
var view_distance = 200;
if (distance_to_player < view_distance && self.can_shoot)
{
	var bullet = instance_create_layer(self.x, self.y - self.sprite_height, "Instances", Object_BulletEnemy);
	var bullet_direction = Object_Player.x < self.x ? -1 : 1;
	var target_y = !Input.key_crouch ? Object_Player.y : Object_Player.y + Object_Player.sprite_height * 0.5;
	bullet.speed = 4;
	bullet.direction = point_direction(self.x, self.y, Object_Player.x, target_y);
	bullet.image_xscale = 2 * bullet_direction;
	bullet.image_yscale = 2;
	
	self.can_shoot = false;
	self.alarm[0] = self.fire_rate;
	audio_play_sound(Sound_TurretShoot, 7, false);
}