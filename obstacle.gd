extends StaticBody2D

var looks =  [
	preload("res://kenney_tiny-town/Tiles/kenney_tiny-dungeon/Tiles/tile_0064.png"),
	preload("res://kenney_tiny-town/Tiles/kenney_tiny-dungeon/Tiles/tile_0065.png"),
	preload("res://kenney_tiny-town/Tiles/kenney_tiny-dungeon/Tiles/tile_0075.png"),
	preload("res://kenney_tiny-town/Tiles/kenney_tiny-dungeon/Tiles/tile_0082.png"),
]
func _ready():
	$Sprite2D.texture = looks.pick_random()
