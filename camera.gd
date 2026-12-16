extends Camera2D

@export var decay := 8.0
var strength := 0.0

func _ready():
	add_to_group("camera")

func shake(amount: float):
	strength = max(strength, amount)

func _process(delta):
	if strength > 0.1:
		offset = Vector2(randf_range(-1, 1), randf_range(-1, 1)) * strength
		strength = lerp(strength, 0.0, decay * delta)
	else:
		strength = 0.0
		offset = Vector2.ZERO
