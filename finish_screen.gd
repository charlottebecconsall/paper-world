extends Control

const scorched_level_one = 0
const scorched_level_two = 3
const scorched_level_three = 10
const scorched_level_four = 15
const scorched_level_five = 25

const collected_level_one = 21
const collected_level_two = 18
const collected_level_three = 15
const collected_level_four = 12
const collected_level_five = 9

var scorched_level
var collected_level

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var books_collected = Main.collected_book_count
	var books_scorched = Player.burned_tiles
	
	var performance_review_scorched = ""
	var performance_review_collected = ""
	
	#determine score
	if books_collected >= collected_level_one:
		collected_level = 5
	elif books_collected >= collected_level_two:
		collected_level = 4
	elif books_collected >= collected_level_three:
		collected_level = 3
	elif books_collected >= collected_level_four:
		collected_level = 2
	elif books_collected >= collected_level_five:
		collected_level = 1
	else:
		collected_level = 0
	
	
	if books_scorched <= scorched_level_one:
		scorched_level = 5
	elif books_scorched <= scorched_level_two:
		scorched_level = 4
	elif books_scorched <= scorched_level_three:
		scorched_level = 3
	elif books_scorched <= scorched_level_four:
		scorched_level = 2
	elif books_scorched <= scorched_level_five:
		scorched_level = 1
	else:
		scorched_level = 0
	
	
	if collected_level == 5:
		performance_review_collected = "Faster than lightning"
	elif collected_level == 4:
		performance_review_collected = "Efficent"
	elif collected_level == 3:
		performance_review_collected = "Acceptable pace"
	elif collected_level == 2:
		performance_review_collected = "Could be faster"
	elif collected_level == 1:
		performance_review_collected = "Slower than a snail"
	else:
		performance_review_collected = "Sleeping on the job"
	
	if scorched_level == 5:
		performance_review_scorched = "takes good care of our library"
	elif scorched_level == 4:
		performance_review_scorched = "is fairly careful"
	elif scorched_level == 3:
		performance_review_scorched = "needs to look where they're going"
	elif scorched_level == 2:
		performance_review_scorched = "is extremely careless"
	elif scorched_level == 1:
		performance_review_scorched = "burnt half our books!"
	else:
		performance_review_scorched = "DESTROYED OUR LIBRARY"
	
	var level_difference = abs(collected_level - scorched_level)
	var review_connecter = ""
	
	var score = str(collected_level + scorched_level)
	
	if level_difference >= 2:
		review_connecter = " but "
	else:
		review_connecter = " and "
		
	var performance_review = performance_review_collected + review_connecter + performance_review_scorched + " " + score + "/10"
	
	$CollectedBooks.text = "Books Collected: " + str(books_collected) + " (" + str(collected_level) + "/5)"
	$ScorchedBooks.text = "Books Scorched: " + str(books_scorched) + " (" + str(scorched_level) + "/5)"
	$Score.text = performance_review


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
