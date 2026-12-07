extends Area2D

var damage = 1
var direction = Vector2.ZERO
var speed = 800
var damage_number_scene = preload("res://damage_number.tscn")
var explosion_scene = preload("res://explosion.tscn")

func _ready():
	body_entered.connect(hit)
	area_entered.connect(hit)
	get_tree().create_timer(2.0).timeout.connect(queue_free)

func _physics_process(delta):
	position += direction * speed * delta 

func hit(other):
	if other.is_in_group("zombies"):
		if "hp" in other:
			other.hp -= damage
			var dn = damage_number_scene.instantiate()
			dn.text = str(damage)
			dn.position = other.global_position
			get_tree().current_scene.add_child(dn)
			if other.has_node("HpBar"):
				other.get_node("HpBar").value = other.hp
			if other.hp > 0:
				queue_free()
				return
		get_tree().current_scene.get_node("ZombieDeathSound").play()
		get_tree().current_scene.add_kill()
		if randf() < 0.25:
			get_tree().current_scene.drop_health(other.global_position)
		var ex = explosion_scene.instantiate()
		ex.position = other.global_position
		get_tree().current_scene.add_child(ex)
		other.queue_free()
		queue_free()
	elif other is StaticBody2D:
		queue_free()
