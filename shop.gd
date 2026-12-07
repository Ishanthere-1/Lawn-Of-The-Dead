extends Panel

@onready var player = $"../../player"

func _ready():
	$DamageBtn.pressed.connect(buy_damage)
	$FireRateBtn.pressed.connect(buy_firerate)
	$SpeedBtn.pressed.connect(buy_speed)
	$MaxHpBtn.pressed.connect(buy_maxhp)
	$ContinueBtn.pressed.connect(continue_pressed)

func buy_damage():
	if player.coins >= 10:
		player.coins -= 10
		player.damage += 1
		$Title.text = "Damage up! Coins left:" + str(player.coins)

func buy_firerate():
	if player.coins >= 15:
		player.coins -= 15
		player.fire_delay = max(0.05, player.fire_delay * 0.8)
		$Title.text = "Faster! Coins left: " + str(player.coins)

func buy_speed():
	if player.coins >= 10:
		player.coins -= 10
		player.speed += 45
		$Title.text = "Speed up! Coins left:" + str(player.coins)

func buy_maxhp():
	if player.coins >= 15:
		player.coins -= 15
		player.max_health += 25
		player.health += 25
		$Title.text = "HP up! Coins left:" + str(player.coins)

func continue_pressed():
	get_tree().current_scene.close_shop()

func buy_shotgun():
	if player.coins >= 30:
		player.coins -= 30
		player.damage = 1
		player.pellets = 5
		player.spread = 0.6
		player.fire_delay = 0.8
		$Title.text = "Shotgun! Coins left:" + str(player.coins)

func buy_rifle():
	if player.coins >= 40:
		player.coins -= 40
		player.damage = 1
		player.pellets = 1
		player.fire_delay = 0.08
		$Title.text = "Rifle! Coins left:" + str(player.coins)
