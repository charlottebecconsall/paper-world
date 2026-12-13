class_name Main extends Node2D

@export var target_book_count = 10
static var collected_book_count = 0
@export var book : PackedScene

func get_random_position():
	var rand_position : Vector2
	var screen_size = get_viewport_rect().size
	rand_position = Vector2(randf_range(0, screen_size.x), randf_range(0, screen_size.y))
	return rand_position

func check_position_validity(book_node):
	var shape_cast_node:ShapeCast2D = book_node.get_node("Area2D/ShapeCast2D")
	shape_cast_node.force_shapecast_update()
	return not shape_cast_node.is_colliding()

func set_new_book():
	var legit_spot = false
	var book_to_collect : Book = book.instantiate()
	book_to_collect.scale = Vector2(0.5, 0.5)
	book_to_collect.book_collected.connect(collect_book, ConnectFlags.CONNECT_DEFERRED)
	add_child(book_to_collect)
	while not legit_spot:
		book_to_collect.position = get_random_position()
		legit_spot = check_position_validity(book_to_collect)

func collect_book():
	collected_book_count += 1
	if $Timer.is_stopped():
		get_tree().change_scene_to_packed(load("res://finish_screen.tscn"))
	else:
		set_new_book()
		

func add_player():
	var player = load("res://player/player.tscn")
	player = player.instantiate()
	player.position = Vector2(100,100)
	player.scale = Vector2(0.5, 0.5)
	add_child(player)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	collected_book_count = 0
	await get_tree().physics_frame
	await get_tree().physics_frame
	set_new_book()
	add_player()
