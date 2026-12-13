extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$TimerLabel.text = " Time Remaining: " + str(int(ceil($"../Timer".get_time_left())))
	$BooksLabel.text = " Books Collected: " + str($"..".collected_book_count)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var remaining_time = $"../Timer".get_time_left()
	if remaining_time > 0:
		$TimerLabel.text = " Time Remaining: " + str(int(ceil(remaining_time)))
	else:
		$TimerLabel.text = " Get that last book!"
	$BooksLabel.text = " Books Collected: " + str($"..".collected_book_count)
