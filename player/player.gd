extends Area2D

@export var speed = 400
@export var dash_modifier = 3
var screen_size
var last_button_pushed
var last_button_pressed_time
var dash = 1
const RIGHT_DIR = 1
const LEFT_DIR = 2
const DOWN_DIR = 3
const UP_DIR = 4


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	$AnimatedSprite2D.play()
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity = Vector2.ZERO #the player's movement vector
	
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	
	if Input.is_action_just_pressed("move_right"):
		$AnimatedSprite2D.flip_h = false
		if not $Timer.is_stopped() and is_same(last_button_pushed, RIGHT_DIR):
			dash = dash_modifier
		else:
			dash = 1
			$Timer.start()			
		last_button_pushed = RIGHT_DIR
		
	if Input.is_action_just_pressed("move_left"):
		$AnimatedSprite2D.flip_h = true
		
		if not $Timer.is_stopped() and is_same(last_button_pushed, LEFT_DIR):
			dash = dash_modifier
		else:
			dash = 1
			$Timer.start()			
		last_button_pushed = LEFT_DIR
		
	if Input.is_action_just_pressed("move_down"):
		
		if not $Timer.is_stopped() and is_same(last_button_pushed, DOWN_DIR):
			dash = dash_modifier
		else:
			dash = 1
			$Timer.start()
		last_button_pushed = DOWN_DIR
		
	if Input.is_action_just_pressed("move_up"):
		
		if not $Timer.is_stopped() and is_same(last_button_pushed, UP_DIR):
			dash = dash_modifier
		else:
			dash = 1
			$Timer.start()			
		last_button_pushed = UP_DIR
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed * dash	
		
	
	
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)
	
	pass


func _on_area_entered(area: Area2D) -> void:
	print(area)
