extends CPUParticles2D

func Destroy():
	$ParticleEnemyTimer.start()
	print("Deleted")
func _on_particle_enemy_timer_timeout():
	queue_free()
