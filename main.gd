extends Node2D
var zombie_scene = preload ("res://zombie.tscn")
var coin_scene = preload("res://coin.tscn")
var kills = 0
var high_score = 0
var fast_zombie_scene = preload("res://fast_zombie.tscn")
var health_scene = preload("res://health_pickup.tscn")
var wave = 1
var boss_scene = preload("res://boss_zombie.tscn")


func _ready():
	$Timer.timeout.connect(spawn_zombie)
	$Timer.timeout.connect(spawn_coin)
	load_high_score()

func spawn_zombie():
	var z
	if randf() < 0.3:
		z = fast_zombie_scene.instantiate()
	else:
		z = zombie_scene.instantiate()
	z.position = Vector2(randf_range(0,1100),randf_range(0,600))
	add_child(z)
	
func spawn_coin():
	var c = coin_scene.instantiate()
	c.position = Vector2(randf_range(0,1100),randf_range(0,600))
	add_child(c)

func _process(delta):
	$CanvasLayer/Label.text = "Coins:" + str(get_node("player").coins)
	$CanvasLayer/Label2.text = "Health: " + str(get_node("player").health)

var dead = false

func game_over():
	dead = true
	$CanvasLayer/GameOverLabel.text = "GAMEOVER\nWAVES survived:" + str(wave) + "\nKills:" + str(kills) + "\nPress Esc to restart"
	$CanvasLayer/GameOverLabel.visible = true
	get_tree().paused = true

func _input(event):
	if dead and event is InputEventKey and event.pressed:
		get_tree().paused = false
		get_tree().reload_current_scene()

func add_kill():
	kills += 1
	$CanvasLayer/KillLabel.text = "Kills:" + str(kills)
	if kills > high_score:
		high_score = kills
		$CanvasLayer/HighLabel.text = "Best: " + str(high_score)
		save_high_score()

func load_high_score():
	if FileAccess.file_exists("user://save.txt"):
		var f = FileAccess.open("user://save.txt",FileAccess.READ)
		high_score = int(f.get_as_text())
		$CanvasLayer/HighLabel.text = "Best:" + str(high_score)

func save_high_score():
	var f = FileAccess.open("user://save.txt", FileAccess.WRITE)
	f.store_string(str(high_score))

func shake():
	var tween = create_tween()
	for i in 4:
		tween.tween_property($Camera2D,"offset",Vector2(randf_range(-6,6),randf_range(-6,6)),0.03)
		tween.tween_property($Camera2D,"offset",Vector2.ZERO,0.03)

func drop_health(pos):
	var h = health_scene.instantiate()
	h.position = pos
	add_child.call_deferred(h)


func _on_wave_timer_timeout():
	wave += 1
	$CanvasLayer/WaveLabel.text = "Wave" + str(wave)
	$Timer.wait_time = max(0.3, 1.5 - wave * 0.15)
	if wave % 3 == 0:
		boss_warning()
		spawn_boss()
	flash_wave()

func spawn_boss():
	var b = boss_scene.instantiate()
	b.position = Vector2(randf_range(0,1100),randf_range(0,600))
	b.hp = 10
	add_child(b)

func flash_wave():
	print("flash", wave)
	var l = $CanvasLayer/WaveFlash
	l.text = "WAVE" + str(wave)
	l.modulate.a = 1
	var tween = create_tween()
	tween.tween_property(l,"modulate:a",0.0,1.5)

func boss_warning():
	var l = $CanvasLayer/BossWarning
	l.modulate.a = 1
	var tween = create_tween()
	tween.tween_property(l,"modulate:a",0.0,2.0)
