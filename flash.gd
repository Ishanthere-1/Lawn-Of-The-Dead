extends ColorRect

func _ready():
	var tween = create_tween()
	tween.tween_property(self,"modulate:a",0.0,0.08)
	tween.tween_callback(queue_free)
