extends CanvasLayer

func _ready():
	visible = false

func _input(event):
	if event is InputEventKey and event.pressed and not event.echo and (event.keycode == KEY_ESCAPE or event.keycode == KEY_P):
		get_tree().paused = not get_tree().paused
		visible = get_tree().paused
