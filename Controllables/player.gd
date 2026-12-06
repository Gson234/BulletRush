extends CharacterBody2D

var BulletScene = preload("res://Objects/bullet.tscn")
var GhostScene = preload("res://Objects/ghost.tscn")
var PauseScean = preload("res://Objects/pause_menu.tscn")
var PauseMenu
var game_over_started = false

@onready var camera_2d = $Camera2D
@onready var RootNode = $".."
@onready var shoot_timer = $ShootTimer
@onready var shoot_pos = $ShootPos  #marker 2d
@onready var health_label = $"../CanvasLayer/Panel/MarginContainer/HBoxContainer/HealthLabel"
@onready var score_label = $"../CanvasLayer/ScoreLabel"
@onready var can_dash_timer = $CanDashTimer
@onready var dash_active_timer = $DashActiveTime

var can_shoot = true
var can_dash = true
var dash_active = false
var Direction : Vector2

var Speed = 120
var DashSpeed = 250
var health = 5
var CheckMarkScore : int
var score : int

#For game changes that dosent require movement
func _process(delta):
	Die()  # checks if health is low and declares game over
	pass

# for movements and physics
func _physics_process(delta):
	#Moving the joystick
	Direction = Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	#Look at the direction am going
	if Direction.length() > 0:
		var target_direction = Direction.angle() #instant direction(x,y) to angle
		rotation = lerp_angle(rotation,target_direction,12 * delta) #rotates it to that angle
	
	#Shooting bullets
	if Direction != Vector2.ZERO and Input.is_action_pressed("shoot") and can_shoot:
		var Bullet = BulletScene.instantiate() #intances bullet
		Bullet.global_position = shoot_pos.global_position # set position to marker 2d
		Bullet.direction = (Direction).normalized()
		Bullet.rotation = Direction.angle() #set the bullet direction to the joystick direction
		RootNode.add_child(Bullet) # spawns bullet
		Bullet.PlayShootingSoung()
		can_shoot = false
		shoot_timer.start()
		
	#Dash
	if Direction!=Vector2.ZERO and Input.is_action_pressed("dash") and can_dash and not dash_active:
		can_dash = false
		dash_active = true
		can_dash_timer.start()
		dash_active_timer.start()
		$"../CanvasLayer/DashButton".visible = false
		
	if dash_active:
		velocity = Direction * DashSpeed
	else:
		velocity = Direction * Speed
		
	#Ghost Trails
	if dash_active and !$GhostTimer.is_stopped():
		pass # already running
	elif dash_active and $GhostTimer.is_stopped():
		$GhostTimer.start()
	elif not dash_active and !$GhostTimer.is_stopped():
		$GhostTimer.stop()
	#print(velocity)
	move_and_slide()

func add_ghost():
	var ghost = GhostScene.instantiate()
	ghost.Set_Property(global_position,scale,rotation)
	get_parent().get_node("GhostTrails").add_child(ghost)

#Shoot bullet timer
func _on_shoot_timer_timeout():
	can_shoot = true

#detects if enemy has entered
func _on_area_2d_body_entered(body):
	if body.is_in_group("enemy"):
		$AnimationPlayer.play("HitFlash")
		health -= 1
		camera_2d.Trigger_shake(randf_range(6.0 , 7.5) , 10.0)
		health_label.text = str(health) + "X"
		body.queue_free()
	elif  body.is_in_group("Bomb"):
		$AnimationPlayer.play("HitFlash")
		health -= 2
		camera_2d.Trigger_shake(randf_range(7.5 , 9.0) , 6.0)
		health_label.text = str(health) + "X"
		body.AddParticle()
		body.queue_free()

func Die():
	if health <= 0 and not game_over_started:
		game_over_started = true
		PauseMenu = PauseScean.instantiate()
		PauseMenu.process_mode = Node.PROCESS_MODE_ALWAYS
		get_tree().root.add_child(PauseMenu)
		PauseMenu.get_node("PanelContainer/Control/FinalScoreLabel").text = "SCORE\n" + str(score)
		PauseMenu.pause()
		print("game over")

func _on_area_2d_area_entered(area):
	if area.is_in_group("CP"):
		var CheckpointSpawner = $"../CheckPointSpawner"
		CheckpointSpawner.GeneratedCheckPoints -= 1
		score += 1
		print(CheckpointSpawner.GeneratedCheckPoints)
		score_label.text = "Score: " + str(score)
		area.collect()
		
	if area.is_in_group("HealthPU"):
		health += 1
		$"../HealthSpawner".GeneratedHealth -= 1
		health_label.text = str(health) + "X"
		area.collect()

#DashTime
func _on_dash_t_ime_timeout():
	dash_active = false

func _on_can_dash_timer_timeout():
	can_dash = true
	$"../CanvasLayer/DashButton".visible = true

func _on_ghost_timer_timeout():
	add_ghost()
