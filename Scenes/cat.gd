extends CharacterBody2D

const GRAVITY : int = 1000
const MAX_VEL : int = 600
const FLAP_SPEED : int = -500
var flying : bool = false
var falling : bool = false
const STARTING_POS = Vector2(100, 400)

func _ready() -> void:
	reset()
	
func reset():
	falling = false
	flying = false
	position = STARTING_POS
	set_rotation(0)

func _physics_process(delta: float) -> void:
	if flying or falling:
		velocity.y += GRAVITY * delta
		if velocity.y > MAX_VEL:
			velocity.y = MAX_VEL
		if flying:
			$AnimatedSprite2D.play()
		elif falling:
			$AnimatedSprite2D.stop()
		move_and_collide(velocity * delta)
