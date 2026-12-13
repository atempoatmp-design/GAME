extends CharacterBody2D
class_name PiCKABLE
var POS
var taken = false
var many 
# Called when the node enters the scene tree for the first time.
func _physics_process(delta: float) -> void:
	if  taken == true:
		global_position = lerp(global_position , many.global_position , 0.1)
func TAKEN(body ,els):
	many = els
	taken = true
