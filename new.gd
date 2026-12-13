extends Area2D
class_name BLOCKY
var tilePos = Vector2i(0,0)

var LIFE = 4

func _on_body_entered(body: SON) -> void:
	LIFE -= body.POWER
	if LIFE < 1 :
		queue_free()
