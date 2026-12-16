extends CharacterBody2D

signal died
# signals to other nodes that santa died :(

const SPEED = 300.0
# how fast flapboy flies forward. can be changed.
const GRAVITY = 1500.0
# how strong gravity pulls flapboy down
const FLAP_STRENGTH = -500.0
# how strongly he flaps his wings

var started = false
# we wait till theres input so player is ready
var alive = true

func _physics_process(delta: float) -> void:
	if not alive:
		return # if we die, dont do anything at all
	
	if  Input.is_action_just_pressed("jump"):
		velocity.y = FLAP_STRENGTH
		started = true
	
	if not started:
		return
	
	velocity.x = SPEED
	velocity.y += GRAVITY * delta # gravity adds to downward speed every frame with delta
	move_and_slide()
	
	$Sprite2D.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)
	# adds a slight tilt to sprite when it goes up or down
	
	if get_slide_collision_count() > 0:
		die() #move and slide keeps count of everything santa bumped into this frame
		# if that number isnt zero, he hit something.

func die() -> void:
	alive = false
	died.emit()
