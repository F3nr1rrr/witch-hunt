extends Control

@onready var begin_button: TextureButton = $VBox/BeginButton
var leaving := false

func _ready():
	begin_button.pressed.connect(_on_begin)
	begin_button.grab_focus()

func _on_begin():
	if leaving:
		return
	leaving = true
	await $TitleMusic.fade_out(0.8)
	get_tree().change_scene_to_file("res://main.tscn")
