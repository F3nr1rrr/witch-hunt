extends CharacterBody2D

signal health_changed(health)
signal died

const FIREBALL = preload("res://fireball.tscn")

@export var min_y := 80.0
@export var speed := 300.0
@export var max_health := 5
@export var fire_cooldown := 0.25

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
var health := 5
var fire_timer := 0.0
var invincible := 0.0

func _ready():
	add_to_group("player")
	health = max_health
	_setup_controls()

# WASD + arrow keys. Created in code so the controls always exist,
# even without setting up the Input Map by hand.
func _setup_controls():
	var keys := {
		"move_left": [KEY_A, KEY_LEFT],
		"move_right": [KEY_D, KEY_RIGHT],
		"move_up": [KEY_W, KEY_UP],
		"move_down": [KEY_S, KEY_DOWN],
	}
	for action in keys:
		if InputMap.has_action(action):
			continue
		InputMap.add_action(action)
		for key in keys[action]:
			var event := InputEventKey.new()
			event.physical_keycode = key
			InputMap.action_add_event(action, event)

func _physics_process(delta):
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed
	move_and_slide()
	position.y = max(position.y, min_y)
	if direction.x != 0:
		sprite.flip_h = direction.x < 0

	fire_timer -= delta
	invincible -= delta
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and fire_timer <= 0:
		shoot()
		fire_timer = fire_cooldown

func shoot():
	var target := get_global_mouse_position()
	sprite.flip_h = target.x < global_position.x
	var mouth := global_position + Vector2(-39 if sprite.flip_h else 39, -9)
	var fireball = FIREBALL.instantiate()
	fireball.global_position = mouth
	fireball.direction = mouth.direction_to(target)
	get_parent().add_child(fireball)
	$FireSound.pitch_scale = randf_range(0.9, 1.1)
	$FireSound.play()

func take_damage(amount):
	if invincible > 0 or health <= 0:
		return
	health -= amount
	invincible = 1.0
	health_changed.emit(health)
	get_tree().call_group("camera", "shake", 12.0)
	$HurtSound.play()

	var flash := create_tween()
	flash.tween_property(sprite, "modulate", Color(1, 0.3, 0.3), 0.1)
	flash.tween_property(sprite, "modulate", Color.WHITE, 0.3)

	var blink := create_tween().set_loops(5)
	blink.tween_property(sprite, "self_modulate:a", 0.3, 0.1)
	blink.tween_property(sprite, "self_modulate:a", 1.0, 0.1)

	if health <= 0:
		died.emit()
