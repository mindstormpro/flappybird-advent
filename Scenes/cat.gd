extends CharacterBody2D

const GRAVITY : int = 2000
const MAX_VEL : int = 600
const FLAP_SPEED : int = -200
var flying : bool = false
var direction : int = 1
var falling : bool = false
const STARTING_POS = Vector2(100, 400)

func _ready() -> void:
	reset()
	
func reset():
	direction = 1
	falling = false
	flying = false
	position = STARTING_POS
	set_rotation(0)

func _physics_process(delta: float) -> void:
	if flying or falling:
		velocity.y += GRAVITY * delta * direction
		if direction == 1 and velocity.y > MAX_VEL:
			velocity.y = MAX_VEL
		elif direction == -1 and velocity.y < MAX_VEL * -1:
			velocity.y = MAX_VEL * -1
			
		if flying:
			$AnimatedSprite2D.play()
		elif falling:
			$AnimatedSprite2D.stop()
		move_and_collide(velocity * delta)
	else:
		$AnimatedSprite2D.stop()
func flap():
	direction = direction * -1
	
func _on_ground_hit():
	flying = false; falling = false
