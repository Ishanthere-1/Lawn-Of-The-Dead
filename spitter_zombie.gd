extends CharacterBody2D

var speed = 80
var hp = 3
var enemy_bullet_scene = preload("res://enemy_bullet.tscn")
var can_spit = true

func _ready():
	add_to_group("zombies")

func _physics_process(delta):
	var player = get_parent().get_node("player")
	var dist = position.distance_to(player.position)
	var direction = (player.position - position).normalized()
	if dist > 250:
		velocity = direction * speed
	else:
		velocity = Vector2.ZERO
	move_and_slide()
	if dist < 350 and can_spit:
		can_spit = false
		var b = enemy_bullet_scene.instantiate()
		b.position = global_position
		b.direction = (player.position - global_position).normalized()
		get_tree().current_scene.add_child(b)
		await get_tree().create_timer(2.0).timeout
		can_spit = true
