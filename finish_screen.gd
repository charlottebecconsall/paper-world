extends Control

const scorched_level_one = 0
const scorched_level_two = 2
const scorched_level_three = 7
const scorched_level_four = 10

const collected_level_one = 25
const collected_level_two = 20
const collected_level_three = 15
const collected_level_four = 10

var scorched_level
var collected_level

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var books_collected = 0 #yeah put here
	var books_scorched = 0 #yeah put here
	
	if books_scorched <= scorched_level_one:
		scorched_level = 1
	elif books_scorched <= scorched_level_two:
		scorched_level = 2
	elif books_scorched <= scorched_level_three:
		scorched_level = 5
	
	#determine score
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
