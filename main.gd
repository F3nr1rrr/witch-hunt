extends Node2D

const ENEMY = preload("res://enemy.tscn")
@export var spawn_distance := 700.0
@export var ground_y := 600.0

@onready var player = $Player
@onready var kills_label: Label = $HUD/KillsLabel
@onready var health_bar: TextureProgressBar = $HUD/HealthBar
@onready var game_over: Control = $HUD/GameOver
@onready var final_score: Label = $HUD/GameOver/VBox/FinalScore
@onready var resurrect_button: TextureButton = $HUD/GameOver/VBox/ResurrectButton
@onready var menu_button: TextureButton = $HUD/GameOver/VBox/MainMenuButton
@onready var game_over_music = $HUD/GameOver/GameOverMusic
var score := 0
var leaving := false

func _ready():
	$SpawnTimer.timeout.connect(spawn_enemy)
	player.health_changed.connect(_on_health_changed)
	player.died.connect(_on_player_died)
	resurrect_button.pressed.connect(_on_resurrect)
	menu_button.pressed.connect(_on_main_menu)
	game_over.hide()
	update_hud()

func _process(_delta):
	$Ground/Sprite2D.position.x = snapped(player.global_position.x, 96.0)

func spawn_enemy():
	var enemy = ENEMY.instantiate()
	var side := 1 if randf() < 0.5 else -1
	enemy.global_position = Vector2(player.global_position.x + side * spawn_distance, ground_y - 35)
	enemy.died.connect(_on_enemy_died)
	add_child(enemy)

func _on_enemy_died():
	score += 1
	update_hud()
	$SpawnTimer.wait_time = max(0.35, 1.5 - score * 0.02)

func _on_health_changed(_health):
	update_hud()

func update_hud():
	kills_label.text = "WITCHES SLAIN: %d" % score
	health_bar.max_value = player.max_health
	create_tween().tween_property(health_bar, "value", player.health, 0.25)

func _on_player_died():
	$SpawnTimer.stop()
	player.set_physics_process(false)
	$Music.fade_out(0.8)
	await get_tree().create_timer(0.8).timeout
	kills_label.hide()
	health_bar.hide()
	final_score.text = "WITCHES SLAIN: %d" % score
	game_over.show()
	game_over_music.fade_in()
	resurrect_button.grab_focus()
	get_tree().paused = true

func _on_resurrect():
	if leaving:
		return
	leaving = true
	await game_over_music.fade_out(0.6)
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_main_menu():
	if leaving:
		return
	leaving = true
	await game_over_music.fade_out(0.6)
	get_tree().paused = false
	get_tree().change_scene_to_file("res://title.tscn")
