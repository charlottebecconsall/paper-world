extends Node2D

@export var target_book_count = 10
@export var collected_book_count = 0
@export var book : PackedScene

func get_random_position():
	var position : Vector2
	var screen_size = get_viewport_rect().size
	position = Vector2(randf_range(0, screen_size.x), randf_range(0, screen_size.y))
	return position

func set_new_book():
	var book_scene = book.instantiate()
	book_scene.position = get_random_position()
	add_child(book_scene)

func collect_book(book):
	book.queue_free()
	collected_book_count += 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_new_book()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
