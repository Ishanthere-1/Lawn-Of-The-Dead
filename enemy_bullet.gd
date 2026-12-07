extends Area2D

var direction = Vector2.ZERO
var speed = 350
func _ready():
		body_entered.connect(hit)
		get_tree().create_timer(3.0).timeout.connect(queue_free)

func _physics_process(delta):
	position += direction * speed * delta

func hit(other):
	if other.name == "player":
		other.take_damage(8)
		queue_free()
	elif other is StaticBody2D:
		queue_free()
