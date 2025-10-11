extends CPUParticles2D

func Destroy():
	$ParticleBombTimer.start()
func _on_particle_bomb_timer_timeout():
	queue_free()
