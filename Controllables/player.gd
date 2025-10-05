extends CharacterBody2D

var BulletScene = preload("res://Objects/bullet.tscn")

@onready var RootNode = $".."

@onready var shoot_pos = $ShootPos




var Speed = 260

func _physics_process(delta):
	#Moving the joystick
	var Direction = Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	velocity = Direction * Speed
	
	#Look at the direction am going
	if Direction.length() > 0:
		var target_direction = Direction.angle()
		rotation = lerp_angle(rotation,target_direction,12 * delta)
	
	var BulletDirection = Input.get_vector("shoot_left","shoot_right","shoot_up","shoot_down")
	if Direction != Vector2.ZERO:
		var Bullet = BulletScene.instantiate()
		Bullet.global_position = shoot_pos.global_position
		Bullet.direction = (Direction).normalized()
		RootNode.add_child(Bullet)
	move_and_slide()
