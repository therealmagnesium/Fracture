var vfx_x = self.x + random_range(-other.sprite_width, other.sprite_width) * 0.5;
var vfx_y = self.y + random_range(-other.sprite_height, other.sprite_height) * 0.5;
instance_create_layer(vfx_x, vfx_y, "VFX", Object_PlayerBulletHit);

instance_destroy();