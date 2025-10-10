extends Camera2D
@onready var player = $".."

@export var decay := 0.7 # How fast the shake fades [0–1].
@export var max_offset := Vector2(100, 75) # Max camera movement in pixels.
@export var max_roll := 0.05 # Max camera rotation (radians, use low value).
@export var noise : FastNoiseLite # Drag in FastNoiseLite from inspector.

var noise_y := 0.0
var trauma := 0.0
var trauma_pwr := 2.0 # Higher = more punchy.

func _ready():
	randomize()
	if noise == null:
		noise = FastNoiseLite.new()
		noise.noise_type = FastNoiseLite.TYPE_PERLIN
	noise.seed = randi()

func add_trauma(amount: float) -> void:
	trauma = clamp(trauma + amount, 0.0, 1.0)

func _process(delta: float) -> void:
	if trauma > 0.0:
		trauma = max(trauma - decay * delta, 0.0)
		shake()
	else:
		# Reset camera back smoothly when trauma is gone
		offset = offset.lerp(Vector2.ZERO, 0.2)
		rotation = lerp(rotation, 0.0, 0.2)

func shake(): 
	var amt = pow(trauma, trauma_pwr)
	noise_y += 1
	rotation = max_roll * amt * noise.get_noise_2d(0, noise_y)
	offset.x = max_offset.x * amt * noise.get_noise_2d(1000, noise_y)
	offset.y = max_offset.y * amt * noise.get_noise_2d(2000, noise_y)

func _physics_process(delta):
	$".".offset = lerp(offset,player.Direction * 10 * delta ,0.1)

