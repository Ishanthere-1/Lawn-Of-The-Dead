extends Label

func _ready():
	var tween = create_tween()
	tween.tween_property(self, "position", position + Vector2(0,-40),0.5)
	tween.parallel().tween_property(self,"modulate:a", 0.0, 0.5)
	tween.tween_callback(queue_free)
