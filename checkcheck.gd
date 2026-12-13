extends Control


func _ready() -> void:
	$AnimatedSprite2D.play("1")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_timer_timeout() -> void:
		if $AnimatedSprite2D.get_animation() == "3":
			get_tree().change_scene_to_file("res://tutorial.tscn")
		if $AnimatedSprite2D.get_animation() == "2":
			$AnimatedSprite2D.play("3")
		if $AnimatedSprite2D.get_animation() == "1":
			$AnimatedSprite2D.play("2")
