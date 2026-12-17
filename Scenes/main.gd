extends Node

@export var pipe_scene : PackedScene



var game_running: bool
var game_over: bool
var score
var scroll
const SCROLL_SPEED: int = 400
var screen_size : Vector2i
var ground_height : int
var pipes: Array
const PIPE_DELAY: int = 100
const PIPE_RANGE: int = 200

func _ready() -> void:
	screen_size = get_window().size
	ground_height = $Ground.get_node("Sprite2D").texture.get_height()
	
	new_game()

func new_game():
	$ScoreLabel.text = "Score: 0"
	for pipe in pipes:
		pipe.queue_free()
	pipes.clear()
	game_running = false
	game_over = false
	scroll = 0
	score = 0
	$cat.reset()
	
func _input(event: InputEvent) -> void:
	if game_over == false:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT and event.pressed and $cat.falling == false:
				if game_running:
					if $cat.flying:
						$cat.flap()
						
				else:
					start_game()
	elif event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			new_game()
			start_game()
func start_game():
	game_running = true
	$cat.flying = true; $cat.flap()
	
	$PipeTimer.start()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if game_running:
		scroll += SCROLL_SPEED * delta
		if scroll > screen_size.x:
			scroll -= screen_size.x
		check_top()
		if not $cat.falling:
			for pipe in pipes:
				pipe.position.x -= SCROLL_SPEED * delta
			$Ground.position.x = -scroll
	
func generate_pipes():
	var pipe = pipe_scene.instantiate()
	pipe.position.x = screen_size.x + PIPE_DELAY
	pipe.position.y = (screen_size.y - ground_height) / 2 + randi_range(-PIPE_RANGE, PIPE_RANGE)
	pipe.hit.connect(bird_hit)
	pipe.scored.connect(scored)
	add_child(pipe)
	pipes.append(pipe)
	
func scored():
	score += 1
	$ScoreLabel.text = "Score: " + str(score)

func check_top():
	if $cat.position.y < -25:
		end_game()
		
func end_game():
	if $cat.falling: return;
	game_over = true
	$cat.falling = true
	$cat.direction = 1
	$PipeTimer.stop()
	$cat.velocity.y = 0


func bird_hit():
	end_game()



func _on_ground_hit() -> void:
	game_over = true
	$cat.falling = false
	game_running = false
	$cat.direction = 1
	$PipeTimer.stop()
	$cat.velocity.y = 0

func _on_pipe_timer_timeout() -> void:
	generate_pipes()
