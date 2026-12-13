extends AudioStreamPlayer2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	stream.set_path_cache("res://freesound_community-mouth-bass-102317.mp3")
	play()
	


func _on_finished() -> void:
	queue_free()
