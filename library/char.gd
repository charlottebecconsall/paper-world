extends Node2D

@export var char_mark: Sprite2D
@export var animated_sprite_2d: AnimatedSprite2D
@export var audio_stream_player: AudioStreamPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	create_tween().tween_property(char_mark, "modulate:a", 1.0, 0.3).from(0.0)
	audio_stream_player.play(0.1)
	animated_sprite_2d.play()
	char_mark.rotate(randf() * TAU)


func _on_animated_sprite_2d_animation_finished() -> void:
	animated_sprite_2d.hide()
