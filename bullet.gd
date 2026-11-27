extends Area2D


var direction = Vector2.ZERO
var speed = 600

func _ready():
	body_entered.connect(hit)
	area_entered.connect(hit)
	get_tree().create_timer(2.0).timeout.connect(queue_free)

func _physics_process(delta):
	position += direction * speed * delta 

func hit(other):
	if other.is_in_group("zombies"):
		get_tree().current_scene.get_node("ZombieDeathSound").play()
		get_tree().current_scene.add_kill()
		other.queue_free()
		queue_free()
	elif other is StaticBody2D:
			queue_free()
