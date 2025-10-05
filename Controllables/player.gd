extends CharacterBody2D

var BulletScene = preload("res://Objects/bullet.tscn")

@onready var RootNode = $".."
@onready var shoot_timer = $ShootTimer

@onready var shoot_pos = $ShootPos  #marker 2d

var can_shoot = true


var Speed = 260

func _physics_process(delta):
	#Moving the joystick
	var Direction = Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	velocity = Direction * Speed
	
	#Look at the direction am going
	if Direction.length() > 0:
		var target_direction = Direction.angle() #instant direction(x,y) to angle
		rotation = lerp_angle(rotation,target_direction,11 * delta) #rotates it to that angle


	#Shooting bullets
	var BulletDirection = Input.get_vector("shoot_left","shoot_right","shoot_up","shoot_down") #gets bullet direction from joystick
	
	if Direction != Vector2.ZERO and Input.is_action_pressed("shoot") and can_shoot:
		var Bullet = BulletScene.instantiate() #intances bullet
		Bullet.global_position = shoot_pos.global_position # set position to marker 2d
		Bullet.direction = (Direction).normalized() #set the bullet direction to the joystick direction
		RootNode.add_child(Bullet) # spawns bullet
		can_shoot = false
		shoot_timer.start()
		
	move_and_slide()


func _on_shoot_timer_timeout():
	can_shoot = true
