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
	var query = PhysicsShapeQueryParameters2D.new()
	var book_collision_shape = book.get_node("Area2D/CollisionShape2D")
	query.shape = book_collision_shape.shape
	query.transform = book_collision_shape.global_transform
	query.collision_mask = 1
	var result = get_world_2d().direct_space_state.intersect_shape(query)
	return result

func set_new_book():
	var legit_spot = false
	var book_to_collect : Book = book.instantiate()
	book_to_collect.position = get_random_position()
	book_to_collect.scale = Vector2(0.5, 0.5)
	book_to_collect.book_collected.connect(collect_book)
	legit_spot = check_position_validity(book_to_collect)
	add_child(book_to_collect)

func collect_book():
	collected_book_count += 1
	set_new_book()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_new_book()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
