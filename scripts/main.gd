extends Node2D

const icicles_scene = preload("res://scenes/icicles.tscn")
#loading the icicle scene so we can make copies of it

var spacing = 600.0
#now it varies with the progression of the player
const SPAWN_AHEAD = 1500.0
#how far in front of flapboy we create the icicles

const GAP_Y_MIN = 205.0
const GAP_X_MAX =  435.0
#lowest and highest centre of gaps

var next_icicle_x = 900.0
#where the first pair goes
var icicle_list = []
#all icicles that currently exist, oldest first
var score = 0 
var game_over = false
var can_restart = false
var high_score = 0
const SAVE_PATH = "user://highscore.save"

@onready var player = $playerscene/player
@onready var borders =  $borders
@onready var score_label = $UI/scorelabel
@onready var message_label = $UI/messagelabel

func _ready() -> void:
	player.died.connect(_on_player_died)
	if FileAccess.file_exists(SAVE_PATH):
		high_score = FileAccess.open(SAVE_PATH, FileAccess.READ).get_32()
	update_score_label()


func _process(delta: float) -> void:
	borders.position.x = player.position.x
	# move border where ever flapboy goes
	
	if player.started and not game_over:
		message_label.hide()
	
	while next_icicle_x < player.position.x + SPAWN_AHEAD:
		spawn_icicles(next_icicle_x)
		next_icicle_x += spacing
	#keep creating icicles until weve got enough infront of santa
	
	if icicle_list.size() > 0 and icicle_list[0].global_position.x < player.global_position.x - 2000.0:
		var old = icicle_list.pop_front()
		old.queue_free()
	
	if can_restart and Input.is_action_just_pressed("jump"):
		get_tree().reload_current_scene()


func spawn_icicles(x: float) -> void:
	var icicles = icicles_scene.instantiate()
	icicles.position = Vector2(x, randf_range(GAP_Y_MIN, GAP_X_MAX))
	#randf range picks a random decimal between the two we gave it
	icicles.scored.connect(_on_scored)
	add_child(icicles)
	icicle_list.append(icicles)

func _on_scored() -> void:
	score += 1
	if score > high_score:
		high_score = score
		FileAccess.open(SAVE_PATH, FileAccess.WRITE).store_32(high_score)
	# makes it harder with every point, up to a limit so the player doesnt go insane
	player.speed = min(250.0 + score * 5.0, 450.0)
	spacing = max(600.0 - score * 6.0, 420)
	update_score_label()

func update_score_label() -> void:
	score_label.text = "Score: %d\nBest: %d" % [score, high_score]

func _on_player_died() -> void:
	game_over = true
	message_label.text = "oh no, better luck next time! press space or tap to try again"
	message_label.show()
	await get_tree().create_timer(0.5).timeout
	can_restart = true
