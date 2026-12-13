extends RapierArea2D
@export var max = 0
var many = 0
@export var scene = "res://START SCREEN.tscn"

func _on_body_entered(body: PiCKABLE) -> void:
	many += 1
	body.queue_free()
	if many >= max:
		get_tree().change_scene_to_file(scene)
		
