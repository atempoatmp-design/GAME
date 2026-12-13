extends Area2D

var ENOUGH = true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $"../jonathan".HOWMANYSONS > 83:
		ENOUGH = true
		monitoring = true 
		$CollisionShape2D.disabled = false


func _on_body_entered(body: Node   ) -> void:
	if body == DISTRO:
		body.BREAK()
		print("danis")
	
