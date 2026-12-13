class_name Book
extends Node2D

signal book_collected


func _on_area_2d_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	if area is Player:
		book_collected.emit()
		queue_free()
		
		var sfx = AudioStreamPlayer.new()
		sfx.stream = preload("res://library/book.ogg")
		sfx.finished.connect(sfx.queue_free)
		get_tree().root.add_child(sfx)
		sfx.play()
		
