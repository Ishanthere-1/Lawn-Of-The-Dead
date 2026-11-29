extends CharacterBody2D
var bullet_scene = preload("res://bullet.tscn")
var speed = 300
var health = 100
var coin = 0
var jumping = false
var can_jump = true
var coins = 0
@onready var start_scale = scale

@warning_ignore("unused_parameter")
func _physics_process(delta):
	var direction = Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	if Input.is_key_pressed(KEY_A):
		direction.x -= 1
	if Input.is_key_pressed(KEY_D):
		direction.x += 1
	if Input.is_key_pressed(KEY_W):
		direction.y -= 1
	if Input.is_key_pressed(KEY_S):
		direction.y += 1
	direction = direction.limit_length(1)
	velocity = direction * speed
	move_and_slide()
	$Sprite2D.flip_h = get_global_mouse_position().x < global_position.x

func take_damage(amount):
	if health <= 0 or jumping:
		return
	health = health - amount
	print("Health:",health)
	flash_red()
	get_parent().shake()
	if not $HurtSound.playing:
		$HurtSound.play()
	if health <= 0:
		get_parent().game_over()

func add_coin():
	coins = coins + 1
	print("Coins:",coins)

func _input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		shoot()
	# new: Ctrl shoots, Space jumps
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_CTRL:
			shoot()
		if event.keycode == KEY_SPACE and can_jump:
			jump()

func shoot():
	$Shootsound.play()
	var bullet = bullet_scene.instantiate()
	bullet.position = global_position
	bullet.direction = (get_global_mouse_position() - global_position).normalized()
	get_tree().current_scene.add_child(bullet)

func jump():
	jumping = true
	can_jump = false
	var tween = create_tween()
	tween.tween_property(self, "scale", start_scale * 1.5, 0.2)
	tween.tween_property(self, "scale", start_scale, 0.2)
	await tween.finished
	jumping = false
	await get_tree().create_timer(0.5).timeout
	can_jump = true


func flash_red():
	$Sprite2D.modulate = Color(1, 0, 0)
	var tween = create_tween()
	tween.tween_property($Sprite2D, "modulate", Color(1, 1, 1), 0.2)
