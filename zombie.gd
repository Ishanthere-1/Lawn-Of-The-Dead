extends CharacterBody2D

var speed = 100
var hp = 1

func _physics_process(delta):
	var player = get_parent().get_node("player")
	var direction = (player.position - position).normalized()
	velocity = direction * speed
	move_and_slide()
	for i in get_slide_collision_count():
		var hit = get_slide_collision(i).get_collider()
		if hit.name == "player":
			hit.take_damage(5)

func _ready():
	add_to_group("zombies")
