extends Node2D

@onready var player = $playerscene/player
@onready var borders =  $borders


func _process(delta: float) -> void:
	borders.position.x = player.position.x
	# move border where ever flapboy goes
