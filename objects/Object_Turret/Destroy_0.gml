var vfx_x = self.x;
var vfx_y = self.y - self.sprite_height * 0.5;
var vfx = instance_create_layer(vfx_x, vfx_y, "VFX", Object_TurretExplosion);
vfx.image_xscale = 2;
vfx.image_yscale = 2;
Object_Controller.total_score += 1738; // Aye
audio_play_sound(Sound_TurretExplosion, 10, false);