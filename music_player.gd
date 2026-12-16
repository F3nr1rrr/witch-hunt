extends AudioStreamPlayer

@export var target_db := -8.0
@export var fade_time := 1.5
@export var play_on_ready := true
@export var loop := true

func _ready():
	finished.connect(_on_finished)
	if play_on_ready:
		fade_in()

# Restart the song when it ends, so no import settings are needed for looping.
func _on_finished():
	if loop:
		play()

func fade_in():
	volume_db = -40.0
	play()
	create_tween().tween_property(self, "volume_db", target_db, fade_time)

func fade_out(time := 0.8):
	var tween := create_tween()
	tween.tween_property(self, "volume_db", -40.0, time)
	await tween.finished
	stop()
