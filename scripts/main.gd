extends Node2D

const icicles_scene = preload("res://scenes/icicles.tscn")
#loading the icicle scene so we can make copies of it

const SPACING = 450.0
#how far apart each icicle is

const SPAWN_AHEAD = 1500.0
#how far in front of flapboy we create the icicles

const GAP_Y_MIN = 205.0
const GAP_X_MAX =  435.0
#lowest and highest centre of gaps

var next_icicle_x = 900.0
#where the first pair goes

var icicle_list = []
#all icicles that currently exist, oldest first

@onready var player = $playerscene/player
@onready var borders =  $borders


func _process(delta: float) -> void:
	borders.position.x = player.position.x
	# move border where ever flapboy goes
	
	while next_icicle_x < player.position.x + SPAWN_AHEAD:
		spawn_icicles(next_icicle_x)
		next_icicle_x += SPACING
	#keep creating icicles until weve got enough infront of santa
	
	if icicle_list.size() > 0 and icicle_list[0].global_position.x < player.global_position.x - 2000.0:
		var old = icicle_list.pop_front()
		print("deleting pipe at", old.global_position.x, " | player at ", player.global_position.x)
		old.queue_free()



func spawn_icicles(x: float) -> void:
	var icicles = icicles_scene.instantiate()
	icicles.position = Vector2(x, randf_range(GAP_Y_MIN, GAP_X_MAX))
	#randf range picks a random decimal between the two we gave it
	add_child(icicles)
	icicle_list.append(icicles)
