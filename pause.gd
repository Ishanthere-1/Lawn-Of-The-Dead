extends CanvasLayer

func _ready():
	visible = false
	$VolumeSlider.value_changed.connect(_on_volume_changed)

func _input(event):
	if event is InputEventKey and event.pressed and not event.echo and (event.keycode == KEY_ESCAPE or event.keycode == KEY_P):
		get_tree().paused = not get_tree().paused
		visible = get_tree().paused

func _on_volume_changed(v):
	AudioServer.set_bus_volume_db(0, linear_to_db(v))
