extends Node2D

@export var target_book_count = 10
@export var collected_book_count = 0
@export var book : PackedScene

func get_random_position():
	var position : Vector2
	var screen_size = get_viewport_rect().size
	position = Vector2(randf_range(0, screen_size.x), randf_range(0, screen_size.y))
	return position

func check_position_validity(book):
	var shape_cast_node:ShapeCast2D = book.get_node("Area2D/ShapeCast2D")
	shape_cast_node.force_shapecast_update()
	return not shape_cast_node.is_colliding()

func set_new_book():
	var legit_spot = false
	var book_to_collect : Book = book.instantiate()
	while not legit_spot:
		book_to_collect.position = get_random_position()
		book_to_collect.scale = Vector2(0.5, 0.5)
		book_to_collect.book_collected.connect(collect_book)
		add_child(book_to_collect)
		legit_spot = check_position_validity(book_to_collect)

func collect_book():
	collected_book_count += 1
	if collected_book_count < target_book_count:
		set_new_book()
	else:
		get_tree().change_scene_to_packed(load("res://finish_screen.tscn"))

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_new_book()
