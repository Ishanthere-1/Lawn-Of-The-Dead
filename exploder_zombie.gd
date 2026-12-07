extends CharacterBody2D

var speed = 180
var hp = 1

func _physics_process(delta):
	var player = get_parent().get_node("player")
	var direction = (player.position - position).normalized()
	velocity = direction * speed
	move_and_slide()
	for i in get_slide_collision_count():
		var hit = get_slide_collision(i).get_collider()
		if hit.name == "player":
			hit.take_damage(1)
		if position.distance_to(player.position) < 60:
			player.take_damage(15)
			queue_free()

func _ready():
	add_to_group("zombies")
