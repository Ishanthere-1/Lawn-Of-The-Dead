extends Node2D
var zombie_scene = preload ("res://zombie.tscn")
var coin_scene = preload("res://coin.tscn")
var kills = 0
var high_score = 0
var fast_zombie_scene = preload("res://fast_zombie.tscn")
var health_scene = preload("res://health_pickup.tscn")
var wave = 1
var boss_scene = preload("res://boss_zombie.tscn")
var tank_zombie_scene = preload("res://tank_zombie.tscn")
var exploder_zombie_scene = preload("res://exploder_zombie.tscn")
var spitter_zombie_scene = preload("res://spitter_zombie.tscn")
var best_wave = 0


func _ready():
	$Timer.timeout.connect(spawn_zombie)
	$CoinTimer.timeout.connect(spawn_coin)
	load_high_score()

func spawn_zombie():
	var z
	var r = randf()
	if r < 0.25:
		z = fast_zombie_scene.instantiate()
	elif r < 0.4:
		z = tank_zombie_scene.instantiate()
	elif r < 0.55:
		z = exploder_zombie_scene.instantiate()
	elif r < 0.7:
		z = spitter_zombie_scene.instantiate()
	else:
		z = zombie_scene.instantiate()
	z.position = Vector2(randf_range(0,1100), randf_range(0,600))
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
	if wave > best_wave:
		best_wave = wave
		save_high_score()
	$CanvasLayer/GameOverLabel.text = "GAMEOVER\nWaves survived: " + str(wave) + "\nKills: " + str(kills) + "\nBest wave: " + str(best_wave) + "\nPress Esc to restart"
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
		var parts = f.get_as_text().split(",")
		high_score = int(parts[0])
		if parts.size() > 1:
			best_wave = int(parts[1])
		$CanvasLayer/HighLabel.text = "Best:" + str(high_score)

func save_high_score():
	var f = FileAccess.open("user://save.txt", FileAccess.WRITE)
	f.store_string(str(high_score) + "," + str(best_wave))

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
	$Timer.wait_time = max(0.4, 2.2 - wave * 0.15)
	if wave % 3 == 0:
		boss_warning()
		spawn_boss()
	flash_wave()
	open_shop()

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

func open_shop():
	get_tree().paused = true
	$CanvasLayer/Shop.visible = true

func close_shop():
	$CanvasLayer/Shop.visible = false
	get_tree().paused = false
