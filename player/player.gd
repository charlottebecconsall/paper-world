class_name Player
extends Area2D

@export var speed = 175
@export var dash_modifier = 3.5

@export var char_scene: PackedScene


var screen_size
var last_button_pushed
var last_button_pressed_time
var dash = 1
const RIGHT_DIR = 1
const LEFT_DIR = 2
const DOWN_DIR = 3
const UP_DIR = 4

static var burned_tiles = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	burned_tiles = 0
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

func burn_a_book(body : TileMapLayer, tile_coords, source_id, atlas_coords):
	if atlas_coords == Vector2i(0,0):
		body.set_cell(tile_coords, source_id, Vector2i(0, 1))
	elif atlas_coords == Vector2i(1,0):
		body.set_cell(tile_coords, source_id, Vector2i(1, 1))
	elif atlas_coords == Vector2i(2,0):
		body.set_cell(tile_coords, source_id, Vector2i(2, 1))
	elif atlas_coords == Vector2i(3,0):
		body.set_cell(tile_coords, source_id, Vector2i(3, 1))
	
	var char_mark = char_scene.instantiate()
	char_mark.position = body.map_to_local(tile_coords)
	body.add_child(char_mark)

func _on_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body is TileMapLayer:
		var tile_coords = body.get_coords_for_body_rid(body_rid)
		var source_id = body.get_cell_source_id(tile_coords)
		var atlas_coords = body.get_cell_atlas_coords(tile_coords)
		if atlas_coords[1] == 0:
			burn_a_book(body, tile_coords, source_id, atlas_coords)
			burned_tiles += 1
